{ lib, pkgs, ... }:
{
  vim = {
    languages = {
      bash.enable = true;
      fish.enable = true;
      nu.enable = true;
    };

    lsp.servers.nu-lint = {
      cmd = [
        (lib.getExe pkgs.nu-lint)
        "lsp"
      ];
      filetypes = [ "nu" ];
      root_markers = [ ".git" ];
    };
  };
}
