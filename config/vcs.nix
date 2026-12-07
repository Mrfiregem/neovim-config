{ pkgs, ... }:
let
  jj-nvim = pkgs.vimUtils.buildVimPlugin {
    name = "jj.nvim";
    pname = "jj.nvim";
    src = pkgs.fetchFromGitHub {
      owner = "NicolasGB";
      repo = "jj.nvim";
      rev = "v0.8.1";
      hash = "sha256-RDubGBSchaq8wWY063wlGu8wLPZDiZGPKCvplJJAzak=";
    };
  };
in
{
  vim = {
    lazy.plugins."jj.nvim" = {
      package = jj-nvim;
      setupModule = "jj";
      setupOpts = { };
      cmd = [ "J" ];
    };
  };
}
