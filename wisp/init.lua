-- ~/.config/wisp/init.lua — laptop (daily driver). Inference runs on the NUC over Tailscale.
-- LuaLS type-checking and hover documentation are configured via `.luarc.json` + `lua/wisp_meta.lua`.
-- Run `wisp config show` anytime to inspect every resolved default and active profile setting.

-- Register explicit built-in presets ("daily_driver", "max", "eco") with descriptions.
require("profiles")

wisp.setup({
  -- "daily_driver": this machine stays responsive; no model runs locally.
  machine = "daily_driver",

  -- 1. Where models run: the NUC (`nix`) serves llama-server over Tailscale (MagicDNS name).
  backends = {
    nix = { kind = "llama_cpp", url = "http://nix:8080" },       -- Qwen3.5-35B-A3B
    nix_fast = { kind = "llama_cpp", url = "http://nix:8081" },  -- Qwen3.5-4B
    laptop = { kind = "llama_cpp" },   -- wisp starts local llama-servers on demand
  },

  -- 2. What to load. `name` = a model the server already serves.
  models = {
    agentic = { backend = "nix", name = "Qwen3.5-35B-A3B" },
    fast = { backend = "nix_fast", name = "Qwen3.5-4B" },
    -- Inline completion for wisp.nvim (ghost text); started on first use, not with wispd.
    fim = {
      backend = "laptop",
      file = "~/models/qwen2.5-coder-1.5b-q8_0.gguf",
      ctx = 8192, preload = false,
      threads = 13, speculative = { type = "ngram-cache" },  -- from `wisp server bench --quick fim`
    },
    -- Local small model (download with: WISP_MODEL_DIR=~/models ~/models/download.sh fast):
    -- small = { backend = "laptop", file = "~/models/Qwen3.5-4B-Q4_K_M.gguf",
    --           speculative = { type = "ngram-mod" } },
  },

  -- 3. Who does what.
  roles = {
    main = "agentic",
    -- With a local small model: main = "small", assistant = { model = "agentic", when = { "ask", "stuck" } },
    -- Custom role on the NUC's 4B; Lua decides when to use it (lua/router.lua, wisp.infer).
    fast = { model = "fast", reasoning_effort = "off" },
  },

  -- Active defaults (uncomment to customize; hover any field in your editor or run `wisp config show`):
  -- machine = { preset = "daily_driver", max_swap_used_mib = 512 },  -- instead of the line at the top
  -- agent = { max_steps = 50, auto_approve = false },  -- no step limit unless you set one
  -- verify = { auto_verify = true, lsp_diagnostics = true },
  -- ide = { enabled = true, max_diagnostics = 15, interactive_approval = true },
})

-- Routing/compaction policy in Lua (leaf tasks + summaries -> `fast` on the NUC).
-- Enable once the NUC serves the 4B on :8081:
-- require("router")
