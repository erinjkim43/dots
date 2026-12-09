-- Official Claude Code IDE integration (same protocol as the VS Code/Cursor
-- extension): runs the `claude` CLI in a side terminal, and Claude can read
-- selections and open native diffs in this nvim instance. Uses your Claude
-- subscription login.
return {
	"coder/claudecode.nvim",
	dependencies = { "folke/snacks.nvim" },
	cmd = {
		"ClaudeCode",
		"ClaudeCodeFocus",
		"ClaudeCodeSend",
		"ClaudeCodeAdd",
		"ClaudeCodeDiffAccept",
		"ClaudeCodeDiffDeny",
	},
	keys = {
		{ "<leader>it", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude Code" },
		{ "<leader>if", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude Code" },
		{ "<leader>is", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude Code" },
		{ "<leader>ib", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer to Claude Code" },
		{ "<leader>iy", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude diff" },
		{ "<leader>in", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny Claude diff" },
	},
	opts = {},
}
