#!/usr/bin/env python3
"""Keyboard menus on top of fuzzel.

usage: menu.py [main|keys|windows|wifi|bluetooth|audio|power|screenshot|clipboard]
"""
import json
import os
import re
import subprocess
import sys
import time

SCRIPTS = os.path.dirname(os.path.realpath(__file__))
BT = f"{SCRIPTS}/bluetooth.sh"


def out(*cmd):
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=10).stdout
    except (OSError, subprocess.TimeoutExpired):
        return ""


def spawn(*cmd):
    subprocess.Popen(cmd, start_new_session=True,
                     stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def sh(cmd):
    spawn("sh", "-c", cmd)


def tui(*cmd, hold=False):
    spawn("kitty", "--config", os.path.expanduser("~/.config/kitty/float.conf"), "--class", "tui", *(["--hold"] if hold else []), "-e", *cmd)


def notify(title, body=""):
    spawn("notify-send", "-t", "2500", title, body)


def pick(labels, hint, width=40):
    """Show labels, return the chosen index or None."""
    if not labels:
        labels, empty = ["nothing here"], True
    else:
        empty = False
    r = subprocess.run(
        ["fuzzel", "--dmenu", "--index", "--only-match", "--placeholder", hint,
         "--width", str(width), "--lines", str(min(len(labels), 15))],
        input="\n".join(l.replace("\n", " ") for l in labels), capture_output=True, text=True)
    s = r.stdout.strip()
    return int(s) if s.isdigit() and not empty else None


def choose(entries, hint, width=40):
    """entries: [(label, function)]; run the chosen one."""
    i = pick([label for label, _ in entries], hint, width)
    if i is not None:
        entries[i][1]()


def report(cmd, ok, fail):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode == 0:
        notify(ok)
    else:
        notify(fail, (r.stderr or r.stdout).strip()[:200])


# --- menus -------------------------------------------------------------------

def main():
    choose([
        ("Apps", lambda: spawn("fuzzel")),
        ("Windows", windows),
        ("Clipboard", clipboard),
        ("Screenshot", screenshot),
        ("Wifi", wifi),
        ("Bluetooth", bluetooth),
        ("Audio", audio),
        ("AI panel", lambda: spawn("hyprctl", "dispatch", 'hl.dsp.workspace.toggle_special("ai")')),
        ("Focus mode", lambda: spawn(f"{SCRIPTS}/focus.sh")),
        ("Keybinds", keys),
        ("System monitor", lambda: tui("btop")),
        ("Edit dotfiles", lambda: spawn("kitty", "-d", os.path.expanduser("~/dotfiles"), "nvim", ".")),
        ("Update system", lambda: tui("yay", hold=True)),
        ("Reload Hyprland", lambda: spawn("hyprctl", "reload")),
        ("Power", power),
    ], "command")


MODS = [(64, "Super"), (4, "Ctrl"), (8, "Alt"), (1, "Shift")]
KEYNAMES = {"slash": "/", "bracketleft": "[", "bracketright": "]", "apostrophe": "'",
            "semicolon": ";", "escape": "Esc", "space": "Space", "Return": "Enter"}


def keybind_lines():
    lines = []
    for b in json.loads(out("hyprctl", "binds", "-j") or "[]"):
        if not b["description"]:
            continue
        key = KEYNAMES.get(b["key"], b["key"].replace("XF86", ""))
        combo = "+".join([name for bit, name in MODS if b["modmask"] & bit] + [key])
        mode = f"{b['submap']} › " if b["submap"] else ""
        lines.append(f"{mode + combo:<24}{b['description']}")
    return lines


def keys():
    pick(keybind_lines(), "keybinds", 64)


def windows():
    wins = [w for w in json.loads(out("hyprctl", "clients", "-j") or "[]") if w["mapped"]]
    wins.sort(key=lambda w: w["focusHistoryID"])
    wins = wins[1:] + wins[:1]  # previous window first, so Super+Tab, Enter flips back
    i = pick([f"{w['workspace']['name'].replace('special:', ''):<8}{w['class'][:14]:<16}{w['title']}"
              for w in wins], "window", 80)
    if i is not None:
        spawn("hyprctl", "dispatch", f'hl.dsp.focus({{ window = "address:{wins[i]["address"]}" }})')


def wifi():
    if out("nmcli", "radio", "wifi").strip() != "enabled":
        return choose([("Turn wifi on", lambda: spawn("nmcli", "radio", "wifi", "on"))], "wifi is off")
    entries, seen = [], set()
    for line in out("nmcli", "-t", "-f", "IN-USE,SIGNAL,SECURITY,SSID",
                    "device", "wifi", "list", "--rescan", "no").splitlines():
        used, signal, security, ssid = line.split(":", 3)
        ssid = re.sub(r"\\(.)", r"\1", ssid)
        if not ssid or ssid in seen:
            continue
        seen.add(ssid)
        mark = "*" if used == "*" else " "
        entries.append((f"{mark} {signal:>3}  {ssid}", lambda s=ssid, sec=security: wifi_connect(s, sec)))

    def rescan():
        out("nmcli", "device", "wifi", "list", "--rescan", "yes")
        wifi()

    choose(entries + [("Rescan", rescan),
                      ("Network settings", lambda: tui("nmtui")),
                      ("Turn wifi off", lambda: spawn("nmcli", "radio", "wifi", "off"))], "wifi", 48)


def wifi_connect(ssid, security):
    known = [re.sub(r"\\(.)", r"\1", l) for l in
             out("nmcli", "-t", "-f", "NAME", "connection", "show").splitlines()]
    if ssid in known:
        report(["nmcli", "connection", "up", "id", ssid], f"Connected to {ssid}", f"Could not join {ssid}")
    elif not security:
        report(["nmcli", "device", "wifi", "connect", ssid], f"Connected to {ssid}", f"Could not join {ssid}")
    else:  # let nmcli ask, so the password never appears in a command line
        tui("nmcli", "--ask", "device", "wifi", "connect", ssid, hold=True)


def bluetooth():
    if "Soft blocked: yes" in out("rfkill", "list", "bluetooth"):
        return choose([("Turn bluetooth on", lambda: spawn(BT, "on"))], "bluetooth is off")

    def devices(kind):
        return [l.split(" ", 2)[1:] for l in out("bluetoothctl", "devices", kind).splitlines()
                if l.startswith("Device ") and l.count(" ") >= 2]

    connected = {mac for mac, _ in devices("Connected")}
    entries = []
    for mac, name in devices("Paired"):
        verb = "disconnect" if mac in connected else "connect"
        entries.append((f"{'*' if mac in connected else ' '} {name}",
                        lambda m=mac, n=name, v=verb: report(["bluetoothctl", v, m], f"{n}: {v}ed", f"{n}: {v} failed")))
    choose(entries + [("Pair a device", lambda: tui("bluetui")),
                      ("Turn bluetooth off", lambda: spawn(BT, "off"))], "bluetooth")


def audio():
    default = out("pactl", "get-default-sink").strip()
    entries = [(f"{'*' if s['name'] == default else ' '} {s['description']}",
                lambda n=s["name"]: spawn("pactl", "set-default-sink", n))
               for s in json.loads(out("pactl", "-f", "json", "list", "sinks") or "[]")]
    choose(entries + [("Mute / unmute", lambda: spawn("pamixer", "-t")),
                      ("Mixer", lambda: tui("pulsemixer"))], "audio output", 56)


def confirm(what, action):
    choose([("No", lambda: None), (f"Yes, {what}", action)], f"{what}?")


def power():
    choose([
        ("Lock", lambda: spawn("hyprlock")),
        ("Suspend", lambda: spawn("systemctl", "suspend")),
        ("Log out", lambda: confirm("log out", lambda: spawn("hyprctl", "dispatch", "hl.dsp.exit()"))),
        ("Reboot", lambda: confirm("reboot", lambda: spawn("systemctl", "reboot"))),
        ("Power off", lambda: confirm("power off", lambda: spawn("systemctl", "poweroff"))),
    ], "power")


def screenshot():
    def window():
        w = json.loads(out("hyprctl", "activewindow", "-j") or "{}")
        if w.get("at"):
            geo = f"{w['at'][0]},{w['at'][1]} {w['size'][0]}x{w['size'][1]}"
            sh(f"grim -g '{geo}' - | wl-copy && notify-send -t 2000 Screenshot 'Window copied'")

    def after_close(fn):  # give fuzzel time to leave the screen
        def run():
            time.sleep(0.3)
            fn()
        return run

    choose([
        ("Window to clipboard", after_close(window)),
        ("Region to clipboard", after_close(lambda: sh(
            "g=$(slurp) && grim -g \"$g\" - | wl-copy && notify-send -t 2000 Screenshot 'Region copied'"))),
        ("Screen to clipboard", after_close(lambda: sh(
            "grim - | wl-copy && notify-send -t 2000 Screenshot 'Screen copied'"))),
        ("Screen to file", after_close(lambda: sh(
            "mkdir -p ~/Pictures && grim ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png"
            " && notify-send -t 2000 Screenshot 'Saved to ~/Pictures'"))),
    ], "screenshot")


def clipboard():
    sh("cliphist list | fuzzel --dmenu --width 80 --placeholder clipboard | cliphist decode | wl-copy")


MENUS = {f.__name__: f for f in (main, keys, windows, wifi, bluetooth, audio, power, screenshot, clipboard)}

if __name__ == "__main__":
    name = sys.argv[1] if len(sys.argv) > 1 else "main"
    if name not in MENUS:
        sys.exit(__doc__)
    # fuzzel allows one instance: a menu key replaces whatever menu is open
    if subprocess.run(["pkill", "-x", "fuzzel"]).returncode == 0:
        time.sleep(0.1)
    MENUS[name]()
