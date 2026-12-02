{ lib, ... }:
{
  vim = {
    notes.neorg = {
      enable = true;
      setupOpts.load = {
        "core.defaults" = { };
        "core.concealer" = { };
        "core.dirman".config = {
          workspaces = {
            notes = "~/Documents/notes";
            creative = "~/Documents/stories";
          };
        };
      };
    };

    # Disable lazy-loading Neorg, otherwise it would
    # only work if we're already in a .norg file.
    lazy.plugins.neorg = {
      lazy = false;
      ft = lib.mkForce [ ];
      cmd = lib.mkForce [ ];
    };
  };
}
