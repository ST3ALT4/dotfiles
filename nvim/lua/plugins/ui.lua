vim.cmd.colorscheme("inkpaper")

pcall(function()
	require("notify").setup({
		background_colour = "#0b0b0d",
	})
end)

require("noice").setup({
	lsp = {
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
			["cmp.entry.get_documentation"] = true,
		},
	},
	presets = {
		bottom_search = true,
		command_palette = true,
		long_message_to_split = true,
		inc_rename = false,
		lsp_doc_border = true,
	},
})

require("lualine").setup({
	options = {
		theme = (function()
			local c = { ink = "#0b0b0d", rule = "#2a2926", mute = "#6b665c", dim = "#a39a88", paper = "#f1e2c6", signal = "#e0a030" }
			local function m(a) return { a = { fg = a, bg = c.ink, gui = "bold" }, b = { fg = c.dim, bg = c.ink }, c = { fg = c.mute, bg = c.ink } } end
			return { normal = m(c.paper), insert = m(c.signal), visual = m(c.signal), replace = m(c.signal), command = m(c.dim), inactive = m(c.mute) }
		end)(),
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = {
			{
				"branch",
				fmt = function(str)
					if #str > 5 then
						return str:sub(1, 5) .. "…"
					end
					return str
				end,
			},
			"diff",
		},
		lualine_c = {
			{
				"filename",
				path = 1,
				file_status = true,
				fmt = function(str)
					local sep = package.config:sub(1, 1)
					local parts = {}
					for part in string.gmatch(str, "([^" .. sep .. "]+)") do
						table.insert(parts, part)
					end
					if #parts == 1 then
						return parts[1]
					end
					local result = {}
					for i = 1, #parts - 1 do
						table.insert(result, parts[i]:sub(1, 1))
					end
					table.insert(result, parts[#parts])
					return table.concat(result, sep)
				end,
			},
		},
		lualine_x = { { function() local ok, w = pcall(require, "wisp"); return (ok and type(w.statusline) == "function") and w.statusline() or "" end }, "diagnostics", "filetype" },
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
	tabline = {},
	inactive_sections = {
		lualine_c = { { "filename", path = 1, file_status = true } },
	},
	extensions = {},
})

vim.diagnostic.config({
	virtual_text = { current_line = true },
	jump = {
		on_jump = function()
			vim.diagnostic.open_float()
		end,
	},
})

require("bufferline").setup({
	options = {
		mode = "buffers",
		separator_style = { "", "" },
		show_buffer_close_icons = true,
		show_close_icon = true,
	},
})

require("which-key").setup({
	spec = {
		{ "<leader>a", group = "AI / Wisp" },
		{ "<leader>s", group = "Search / Quickfix" },
		{ "<leader>b", group = "Bookmarks / Buffers" },
		{ "<leader>g", group = "Diagnostics" },
		{ "<leader>l", group = "LSP" },
	},
})
