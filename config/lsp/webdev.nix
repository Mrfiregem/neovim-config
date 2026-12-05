{ lib, pkgs, ... }: {
  vim = {
    languages = {
      astro.enable = true;
      css.enable = true;
      svelte.enable = true;
      typescript.enable = true;

      html = {
        enable = true;
        extraDiagnostics.enable = true;
        # NVF doesn't respect the HTML formatter if an
        # LSP is enabled, so we configure prettier below.
        format.enable = false;
      };
    };

    formatter.conform-nvim = {
      enable = true;
      presets.prettier.enable = true;
      setupOpts.formatters_by_ft.html = [ "prettier" ];
      setupOpts.formatters_by_ft.htmldjango = [ "prettier" ];
    };

    # Highlight Nunjucks files by faking their filetype.
    filetype.extension.njk = "htmldjango";

    lsp = {
      # Enable Tailwind language server.
      presets.tailwindcss-language-server.enable = true;

      # Configure emmet-language-server instead of abandoned emmet-ls.
      servers.emmet-language-server = {
        enable = true;
        cmd = [
          (lib.getExe pkgs.emmet-language-server)
          "--stdio"
        ];
        filetypes = [
          "astro"
          "css"
          "eruby"
          "html"
          "htmlangular"
          "htmldjango"
          "javascriptreact"
          "less"
          "sass"
          "scss"
          "svelte"
          "typescriptreact"
          "vue"
        ];
        root_markers = [ ".git" ];
      };
    };
  };
}
