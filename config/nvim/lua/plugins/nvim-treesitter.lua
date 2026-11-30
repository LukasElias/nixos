require("nvim-treesitter").setup({
	highlight = { enable = true },
	indent = { enable = true },
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("treesitter-auto-start", { clear = true }),
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
