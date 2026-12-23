-- Neovim 0.12+ uses nvim-treesitter (main) for parser management and
-- built-in vim.treesitter.start() for highlighting.
local parsers = {
	"javascript",
	"typescript",
	"python",
	"c",
	"lua",
	"vim",
	"vimdoc",
	"query",
	"htmldjango",
	"rust",
}

-- Parsers from pacman (tree-sitter-python etc.) need nvim-treesitter's queries on the runtimepath
local queries = vim.api.nvim_get_runtime_file("lua/nvim-treesitter/init.lua", false)[1]
if queries then
	vim.opt.runtimepath:append(vim.fs.joinpath(queries:match("^(.*)/lua/nvim%-treesitter/init%.lua$"), "runtime"))
end

local ok, ts = pcall(require, "nvim-treesitter")
if ok and ts.install and vim.fn.executable("tree-sitter") == 1 then
	local missing = vim.tbl_filter(function(lang)
		return not pcall(vim.treesitter.language.inspect, lang)
	end, parsers)
	if #missing > 0 then
		pcall(ts.install, missing)
	end
end

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
