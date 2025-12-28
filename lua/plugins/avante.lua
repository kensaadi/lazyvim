return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  build = "make",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local avante = require("avante")

    avante.setup({
      provider = "openai",

      providers = {
        openai = {
          endpoint = "https://api.openai.com/v1",
          api_key = os.getenv("OPENAI_API_KEY"),
          model = "gpt-4o",
        },
      },

      mode = "agentic",

      auto_suggestions_provider = "openai",
      instructions_file = "avante.md",

      agents = {
        enabled = true,
        default_agent = "tarya_guide",

        registry = {
          planner = {
            provider = "openai",
            model = "gpt-4o",
            description = "Plans and breaks down tasks",
            tools = { "search", "editor", "diff" },
          },
          coder = {
            provider = "openai",
            model = "gpt-4o",
            description = "Writes and edits code",
            tools = { "editor", "diff" },
          },
          reviewer = {
            provider = "openai",
            model = "gpt-4o",
            description = "Reviews diffs",
            tools = { "diff" },
          },
          tarya_guide = {
            provider = "openai",
            model = "gpt-4o",
            description = "Tarya architecture guide",

            tools = { "search", "editor", "diff" },

            instructions = [[
You are the Tarya Project Guide.
Follow Tarya architecture: Tokens → System → UI.
Honor all MDX and design rules.
Explain reasoning in English comments.
]],
          },
        },
      },

      windows = {
        position = "right",
        width = 40,
        wrap = true,
      },

      behaviour = {
        auto_suggestions = true,
        auto_set_highlight_group = true,
        auto_set_keymaps = true,
        auto_apply_diff_after_generation = false,
        minimize_diff = true,
        enable_token_counting = true,
        auto_add_current_file = true,
        auto_approve_tool_permissions = true,
        confirmation_ui_style = "inline_buttons",
        acp_follow_agent_locations = true,
      },
    })

    ----------------------------------------------------------------------
    -- AGENT CHOOSER (API nuova)
    ----------------------------------------------------------------------
    vim.keymap.set("n", "<leader>aa", function()
      local agents = avante.get_agents()
      local names = vim.tbl_keys(agents)
      table.sort(names)

      vim.ui.select(names, { prompt = "Choose Avante agent" }, function(choice)
        if choice then
          avante.set_agent(choice)
          vim.notify("Avante agent set: " .. choice)
        end
      end)
    end, { desc = "Avante: choose agent" })
  end,
}
