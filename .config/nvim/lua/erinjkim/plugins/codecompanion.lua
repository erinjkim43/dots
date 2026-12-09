-- Chat buffer + inline edits, Cursor-composer style. Talks to agent CLIs over
-- ACP, so it reuses existing subscription logins instead of API keys:
--   claude_code -> `claude` (default, Claude subscription)
--   cursor_cli  -> `cursor-agent` (Cursor subscription)
-- Switch adapter inside a chat buffer with `ga`.
return {
	"olimorris/codecompanion.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions", "CodeCompanionCmd" },
	keys = {
		{ "<leader>ii", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "Toggle AI chat" },
		{ "<leader>ia", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI action palette" },
		{ "<leader>ic", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Add selection to AI chat" },
		{ "<leader>ie", ":CodeCompanion ", mode = "v", desc = "AI inline edit (type prompt)", silent = false },
	},
	opts = {
		adapters = {
			acp = {
				claude_code = function()
					return require("codecompanion.adapters").extend("claude_code", {
						env = {
							-- Upstream bug: if this var is unset, CodeCompanion passes the
							-- literal string "CLAUDE_CODE_OAUTH_TOKEN" into the bridge's env,
							-- which sends it as the bearer token (401 invalid bearer token).
							-- Resolving it ourselves keeps an unset var unset, so the bridge
							-- falls back to the keychain login from the claude CLI.
							CLAUDE_CODE_OAUTH_TOKEN = function()
								return os.getenv("CLAUDE_CODE_OAUTH_TOKEN")
							end,
						},
					})
				end,
			},
		},
		interactions = {
			chat = { adapter = "claude_code" },
		},
	},
}
