return {
  {
    "blazkowolf/gruber-darker.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      italic = {
        strings = false,
        comments = false,
        operators = false,
        folds = false,
      },
    },
    config = function()
      vim.cmd.colorscheme("gruber-darker")

      -- Keep Gruber Darker's syntax colors, but use a true black editor background.
      vim.cmd([[
        highlight Normal guibg=#000000 ctermbg=0
        highlight NormalNC guibg=#000000 ctermbg=0
        highlight NormalFloat guibg=#000000 ctermbg=0
        highlight FloatBorder guibg=#000000 ctermbg=0
        highlight SignColumn guibg=#000000 ctermbg=0
        highlight FoldColumn guibg=#000000 ctermbg=0
        highlight EndOfBuffer guibg=#000000 ctermbg=0
        highlight MsgArea guibg=#000000 ctermbg=0
      ]])

      -- Disable italics while preserving Gruber Darker's colors.
      vim.cmd([[
        highlight Comment gui=NONE cterm=NONE
        highlight Keyword gui=NONE cterm=NONE
        highlight Function gui=NONE cterm=NONE
        highlight Type gui=NONE cterm=NONE
        highlight String gui=NONE cterm=NONE
        highlight Identifier gui=NONE cterm=NONE
      ]])
    end,
  },
  {
    "nvim-lua/plenary.nvim",
    lazy = true,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 0,
    },
  },
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      {
        "<leader>ff",
        function()
          require("telescope.builtin").find_files()
        end,
        desc = "Telescope find files",
      },
      {
        "<leader>/",
        function()
          require("telescope.builtin").live_grep()
        end,
        desc = "Telescope live grep",
      },
      {
        "<leader>b",
        function()
          require("telescope.builtin").buffers()
        end,
        desc = "Telescope buffers",
      },
      {
        "<leader>fh",
        function()
          require("telescope.builtin").help_tags()
        end,
        desc = "Telescope help tags",
      },
    },
  },
  {
    "folke/trouble.nvim",
    cmd = {
      "Trouble",
      "TroubleToggle",
    },
    keys = {
      {
        "<leader>xq",
        "<cmd>TroubleToggle quickfix<cr>",
        silent = true,
        noremap = true,
      },
    },
    opts = {
      icons = false,
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
      {
        "nvim-treesitter/playground",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
      },
      {
        "nvim-treesitter/nvim-treesitter-context",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
      },
    },
    config = function()
      local parser_install_dir = vim.fn.stdpath("data") .. "/site"
      vim.opt.runtimepath:prepend(parser_install_dir)

      require("nvim-treesitter.configs").setup({
        parser_install_dir = parser_install_dir,
        ensure_installed = {
          "javascript",
          "typescript",
          "c",
          "lua",
          "rust",
          "python",
          "go",
          "dart",
        },
        sync_install = false,
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,
        },
      })
    end,
  },
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<CR>" },
    },
  },
  {
    "tpope/vim-fugitive",
    cmd = "Git",
    keys = {
      { "<leader>gs", "<cmd>Git<CR>" },
    },
    config = function()
      local fugitive_group = vim.api.nvim_create_augroup("ThePrimeagen_Fugitive", {})

      vim.api.nvim_create_autocmd("BufWinEnter", {
        group = fugitive_group,
        pattern = "*",
        callback = function()
          if vim.bo.ft ~= "fugitive" then
            return
          end

          local bufnr = vim.api.nvim_get_current_buf()
          local opts = { buffer = bufnr, remap = false }

          vim.keymap.set("n", "<leader>p", function()
            vim.cmd.Git("push")
          end, opts)

          vim.keymap.set("n", "<leader>P", function()
            vim.cmd.Git({ "pull", "--rebase" })
          end, opts)

          vim.keymap.set("n", "<leader>t", ":Git push -u origin ", opts)
        end,
      })
    end,
  },
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      {
        "<leader>nn",
        function()
          require("refactoring").refactor("Inline Variable")
        end,
        mode = "n",
      },
    },
    config = function()
      require("refactoring").setup({})
    end,
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-nvim-lua",
      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      require("skullmag.lsp").setup()
    end,
  },
  {
    "nvim-flutter/flutter-tools.nvim",
    ft = { "dart" },
    cmd = {
      "FlutterRun",
      "FlutterDebug",
      "FlutterAttach",
      "FlutterDetach",
      "FlutterReload",
      "FlutterRestart",
      "FlutterQuit",
      "FlutterDevices",
      "FlutterEmulators",
      "FlutterOutlineOpen",
      "FlutterOutlineToggle",
      "FlutterDevTools",
      "FlutterDevToolsActivate",
      "FlutterOpenDevTools",
      "FlutterInspectWidget",
      "FlutterPubGet",
      "FlutterPubUpgrade",
      "FlutterLspRestart",
      "FlutterReanalyze",
      "FlutterRename",
      "FlutterLogClear",
      "FlutterLogToggle",
      "FlutterClean",
      "FlutterAnalyze",
      "FlutterBuildRunner",
      "FlutterCodegen",
      "FlutterTerminal",
      "FlutterCommandMenu",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
      "nvim-telescope/telescope.nvim",
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("skullmag.flutter").setup()
      require("skullmag.flutter_keys").setup()
    end,
  },
  {
    "mfussenegger/nvim-dap",
    ft = { "dart" },
    dependencies = {
      "nvim-neotest/nvim-nio",
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
      },
      "theHamsta/nvim-dap-virtual-text",
    },
    config = function()
      require("skullmag.dap").setup()
    end,
  },
  {
    "nvim-neotest/neotest",
    ft = { "dart" },
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "mfussenegger/nvim-dap",
      "sidlatau/neotest-dart",
    },
    config = function()
      require("skullmag.testing").setup()
    end,
  },
}
