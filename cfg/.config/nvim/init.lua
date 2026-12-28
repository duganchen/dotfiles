-- Note: To clean out unused packages, do:
-- :lua vim.pack.update(nil, { offline = true })
-- "gra" on (not active) packages
-- https://www.reddit.com/r/neovim/comments/1r92p2y/comment/o69dr8l/

-- This was a good package management primer
-- https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack.html

-- Just ssh-add your public key to the ssh agent agent before updating packages. It's
-- the best way I could find to deal with the askpass/"Allow Inhibiting Shortcuts"
-- spam (one pair for each plugin, all at the same time!) on GNOME.

-- This is mostly a mini-nvim setup, except with Telescope instead of mini.pick
-- and Oil instead of mini.files.

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim.git", name = "catppuccin" },
	"https://github.com/neovim/nvim-lspconfig.git",
	-- still want this Tim Pope plugin
	"https://github.com/tpope/vim-sleuth.git",
	"https://github.com/nvim-treesitter/nvim-treesitter.git",
	"https://github.com/hjson/vim-hjson.git",
	"https://gitlab.com/HiPhish/rainbow-delimiters.nvim.git",
	-- Yeah lets's just do all of these
	{ src = "git@github.com:nvim-mini/mini.nvim.git", version = "stable" },
	"https://github.com/rafamadriz/friendly-snippets.git",
	"https://github.com/folke/lazydev.nvim.git",
	"https://github.com/mason-org/mason.nvim.git",
	"https://github.com/mason-org/mason-lspconfig.nvim.git",
	"https://github.com/stevearc/conform.nvim.git",
	"https://github.com/nvim-treesitter/nvim-treesitter-textobjects.git",

	-- Popular and well-tested, so why not.
	-- Telescope's recommendation is to pin to the latest release tag.
	"https://github.com/nvim-lua/plenary.nvim.git",
	{ src = "https://github.com/nvim-telescope/telescope.nvim.git", version = "v0.2.1" },
	-- This is there because mini.starter uses it
	"https://github.com/nvim-telescope/telescope-file-browser.nvim",

	"https://github.com/stevearc/oil.nvim.git"
})

-- Code is from:
-- https://github.com/HiPhish/rainbow-delimiters.nvim/discussions/130
local big_rainbow = function(bufnr)
	-- Use the local strategy for every file above, let's say for now, 10mb
	local max_size = 10 * 1024 * 1024
	local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(bufnr))
	if ok and stats and stats.size > max_size then
		return 'rainbow-delimiters.strategy.local'
	end
	return 'rainbow-delimiters.strategy.global'
end

vim.g.rainbow_delimiters = {
	strategy = {
		[''] = 'rainbow-delimiters.strategy.global',
		-- My current use case for this is 20MB MAME datfiles
		xml = big_rainbow
	}
}

require("lazydev").setup({
	library = {
		path = "${3rd}/luv/library",
		words = {
			"vim%.uv"
		}
	}
})

require('oil').setup()
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- These work well with Ubuntu's default purple terminal:
-- https://github.com/rose-pine/neovim
-- https://github.com/edeneast/nightfox.nvim

-- From Kickstart
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name = ev.data.spec.name
		local kind = ev.data.kind
		if kind ~= "install" and kind ~= "update" then
			return
		end

		if name == "nvim-treesitter" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
			return
		end
	end,
})

require("catppuccin").setup({ transparent_background = true })

-- I like Lualine, fugitive, fidget, etc, but whatever. Let's go with this kit.
-- Think about replacing as of 0.13:
-- https://www.reddit.com/r/neovim/comments/1bq0cxy/minidiff_work_with_diff_hunks_interactively/
-- https://www.reddit.com/r/neovim/comments/1uh24id/new_builtin_directory_viewer/

require("mini.basics").setup()

require('mini.bracketed').setup({

	-- f/F is now function call
	file = { suffix = '' },
	-- c/C is now class
	comment = { suffix = '' },
})

require("mini.cmdline").setup()
require("mini.completion").setup()

-- The scope of mini-nvim's git support is correct.
-- If you want a diff view, use "git difftool" (with git.mergetool set to nvimdiff).
-- If manually copying and pasting from a previous state, difftool against the the working tree and save the right pane:
-- git difftool commit-ish -- path/to/file.ext
-- And if you want blame, use tig ("tig blame").
require("mini.diff").setup()
require("mini.git").setup()

require("mini.hipatterns").setup()

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.misc").setup()
MiniMisc.setup_restore_cursor()

require("mini.notify").setup()
require("mini.pairs").setup()
require("mini.sessions").setup()

local starter = require("mini.starter")
starter.setup({
	items = {
		starter.sections.telescope(),
		starter.sections.recent_files(),
		starter.sections.sessions(),
		starter.sections.builtin_actions()
	},
})

require("mini.statusline").setup()
require("mini.surround").setup()

require("mini.trailspace").setup()
require("mini.visits").setup()

