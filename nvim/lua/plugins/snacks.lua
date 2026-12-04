return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        hidden = true,
        sources = {
          files = {
            hidden = true, -- Show hidden/dotfiles
          },
        },
      },
    },
    keys = {
      {
        "<leader>e",
        function()
          local explorer = Snacks.picker.get({ source = "explorer" })[1]

          if not explorer then
            Snacks.explorer({ cwd = LazyVim.root() })
          elseif explorer:is_focused() then
            explorer:close()
          else
            explorer:focus("list")
          end
        end,
        desc = "Explorer (focus/toggle)",
      },
    },
  },
}
