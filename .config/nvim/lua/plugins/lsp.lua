return {
  -- 1. Mason (The Installer)
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
    build = ":MasonUpdate",
    opts = { ensure_installed = {} },
    config = function(_, opts)
      require("mason").setup(opts)
    end,
  },

  -- 2. Mason LSP Config (The Bridge)
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      local on_attach = function(client, bufnr)
        -- Delete conflicting default keys
        local opts = { buffer = bufnr }
        pcall(vim.keymap.del, "n", "grr", opts)
        pcall(vim.keymap.del, "n", "gra", opts)
        pcall(vim.keymap.del, "n", "grn", opts)
        pcall(vim.keymap.del, "n", "gri", opts)

        -- ==========================================
        -- LSP KEYMAPS (Moved from keymaps.lua)
        -- ==========================================
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        -- Navigation
        map("n", "gd", "<cmd>Telescope lsp_definitions<cr>", "Go to Definition")
        map("n", "gr", "<cmd>Telescope lsp_references<cr>", "References")
        map("n", "gI", "<cmd>Telescope lsp_implementations<cr>", "Go to Implementation")
        map("n", "gy", "<cmd>Telescope lsp_type_definitions<cr>", "Go to Type Definition")
        
        -- Actions
        map("n", "K", vim.lsp.buf.hover, "Hover Documentation")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
        map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
        
        -- Diagnostics (Inline Error Navigation)
        map("n", "[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
        map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
        map("n", "<leader>cd", vim.diagnostic.open_float, "Line Diagnostics")
      end

      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      require("mason-lspconfig").setup({
        automatic_installation = false,
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup({
              on_attach = on_attach,
              capabilities = capabilities,
            })
          end,
          ["lua_ls"] = function()
            require("lspconfig").lua_ls.setup({
              on_attach = on_attach,
              capabilities = capabilities,
              settings = {
                Lua = {
                  diagnostics = { globals = { "vim" } },
                  workspace = { checkThirdParty = false },
                },
              },
            })
          end,
        },
      })
      
      -- ==========================================
      -- INLINE DIAGNOSTICS CONFIG (The Error Messages)
      -- ==========================================
      vim.diagnostic.config({
        virtual_text = {
          prefix = "●", -- Could be '■', '●', '▎', 'x'
          source = "if_many", -- Or "always"
        },
        float = {
          source = "always",
          border = "rounded",
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },

  -- 3. LSP Config (The Engine)
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
  },

  -- 4. Formatting
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    keys = {
      {
        "<leader>fm",
        function() require("conform").format({ lsp_fallback = true, async = false, timeout_ms = 2000 }) end,
        desc = "Format File"
      }
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        rust = { "rustfmt" }, -- Added for your Rust interest
      },
    },
  },
}
