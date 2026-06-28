require("nvim-treesitter.configs").setup({
	ensure_installed = {},
	auto_install = false,
	highlight = { enable = true },
	indent = { enable = true },
})

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"

-- Override foldexpr per buffer if parser missing
-- vim.api.nvim_create_autocmd("FileType", {
-- 	callback = function()
-- 		local ft = vim.bo.filetype
-- 		if not parsers.has_parser(ft) then
-- 			-- fallback to manual folding to avoid errors
-- 			vim.opt_local.foldmethod = "manual"
-- 		end
-- 	end,
-- })
--
-- local ts_ok, parsers = pcall(require, "nvim-treesitter.parsers")
-- if ts_ok then
-- 	-- Apply fold settings only if parser exists
-- 	vim.api.nvim_create_autocmd("FileType", {
-- 		callback = function()
-- 			local ft = vim.bo.filetype
-- 			if parsers.has_parser(ft) then
-- 				vim.opt_local.foldmethod = "expr"
-- 				vim.opt_local.foldexpr = "nvim_treesitter#foldexpr()"
-- 			else
-- 				-- fallback: no folding or manual folding
-- 				vim.opt_local.foldmethod = "manual"
-- 				vim.opt_local.foldexpr = ""
-- 			end
-- 		end,
-- 	})
-- end
-- -- Safe nvim-treesitter setup
