-- Ink & Paper (see ~/dotfiles/PALETTE.md). Hierarchy via paper/dim/mute + weight; signal for focus.
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "inkpaper"
vim.o.termguicolors = true
vim.o.background = "dark"

local c = {
	ink = "#0b0b0d", surface = "#141416", rule = "#2a2926", mute = "#6b665c",
	dim = "#a39a88", paper = "#f1e2c6", signal = "#e0a030", err = "#c0503c", ok = "#8a9a6a",
}
local function hi(g, o) vim.api.nvim_set_hl(0, g, o) end

local groups = {
	Normal = { fg = c.paper, bg = "NONE" }, NormalNC = { fg = c.paper, bg = "NONE" },
	NormalFloat = { fg = c.paper, bg = c.ink }, FloatBorder = { fg = c.rule, bg = c.ink },
	FloatTitle = { fg = c.paper, bold = true },
	Cursor = { fg = c.ink, bg = c.signal }, CursorLine = { bg = c.surface },
	CursorLineNr = { fg = c.signal, bold = true }, LineNr = { fg = c.mute },
	SignColumn = { bg = "NONE" }, ColorColumn = { bg = c.surface },
	VertSplit = { fg = c.rule }, WinSeparator = { fg = c.rule },
	Visual = { bg = c.rule }, Search = { fg = c.ink, bg = c.signal }, IncSearch = { fg = c.ink, bg = c.paper },
	CurSearch = { fg = c.ink, bg = c.signal, bold = true },
	MatchParen = { fg = c.signal, bold = true, underline = true },
	Pmenu = { fg = c.dim, bg = c.ink }, PmenuSel = { fg = c.ink, bg = c.paper },
	PmenuSbar = { bg = c.surface }, PmenuThumb = { bg = c.rule },
	StatusLine = { fg = c.dim, bg = c.ink }, StatusLineNC = { fg = c.mute, bg = c.ink },
	Folded = { fg = c.mute, bg = c.surface }, NonText = { fg = c.rule }, EndOfBuffer = { fg = c.ink },
	Whitespace = { fg = c.rule }, Directory = { fg = c.paper, bold = true },
	Title = { fg = c.paper, bold = true }, ErrorMsg = { fg = c.err }, WarningMsg = { fg = c.signal },
	MoreMsg = { fg = c.dim }, Question = { fg = c.signal },
	-- syntax: restrained. paper = structure, dim = literals, mute = commentary
	Comment = { fg = c.mute, italic = true }, Constant = { fg = c.dim }, String = { fg = c.dim },
	Character = { fg = c.dim }, Number = { fg = c.paper }, Boolean = { fg = c.paper, bold = true },
	Identifier = { fg = c.paper }, Function = { fg = c.paper, bold = true },
	Statement = { fg = c.signal }, Keyword = { fg = c.signal }, Conditional = { fg = c.signal },
	Repeat = { fg = c.signal }, Operator = { fg = c.dim }, PreProc = { fg = c.dim },
	Type = { fg = c.paper, italic = true }, Special = { fg = c.dim }, Delimiter = { fg = c.mute },
	Todo = { fg = c.ink, bg = c.signal, bold = true }, Error = { fg = c.err },
	Underlined = { underline = true },
	DiagnosticError = { fg = c.err }, DiagnosticWarn = { fg = c.signal },
	DiagnosticInfo = { fg = c.dim }, DiagnosticHint = { fg = c.mute },
	DiagnosticUnderlineError = { undercurl = true, sp = c.err },
	DiagnosticUnderlineWarn = { undercurl = true, sp = c.signal },
	DiffAdd = { fg = c.ok }, DiffChange = { fg = c.dim }, DiffDelete = { fg = c.err },
	Added = { fg = c.ok }, Changed = { fg = c.dim }, Removed = { fg = c.err },
	GitSignsAdd = { fg = c.ok }, GitSignsChange = { fg = c.dim }, GitSignsDelete = { fg = c.err },
	-- treesitter links resolve through the base groups above
	["@variable"] = { fg = c.paper }, ["@property"] = { fg = c.paper },
	["@punctuation"] = { fg = c.mute }, ["@constructor"] = { fg = c.paper },
	-- plugins
	TelescopeNormal = { bg = c.ink }, TelescopeBorder = { fg = c.rule, bg = c.ink },
	TelescopeSelection = { fg = c.ink, bg = c.paper }, TelescopeMatching = { fg = c.signal, bold = true },
	OilGitStatusIndex = { fg = c.ok }, OilGitStatusWorkingTree = { fg = c.signal },
	OilGitStatusIndexDeleted = { fg = c.err }, OilGitStatusWorkingTreeDeleted = { fg = c.err },
	OilGitStatusIndexUntracked = { fg = c.dim }, OilGitStatusWorkingTreeUntracked = { fg = c.dim },
	BufferLineFill = { bg = c.ink },
	WhichKeyBorder = { fg = c.rule }, NotifyBackground = { bg = c.ink },
}
for g, o in pairs(groups) do hi(g, o) end
