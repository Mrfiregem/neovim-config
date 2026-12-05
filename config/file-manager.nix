{
  vim = {
    filetree.neo-tree.enable = true;

    keymaps =
      let
        map = key: action: desc: {
          inherit key action;
          mode = "n";
          silent = true;
          desc = "${desc} (Neotree)";
        };
      in
      [
        (map "<Leader>ee" "<Cmd>Neotree current<CR>" "Open Neotree in current buffer")
        (map "<Leader>et" "<Cmd>Neotree toggle reveal<CR>" "Open Neotree to the side")
      ];
  };
}
