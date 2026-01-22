{
  pkgs,
  username,
  ...
}:
{

  imports = [
    ./eza/flake.nix
    ./fish/flake.nix
    ./ghostty/flake.nix
    ./git/flake.nix
    ./mise/flake.nix
    ./neovim/flake.nix
    ./tig/flake.nix
    ./zed/flake.nix
    ./zellij/flake.nix
  ];

  programs.home-manager.enable = true;

  home.username = "${username}";
  home.homeDirectory = if pkgs.stdenv.isDarwin then "/Users/${username}" else "/home/${username}";
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    # fish
    # https://github.com/fish-shell/fish-shell
    fish

    # mise
    # https://github.com/jdx/mise
    mise

    # jj
    # https://github.com/jj-vcs/jj
    jujutsu

    # ripgrep (rg)
    # https://github.com/BurntSushi/ripgrep
    ripgrep

    # fd
    # https://github.com/sharkdp/fd
    fd

    # eza
    # https://github.com/eza-community/eza
    eza

    # starship
    # https://github.com/starship/starship
    starship

    # Zellij
    # https://github.com/zellij-org/zellij
    zellij

    # zoxide
    # https://github.com/ajeetdsouza/zoxide
    zoxide

    # delta
    # https://github.com/dandavison/delta
    delta

    # bat
    # https://github.com/sharkdp/bat
    bat

    # fzf
    # https://github.com/junegunn/fzf
    fzf

    # tig
    # https://github.com/jonas/tig
    tig

    # nixfmt
    # https://github.com/NixOS/nixfmt
    nixfmt-rfc-style

    # just
    # https://github.com/casey/just
    just

    # lefthook
    # https://github.com/evilmartians/lefthook
    lefthook

    # lua-language-server
    # https://github.com/LuaLS/lua-language-server
    lua-language-server

    # Bun
    # https://github.com/oven-sh/bun
    bun

    # Deno
    # https://github.com/denoland/deno
    deno

    # tsgo
    typescript-go

    # Python
    python315

    # Go
    go

    # Stylua
    stylua

    # vscode-langservers-extracted
    # https://github.com/hrsh7th/vscode-langservers-extracted
    vscode-langservers-extracted

    # just-lsp
    # https://github.com/terror/just-lsp
    just-lsp

    # vtsls
    # https://github.com/yioneko/vtsls
    vtsls

    # Rust
    rustup

    # direnv
    # https://github.com/nix-community/nix-direnv
    direnv

    # marksman
    # https://github.com/artempyanykh/marksman
    marksman

    # nixd
    # https://github.com/nix-community/nixd
    nixd

    # witr
    # https://github.com/pranshuparmar/witr
    witr
  ];
}
