{ lib, ... }:
{
  vim = {
    notes.neorg.enable = true;

    # Disable lazy-loading Neorg, otherwise it would
    # only work if we're already in a .norg file.
    lazy.plugins.neorg = {
      lazy = false;
      ft = lib.mkForce [ ];
      cmd = lib.mkForce [ ];
      setupModule = lib.mkForce null;
      after = /* lua */ ''
        require("neorg").setup({
          load = {
            -- Load default modules
            ["core.defaults"] = {},
            -- Hide markup with symbols
            ["core.concealer"] = {},
            -- Define dedicated workspaces
            ["core.dirman"] = {
              config = {
                workspaces = {
                  notes = "~/Documents/notes",
                  creative = "~/Documents/stories",
                },
              },
            },
          },
        })
      '';
    };
  };
}
