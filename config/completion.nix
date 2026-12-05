{ lib, ... }:
{
  # Tab completion using Blink.
  vim.autocomplete.blink-cmp = {
    enable = true;
    friendly-snippets.enable = true;
    setupOpts = {
      # Show completion source in menu.
      completion.menu.draw.columns = lib.mkLuaInline /* lua */ ''
        {
          { "kind_icon" },
          { "label", "label_description", gap = 1 },
          { "source_name" },
        }
      '';

      # Accept selected cmdline completion item first
      # to prevent accidentally running unfinished commands.
      cmdline = {
        enabled = true;
        keymap = {
          preset = "cmdline";
        };
        completion = {
          list.selection.preselect = false;
          menu.auto_show = lib.generators.mkLuaInline /* lua */ ''
            function(ctx)
              return vim.fn.getcmdtype() == ":"
            end
          '';
        };
      };
    };
  };
}
