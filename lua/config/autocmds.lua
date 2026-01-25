vim.api.nvim_create_autocmd("User", {
	callback = function()
		vim.opt.showtabline = 1
	end,
})

vim.opt.clipboard = ""
