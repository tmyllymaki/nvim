-- avante.nvim — Cursor-style AI chat and edits from the current buffer.
-- Lazy-loaded on its keymaps / :Avante* commands.
--
-- Uses Claude Code over ACP (Agent Client Protocol): avante talks to the
-- `claude-agent-acp` adapter, which drives the official `claude` CLI with its
-- own login. Do NOT switch to the built-in `claude` provider with
-- `auth_type = 'max'`; that makes avante call the API with subscription OAuth.
-- (`make` and the `claude-agent-acp` npm install run from the PackChanged hook.
-- plenary, snacks and nvim-web-devicons are loaded eagerly at startup.)
--
-- Avante's default `<leader>a*` maps clash with sidekick, and without lazy.nvim
-- avante overwrites existing maps. All of its maps are moved to `<leader>i*`.

local cmds = {
  'AvanteAsk',
  'AvanteChat',
  'AvanteChatNew',
  'AvanteEdit',
  'AvanteFocus',
  'AvanteHistory',
  'AvanteModels',
  'AvanteSwitchProvider',
  'AvanteToggle',
}

require('custom.lazy').load {
  src = 'https://github.com/yetone/avante.nvim',
  deps = {
    'https://github.com/MunifTanjim/nui.nvim',
    'https://github.com/ColinKennedy/mega.logging',
    'https://github.com/ColinKennedy/mega.cmdparse',
  },
  cmd = cmds,
  keys = {
    { '<leader>ia', mode = { 'n', 'v' }, desc = 'avante: ask' },
    { '<leader>in', mode = { 'n', 'v' }, desc = 'avante: new ask' },
    { '<leader>ie', mode = 'v', desc = 'avante: edit selection' },
    { '<leader>it', desc = 'avante: toggle sidebar' },
    { '<leader>ih', desc = 'avante: chat history' },
  },
  setup = function()
    require('avante').setup {
      provider = 'claude-code',
      acp_providers = {
        -- Merged over avante's default `claude-code` entry, which also passes
        -- ANTHROPIC_API_KEY when set. Leave that variable unset so the adapter
        -- uses the `claude` CLI login.
        -- The adapter ignores avante's ACP_PERMISSION_MODE; it takes the mode
        -- from Claude settings (`permissions.defaultMode`). Switch the mode
        -- per session with `<leader>im`.
        ['claude-code'] = {
          -- Avante spawns the agent with only PATH plus this table, so pass
          -- what `claude` needs to find its login and config.
          env = {
            HOME = vim.env.HOME,
            USER = vim.env.USER,
            TMPDIR = vim.env.TMPDIR,
            LANG = vim.env.LANG,
            CLAUDE_CONFIG_DIR = vim.env.CLAUDE_CONFIG_DIR,
            -- Run the installed `claude` CLI instead of the SDK's bundled copy.
            CLAUDE_CODE_EXECUTABLE = vim.fn.exepath 'claude',
          },
        },
      },
      behaviour = {
        auto_suggestions = false,
        auto_add_current_file = true,
        acp_follow_agent_locations = true,
      },
      selector = { provider = 'snacks' },
      input = { provider = 'snacks' },
      mappings = {
        ask = '<leader>ia',
        new_ask = '<leader>in',
        zen_mode = '<leader>iz',
        edit = '<leader>ie',
        refresh = '<leader>ir',
        focus = '<leader>if',
        stop = '<leader>iS',
        toggle = {
          default = '<leader>it',
          debug = '<leader>id',
          selection = '<leader>iC',
          suggestion = '<leader>is',
          repomap = '<leader>iR',
        },
        files = {
          add_current = '<leader>ic',
          add_all_buffers = '<leader>iB',
        },
        select_model = '<leader>i?',
        select_history = '<leader>ih',
        select_acp_model = '<leader>iM',
        select_acp_mode = '<leader>im',
      },
      shortcuts = {
        {
          name = 'refactor',
          description = 'Refactor code with best practices',
          details = 'Automatically refactor code to improve readability, maintainability, and follow best practices while preserving functionality',
          prompt = 'Please refactor this code following best practices, improving readability and maintainability while preserving functionality.',
        },
        {
          name = 'test',
          description = 'Generate unit tests',
          details = 'Create comprehensive unit tests covering edge cases, error scenarios, and various input conditions',
          prompt = 'Please generate comprehensive unit tests for this code, covering edge cases and error scenarios.',
        },
        {
          name = 'review',
          description = 'Review current changes',
          details = 'Review the current changes in the file, providing feedback on code quality, style, and potential improvements',
          prompt = 'Please review the current changes in this file, providing feedback on code quality, style, and potential improvements.',
        },
      },
    }
  end,
}
