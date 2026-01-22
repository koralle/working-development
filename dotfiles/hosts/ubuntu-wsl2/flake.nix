{
  inputs,
  pkgs,
  config,
  username,
  ...
}:
{
  imports = [
    ../../modules/flake.nix
  ];

  home.username = "${username}";
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # neovim
  # https://github.com/neovim/neovim
  programs.neovim = {
    enable = true;
    package = inputs.neovim-nightly-overlay.packages.${pkgs.system}.default;

    viAlias = true;
    vimAlias = true;

    defaultEditor = true;
  };

  # git
  # https://git-scm.com/
  programs.git = {
    enable = true;
  };
}
