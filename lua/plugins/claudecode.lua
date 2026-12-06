return {
  "coder/claudecode.nvim",
  opts = {
    terminal = {
      snacks_win_opts = {
        keys = {
          -- Snacks 預設的雙擊 <Esc> 會把第一次 <Esc> 送進 terminal，導致 Claude 被中斷。
          -- 在 Claude 視窗停用它，讓 <Esc> 完整交給 Claude Code。
          term_normal = false,
          -- 改用 <C-q> 退出 terminal mode（回到 normal mode）
          claude_normal = {
            "<C-q>",
            function()
              vim.cmd("stopinsert")
            end,
            mode = "t",
            desc = "Exit terminal mode",
          },
        },
      },
    },
  },
}
