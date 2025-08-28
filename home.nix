{pkgs, nix-index-database, ...}: {
  home.username = "valerie";
  home.homeDirectory = "/Users/valerie";    
  home.stateVersion = "25.11";
  programs = {
    home-manager.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;
      withNodeJs = false;
      withPython3 = false;
      withRuby = false;
      plugins = with pkgs.vimPlugins; [ 
        nvim-treesitter.withAllGrammars
	mini-files
      ];
    };
    nix-index-database.comma.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
  home.packages = with pkgs; [
    nixfmt-rfc-style
    hyfetch
    gh
  ];
}
