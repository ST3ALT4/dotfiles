#!/usr/bin/env python3
"""AI panel (Super+A): status of the models wisp uses, and a prompt.

Addresses come from `wisp config show`, so this follows ~/.config/wisp/init.lua.
"""
import json
import readline  # noqa: F401  (line editing and history for input())
import subprocess
import time
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from urllib.parse import urlsplit

TIMEOUT = 2
HELP = "text asks · /fast text · /chat · Enter refreshes · /q quits"


def c(code, s):
    return f"\033[{code}m{s}\033[0m"


def mute(s): return c("90", s)
def dim(s): return c("37", s)
def paper(s): return c("1;97", s)


def run_json(*cmd):
    try:
        return json.loads(subprocess.run(cmd, capture_output=True, text=True, timeout=5).stdout)
    except (OSError, ValueError, subprocess.TimeoutExpired):
        return {}


def load_roles():
    roles = run_json("wisp", "config", "show", "--json").get("roles") or {}
    found = {k: v for k, v in roles.items() if k != "custom" and v}
    found.update(roles.get("custom") or {})
    return {k: v["endpoint"] for k, v in found.items() if (v.get("endpoint") or {}).get("url")}


def probe(ep):
    """-> (state, milliseconds)"""
    start = time.monotonic()
    try:
        with urllib.request.urlopen(ep["url"].rstrip("/") + (ep.get("health_path") or "/health"), timeout=TIMEOUT):
            return "ready", int((time.monotonic() - start) * 1000)
    except urllib.error.HTTPError as e:
        return ("loading" if e.code == 503 else f"http {e.code}"), None
    except OSError:
        return "offline", None


def last_seen(hosts):
    """{ip: (name, 'seen 2d ago')} for tailscale peers that are down."""
    seen = {}
    for p in (run_json("tailscale", "status", "--json").get("Peer") or {}).values():
        for ip in set(p.get("TailscaleIPs") or []) & hosts:
            if p.get("Online"):
                seen[ip] = (p["HostName"], "machine is up, model server is not answering")
                continue
            try:
                t = datetime.fromisoformat(p["LastSeen"][:19]).replace(tzinfo=timezone.utc)
                h = int((datetime.now(timezone.utc) - t).total_seconds() // 3600)
                ago = f"last seen {h // 24}d ago" if h >= 48 else f"last seen {h}h ago"
            except (KeyError, ValueError):
                ago = "last seen unknown"
            seen[ip] = (p["HostName"], f"machine is off, {ago}")
    return seen


def status(roles):
    """Print the status card, return {role: state}."""
    with ThreadPoolExecutor() as pool:
        states = dict(zip(roles, pool.map(probe, roles.values())))
    print("\033[2J\033[H" + paper("AI") + mute("  " + "─" * 60))
    if not roles:
        print(dim("  wisp has no model servers configured (wisp config show)"))
    colour = {"ready": "32", "loading": "33"}
    for role, (state, ms) in states.items():
        extra = mute(f"{ms} ms") if ms is not None else ""
        print(f"  {dim(f'{role:<10}')}{roles[role]['model'] or '(no model set)':<26}{c(colour.get(state, '31'), f'{state:<10}')}{extra}")
    down = {urlsplit(roles[r]["url"]).hostname for r, (s, _) in states.items() if s == "offline"}
    if down:
        for name, why in last_seen(down).values():
            print(mute(f"  {name}: {why}"))
    print(mute("  " + HELP) + "\n")
    return {r: s for r, (s, _) in states.items()}


def wisp(*args):
    try:
        subprocess.run(["wisp", *args])
    except KeyboardInterrupt:
        print()


def main():
    roles = load_roles()
    status(roles)
    while True:
        try:
            line = input("\001\033[1;97m\002›\001\033[0m\002 ").strip()
        except KeyboardInterrupt:
            print()
            continue
        except EOFError:
            return
        if line in ("/q", "/quit"):
            return
        if not line:
            status(roles)
            continue
        role = "main"
        if line == "/fast" or line.startswith("/fast "):
            role, line = "fast", line[5:].strip()
            if not line:
                continue
        elif line.startswith("/") and line != "/chat":
            print(mute("  " + HELP))
            continue
        if role not in roles:
            print(c("31", f"  no '{role}' role in the wisp config"))
            continue
        state, _ = probe(roles[role])
        if state != "ready":  # don't let wisp hang on a dead host
            print(c("31", f"  {role} is {state}") + mute("  Enter refreshes"))
            continue
        if line == "/chat":
            wisp("chat")
        else:
            wisp("ask", "--no-stdin", *(["--model", "fast"] if role == "fast" else []), "--", line)
        print()


if __name__ == "__main__":
    main()