-- Copy and paste from the mini.snippets README
local gen_loader = require("mini.snippets").gen_loader
require("mini.snippets").setup({
	snippets = {
		-- Load custom file with global snippets first (adjust for Windows)
		gen_loader.from_file("~/.config/nvim/snippets/global.json"),

		-- Load snippets based on current language by reading files from
		-- "snippets/" subdirectories from 'runtimepath' directories.
		gen_loader.from_lang(),
	},
})

require("mason").setup()

-- not using cmake-language-server because of this:
-- https://github.com/regen100/cmake-language-server/issues/108
-- Apart from that, this started from Helix's default list.
-- My setup ensures that, for the specific example of Python, pyrefly is used as the lsp
-- and ruff is used as the formatter.
local lsps = {
	"bashls",
	"clangd",
	"eslint",
	"neocmake",
	"cssls",
	"fish_lsp",
	"gopls",
	"html",
	"jsonls",
	"lua_ls",
	"marksman",
	"pyrefly",
	"rust_analyzer",
	"tombi",
	"yamlls",
}
require("mason-lspconfig").setup({
	automatic_enable = lsps,
	ensure_installed = lsps
})

vim.lsp.config('gopls', {
	settings = {
		gopls = {
			-- WHY are inlay hints disabled by default
			-- https://www.reddit.com/r/neovim/comments/172v2pn/comment/k3yys0v/
			["ui.inlayhint.hints"] = {
				compositeLiteralFields = true,
				constantValues = true,
				parameterNames = true
			},

		}
	}
})

vim.lsp.config('rust_analyzer', {
	settings = {
		['rust-analyzer'] = { check = { command = 'clippy' } }
	}
})

-- Note that mini.basics has set the leader key to space
-- Inspired by Kickstart's setup, which starts finders with "<space>" s.
-- Should probably add a jumplist search, now that I've switch from MiniPick
-- (which doesn't have it) to Telescope (which does)

-- These mostly match LazyVim's bindings

local builtin = require('telescope.builtin')
vim.keymap.set("n", "<leader>,", builtin.buffers, { desc = "Search Buffers" })
vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "Search [f]iles" })
vim.keymap.set("n", "<leader>/", builtin.live_grep, { desc = "Live Grep" })

-- from LazyVim
vim.keymap.set("n", "<leader>sS", builtin.lsp_workspace_symbols, { desc = "[S]earch [S]ymbols (workspace)" })
vim.keymap.set("n", "<leader>ss", builtin.lsp_document_symbols, { desc = "[S]search [s]ymbols (document)" })
vim.keymap.set("n", "<leader>sm", builtin.marks, { desc = "[S]earch [m]arks" })

vim.cmd.colorscheme("catppuccin-macchiato")

vim.o.relativenumber = true
vim.o.ignorecase = false

-- https://www.reddit.com/r/neovim/comments/1jmqd7t/sorry_ufo_these_7_lines_replaced_you/
vim.o.foldenable = true
vim.o.foldlevel = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.opt.foldcolumn = "1"

vim.opt.timeoutlen = 300
vim.o.updatetime = 250

-- https://www.lazyvim.org/configuration/general
vim.opt.fillchars = {
	foldopen = "",
	foldclose = "",
	fold = " ",
	foldsep = " ",
	diff = "╱",
	eob = " ",
}

-- More cargo-culting from Kickstart
vim.loader.enable()
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Symbol jumps are Ctrl-] and Ctrl-^
-- Format (with conform) is gq
-- Toggling auto-format is added by conform.lua
-- See also :h lsp-defaults. gra, grn, etc.

vim.keymap.set("n", "<leader>ch", function()
	-- This is from Google AI, although the source it gave was this:
	-- https://youtu.be/Qn6YkDk8FoI?si=56q19euSqHBE3FfG
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
	-- Or "K" (shift-k) with the cursor over an identifier.
end, { desc = "Toggle inlay [h]ints" })

vim.keymap.set("n", "<leader>cg", MiniDiff.toggle_overlay, { desc = "Toggle [g]it overlay" })

-- Taken directly from here:
-- https://github.com/LazyVim/LazyVim/discussions/7254#discussioncomment-18623493
vim.api.nvim_create_autocmd("BufReadPost", {
	desc = "Drop the empty [No Name] buffer left by `nvim .`",
	callback = function(args)
		vim.schedule(function()
			for _, b in ipairs(vim.api.nvim_list_bufs()) do
				if b ~= args.buf
				    and vim.bo[b].buflisted
				    and vim.bo[b].buftype == ""
				    and vim.api.nvim_buf_get_name(b) == ""
				    and not vim.bo[b].modified
				    and vim.api.nvim_buf_line_count(b) == 1
				    and vim.api.nvim_buf_get_lines(b, 0, 1, false)[1] == ""
				    and #vim.fn.win_findbuf(b) == 0
				then
					vim.api.nvim_buf_delete(b, {})
				end
			end
		end)
	end,
})

-- Because I keep accidentally wq'<enter> and getting files named '
vim.cmd.cabbrev("wq'", "wq")

require('plugins.conform')
require('plugins.diagnostics')
require('plugins.minibufremove')
require('plugins.miniclue')
require('plugins.textobjects')
require('plugins.treesitter')
require('plugins.minipairs')
