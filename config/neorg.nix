{
  vim = {
    notes.neorg = {
      enable = true;
      setupOpts = {
        load = {
          # Load default modules.
          "core.defaults" = { };

          # Replace markup with symbols.
          "core.concealer" = { };

          # Setup workspaces.
          "core.dirman" = {
            config.workspaces = {
              notes = "~/Documents/notes";
              creative = "~/Documents/stories";
            };
          };
        };
      };
    };

    # Disable lazy-loading Neorg, otherwise it would
    # only work if we're already in a .norg file.
    lazy.plugins.neorg = {
      lazy = false;
      ft = [ ];
      cmd = [ ];
    };
  };
}
