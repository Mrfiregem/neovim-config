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
        # We configure a custom lsp and formatter for HTML below.
        lsp.enable = false;
        format.enable = false;
      };
    };

    formatter.conform-nvim = {
      enable = true;
      presets.prettier.enable = true;
      setupOpts.formatters_by_ft = {
        html = [ "prettier" ];
        htmldjango = [ "prettier" ];
      };
    };

    # Highlight Nunjucks files by faking their filetype.
    filetype.extension.njk = "htmldjango";

    lsp = {
      # Enable Tailwind language server.
      presets.tailwindcss-language-server.enable = true;

      servers = {
        # Configure vscode's server for HTML files.
        html = {
          enable = true;
          cmd = [
            (lib.getExe' pkgs.vscode-langservers-extracted "vscode-html-language-server")
            "--stdio"
          ];
          filetypes = [
            "html"
            "xhtml"
            "htmldjango"
          ];
          init_options = {
            provideFormatter = true;
            embeddedLanguages = {
              css = true;
              javascript = true;
            };
          };
        };

        # Configure emmet-language-server instead of abandoned emmet-ls.
        emmet-language-server = {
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
  };
}
