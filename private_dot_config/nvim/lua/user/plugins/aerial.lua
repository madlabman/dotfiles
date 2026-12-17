return {
	"stevearc/aerial.nvim",
	name = "aerial",
	opts = {
		show_guides = true,
		-- In a window aerial ignores, the telescope picker (<F1>) crashes on its first call.
		ignore = {
			-- the default "special" rule, minus gitsigns revision buffers (:Gshow)
			buftypes = function(bufnr, buftype)
				if vim.startswith(vim.api.nvim_buf_get_name(bufnr), "gitsigns://") then
					return false
				end
				return buftype ~= "" and buftype ~= "help" and vim.bo[bufnr].filetype ~= "man"
			end,
			diff_windows = false,
		},
		filter_kind = {
			"Class",
			"Constructor",
			"Enum",
			"Event",
			"Function",
			"Interface",
			"Module",
			"Method",
			"Struct",
			"Field",
		},
	},
	dependencies = {
		{ "nvim-tree/nvim-web-devicons" },
	},
}
