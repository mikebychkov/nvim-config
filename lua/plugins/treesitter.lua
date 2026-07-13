-- return {
-- 	"nvim-treesitter/nvim-treesitter",
--     branch = "main",
-- 	build = ":TSUpdate",
-- 	config = function()
-- 		-- local treesitter_config = require("nvim-treesitter.configs")
-- 		local treesitter_config = require("nvim-treesitter")
-- 		treesitter_config.setup({
-- 			ensure_installed = {
--                 "c",
-- 				"lua",
-- 				"vim",
-- 				"vimdoc",
-- 				"luadoc",
-- 				"markdown",
-- 				"java",
-- 				"groovy",
-- 				"json",
-- 				"javascript",
-- 				"typescript",
-- 				"clojure",
--                 "query",
--                 "markdown",
--                 "markdown_inline",
--                 "go",
--                 "python"
-- 			},
-- 			highlight = { enable = true },
-- 			indent = { enable = true },
--             query_linter = {
--                 enable = true,
--                 use_virtual_text = true,
--                 lint_events = {"BufWrite", "CursorHold"},
--             },
-- 		})
-- 	end,
-- }

local languages = {
  "c",
  "lua",
  "vim",
  "vimdoc",
  "luadoc",
  "markdown",
  "java",
  "groovy",
  "json",
  "javascript",
  "typescript",
  "clojure",
  "query",
  "markdown_inline",
  "go",
  "python",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",

    -- Новая ветка не поддерживает lazy-loading.
    lazy = false,

    build = ":TSUpdate",

    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.setup({})

      -- Аналог старого ensure_installed.
      treesitter.install(languages)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = languages,
        callback = function()
          -- Встроенная подсветка Neovim через Tree-sitter.
          pcall(vim.treesitter.start)

          -- Экспериментальные Tree-sitter-отступы.
          vim.bo.indentexpr =
            "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
