-- https://github.com/apple/pkl-neovim#lazynvim-setup
return {
	{
		"apple/pkl-neovim",
		ft = "pkl",
		dependencies = {
			{
				"nvim-treesitter/nvim-treesitter",
				build = function(_)
					vim.cmd("TSUpdate")
				end,
			},
			{
				"mason-org/mason.nvim",
				opts = {
					ensure_installed = {
						"pkl-lsp",
					},
				},
			},
		},
		build = function()
			require("pkl-neovim").init()

			-- Set up syntax highlighting.
			vim.cmd("TSInstall pkl")
		end,
		init = function()
			vim.g.pkl_neovim = {
				start_command = { "pkl-lsp" },
				pkl_cli_path = vim.fs.normalize(
					vim.trim(
						vim
							.system({ "mise", "which", "pkl" }, { text = true })
							:wait().stdout
					)
				),
			}
		end,
	},
}
