local titles = {
  dapui_scopes = "Scopes",
  dapui_stacks = "Stacks",
  dapui_watches = "Watches",
  dapui_breakpoints = "Breakpoints",
  dapui_console = "Console",
}

---@type LazySpec
return {
  {
    "rcarriga/nvim-dap-ui",
    opts = {
      layouts = {
        {
          position = "left", -- left | right | top | bottom
          size = 40, -- columns for left/right
          elements = {
            { id = "scopes", size = 0.50 }, -- share of this panel
            { id = "stacks", size = 0.25 },
            { id = "breakpoints", size = 0.25 },
          },
        },
        {
          position = "bottom",
          size = 0.25, -- below 1 = fraction of the editor
          elements = {
            { id = "repl", size = 0.5 },
            { id = "console", size = 0.5 },
          },
        },
      },
    },
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      autocmds = {
        dapui_titles = {
          {
            event = { "BufWinEnter", "FileType" },
            desc = "Show titles on dap-ui windows",
            callback = function(args)
              vim.schedule(function()
                if not vim.api.nvim_buf_is_valid(args.buf) then return end
                local title = titles[vim.bo[args.buf].filetype]
                if not title then return end
                for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
                  vim.api.nvim_set_option_value("winbar", "%#Title# " .. title .. " %*", { scope = "local", win = win })
                end
              end)
            end,
          },
        },
      },
    },
  },
}
