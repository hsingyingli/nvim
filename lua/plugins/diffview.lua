-- 用 diffview 檢視 git 改動、檔案歷史與 merge conflict
-- 快捷鍵放在 <leader>gv 底下，避免覆蓋 LazyVim 預設的 <leader>gd / gD / gf
return {
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles" },
    keys = {
      { "<leader>gvv", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open (working tree)" },
      { "<leader>gvm", "<cmd>DiffviewOpen origin/HEAD...HEAD<cr>", desc = "Diffview vs default branch" },
      { "<leader>gvc", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
      { "<leader>gvf", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
      { "<leader>gvh", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview Repo History" },
      { "<leader>gvf", ":DiffviewFileHistory<cr>", mode = "x", desc = "Diffview Selection History" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        merge_tool = { layout = "diff3_mixed" },
      },
      -- 在 diffview 的任何面板按 q 直接關閉
      keymaps = {
        view = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Diffview Close" } } },
        file_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Diffview Close" } } },
        file_history_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Diffview Close" } } },
      },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>gv", group = "diffview" },
      },
    },
  },
}
