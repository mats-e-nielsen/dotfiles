-- Configure conform.nvim (already bundled with LazyVim as the default formatter)
-- https://github.com/stevearc/conform.nvim
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "markdownlint-cli2" },
        python = { "ruff_format" },
        go = { "goimports", "gofmt" },
        rust = { "rustfmt" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      },
    },
  },

  -- Use a shared markdownlint config (MD013 line-length disabled)
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local cfg = vim.fn.stdpath("config") .. "/markdownlint.yaml"
      opts.linters = opts.linters or {}
      opts.linters["markdownlint-cli2"] = opts.linters["markdownlint-cli2"] or {}
      opts.linters["markdownlint-cli2"].args = { "--config", cfg, "-" }
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      local cfg = vim.fn.stdpath("config") .. "/markdownlint.yaml"
      opts.formatters = opts.formatters or {}
      opts.formatters["markdownlint-cli2"] = vim.tbl_deep_extend("force", opts.formatters["markdownlint-cli2"] or {}, {
        args = { "--config", cfg, "--fix", "$FILENAME" },
      })
    end,
  },

  -- make sure the formatter binaries are installed via mason
  -- (format-on-save is already enabled by default via vim.g.autoformat in LazyVim)
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- stylua, shfmt (LazyVim core), goimports/gofumpt (go extra) and
        -- markdownlint-cli2 (markdown extra) are already installed; listing them
        -- twice makes mason try to install them concurrently and error.
        "prettier",
        "ruff",
      },
    },
  },
}
