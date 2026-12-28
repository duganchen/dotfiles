-- My use case here is MAME datfiles.

-- First, we handle the 20mb ones from The Pleasuredome
-- The problem is just rainbow delimiters.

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
		xml = big_rainbow
	}
}

-- And this is for the 306mb ones you get with -listxml. Now you have to worry about
-- TreeSitter (syntax highlighting and folding), rainbow parentheses (even local is)
-- too slow at this scale), and vim-sleuth. Thank you, Google AI.

vim.api.nvim_create_autocmd("BufReadPre", {
	callback = function(args)
		local huge_filesize = 50 * 1024 * 1024 -- 50 MB
		local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
		if ok and stats and stats.size > huge_filesize then
			-- 1. Disable rainbow-delimiters and vim-sleuth
			vim.b[args.buf].rainbow_delimiters = false
			vim.b[args.buf].sleuth_automatic = 0

			-- 2. Disable mini.nvim buffer scanners
			vim.b[args.buf].minihipatterns_disable = true
			vim.b[args.buf].minitrailspace_disable = true

			vim.b[args.buf].is_huge_file = true
		end
	end,
})


-- 3. Stop Treesitter and reset folding/syntax on FileType
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if vim.b[args.buf].is_huge_file then
			vim.treesitter.stop(args.buf)
			vim.bo[args.buf].syntax = "off"
			vim.wo.foldmethod = "manual"
			vim.wo.foldexpr = "0"
		end
	end
})
