return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "groovy" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        groovyls = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "npm-groovy-lint" } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- npm-groovy-lint cold-starts a JVM (CodeNarc server), so allow a longer timeout
        groovy = { "npm-groovy-lint", timeout_ms = 15000 },
      },
      formatters = {
        ["npm-groovy-lint"] = {
          args = { "--format", "$FILENAME" },
        },
      },
    },
  },
}
