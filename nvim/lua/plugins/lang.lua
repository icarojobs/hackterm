-- ============================================================================
--  Configuração de Linguagens — HackTerm
--  PHP, Laravel/Blade, JavaScript, TypeScript, Go, Python
--  Tudo lazy-loaded por filetype para máxima performance.
-- ============================================================================

return {
  -- ── Treesitter: parsers adicionais ────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- PHP / Laravel
        "php",
        "phpdoc",
        "blade",
        -- JavaScript / TypeScript (extras já adicionam, mas garantimos)
        "javascript",
        "typescript",
        "tsx",
        "jsdoc",
        -- Go (extra já adiciona)
        "go",
        "gomod",
        "gosum",
        "gowork",
        -- Python (extra já adiciona)
        "python",
        -- Web
        "html",
        "css",
        "json",
        "yaml",
        "toml",
        "dockerfile",
      },
    },
  },

  -- ── LSP: servidores adicionais ────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Intelephense: melhor LSP para PHP/Laravel
        -- O extra lang.php já configura, mas adicionamos suporte a Blade
        intelephense = {
          filetypes = { "php", "blade" },
          settings = {
            intelephense = {
              files = {
                associations = { "*.php", "*.blade.php" },
              },
              stubs = {
                "apache",
                "bcmath",
                "bz2",
                "calendar",
                "com_dotnet",
                "Core",
                "ctype",
                "curl",
                "date",
                "dba",
                "dom",
                "enchant",
                "exif",
                "FFI",
                "fileinfo",
                "filter",
                "fpm",
                "ftp",
                "gd",
                "gettext",
                "gmp",
                "hash",
                "iconv",
                "imap",
                "intl",
                "json",
                "ldap",
                "libxml",
                "mbstring",
                "meta",
                "mysqli",
                "oci8",
                "odbc",
                "openssl",
                "pcntl",
                "pcre",
                "PDO",
                "pdo_ibm",
                "pdo_mysql",
                "pdo_pgsql",
                "pdo_sqlite",
                "pgsql",
                "Phar",
                "posix",
                "pspell",
                "readline",
                "Reflection",
                "session",
                "shmop",
                "SimpleXML",
                "snmp",
                "soap",
                "sockets",
                "sodium",
                "SPL",
                "sqlite3",
                "standard",
                "superglobals",
                "sysvmsg",
                "sysvsem",
                "sysvshm",
                "tidy",
                "tokenizer",
                "xml",
                "xmlreader",
                "xmlrpc",
                "xmlwriter",
                "xsl",
                "Zend OPcache",
                "zip",
                "zlib",
                -- Laravel
                "wordpress",    -- útil para quem trabalha com WP também
              },
              environment = {
                phpVersion = "8.3",
              },
            },
          },
        },
      },
    },
  },

  -- ── Mason: ferramentas extras ─────────────────────────────────────────────
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- PHP
        "intelephense",
        "php-cs-fixer",
        "phpstan",
        -- JavaScript / TypeScript
        "typescript-language-server",
        "prettier",
        "eslint-lsp",
        -- Go
        "gopls",
        "goimports",
        "gofumpt",
        "delve",
        -- Python
        "pyright",
        "ruff",
        "debugpy",
      },
    },
  },

  -- ── Conform: formatadores por filetype ────────────────────────────────────
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        php = { "php_cs_fixer" },
        blade = { "blade-formatter" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        go = { "goimports", "gofumpt" },
        python = { "ruff_format" },
      },
    },
  },

  -- ── nvim-lint: linters por filetype ───────────────────────────────────────
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        php = { "phpstan" },
        python = { "ruff" },
      },
    },
  },

  -- ── Blade: filetype detection + treesitter ────────────────────────────────
  -- Laravel Blade templates (.blade.php)
  {
    dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":h:h:h"),
    name = "hackterm-blade",
    lazy = false,
    priority = 900,
    init = function()
      -- Registra filetype para Blade
      vim.filetype.add({
        pattern = {
          [".*%.blade%.php"] = "blade",
        },
      })

      -- Registra o parser blade para o filetype blade
      vim.treesitter.language.register("blade", "blade")
    end,
  },

  -- ── nvim-ts-autotag: auto-close tags (HTML, JSX, Blade) ──────────────────
  {
    "windwp/nvim-ts-autotag",
    ft = {
      "html",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
      "vue",
      "xml",
      "php",
      "blade",
    },
  },
}
