return {
	"github/copilot.vim",
	event = "InsertEnter",
	cmd = "Copilot", -- load early for :Copilot setup / status
	-- defaults: <Tab> accept, <M-]>/<M-[> next/prev suggestion, <C-]> dismiss
	-- (no clash with blink.cmp, which accepts with <CR>)
}
