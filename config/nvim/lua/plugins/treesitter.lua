return {
	{
		"nvim-treesitter/nvim-treesitter",
		-- "neovim-treesitter/nvim-treesitter"
		branch = "main",
		build = function()
			require("nvim-treesitter.install").update({ with_sync = true })()
		end,
	},
  -- Currently not supporting the main brach of nvim-treesitter
	-- {
	-- 	"RRethy/nvim-treesitter-textsubjects",
	-- 	config = function()
	-- 		require("nvim-treesitter-textsubjects").configure({
	-- 			prev_selection = ",",
	-- 			keymaps = {
	-- 				["."] = "textsubjects-smart",
	-- 				[";"] = "textsubjects-container-outer",
	-- 				["i;"] = "textsubjects-container-inner",
	-- 			},
	-- 		})
	-- 	end,
	-- 	dependencies = "nvim-treesitter/nvim-treesitter",
	-- },
	-- {
	-- 	"neovim-treesitter/nvim-treesitter",
	-- 	dependencies = { "neovim-treesitter/treesitter-parser-registry" },
	-- 	lazy = false,
	-- 	build = ":TSUpdate",
	-- },
	{
		"windwp/nvim-ts-autotag",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},
	-- {
	-- 	"RRethy/nvim-treesitter-textsubjects",
	-- 	dependencies = { "nvim-treesitter/nvim-treesitter" },
	-- },
	-- {
	-- 	"mfussenegger/nvim-ts-hint-textobject",
	-- 	config = function()
	-- 		require("tsht").config.hint_keys = {
	-- 			"h",
	-- 			"j",
	-- 			"f",
	-- 			"d",
	-- 			"n",
	-- 			"v",
	-- 			"s",
	-- 			"l",
	-- 			"a",
	-- 		}
	-- 	end,
	--
	-- 	-- dependencies = { "nvim-treesitter/nvim-treesitter" },
	-- },
	-- {
	-- 	"theHamsta/nvim-semantic-tokens",
	-- 	config = function()
	-- 		require("nvim-semantic-tokens").setup({
	-- 			preset = "default",
	-- 			highlighters = {
	-- 				require("nvim-semantic-tokens.table-highlighter"),
	-- 			},
	-- 		})
	-- 	end,
	-- 	ependencies = { "nvim-treesitter/nvim-treesitter" },
	-- },
}
