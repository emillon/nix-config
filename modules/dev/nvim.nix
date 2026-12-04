{ lib, pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    withPython3 = lib.mkDefault false;
    withRuby = false;
    vimAlias = true;
    viAlias = true;
    plugins = with pkgs.vimPlugins; [
      molokai
      vim-nix
      vim-fugitive
      vim-rhubarb
      neoformat
      nvim-lspconfig
      nerdcommenter
      syntastic
      telescope-nvim
      plenary-nvim
      catppuccin-nvim
      oil-nvim
      (nvim-treesitter.withPlugins (p:
        [
          p.c
          p.markdown
          p.markdown-inline
          p.nix
          p.lua
          p.javascript
          p.query
          p.html
          p.latex
        ]
      ))
      gitsigns-nvim
    ];
    initLua = builtins.readFile ./nvim.lua;
  };
}
