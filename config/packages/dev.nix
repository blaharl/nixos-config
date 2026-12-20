{ pkgs, ... }:

{
  home = {
    packages = with pkgs; [
      cargo
      cargo-binstall
      clippy
      cmake
      devenv
      gcc
      gdb
      gdbgui # browser based gdb frontend
      gef
      git
      git-filter-repo
      github-cli
      gitleaks
      gnumake
      go
      hugo
      insomnia
      jjui
      jujutsu
      lazygit
      libclang
      luarocks
      # ninja
      nodejs
      pgcli
      python312
      # R
      # rstudio
      rustc
      rustfmt
      sqlite
      # stdenv
      trufflehog
      typst
      uv
    ];
    file = {
    };

    sessionVariables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
  };

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
    extraPackages = epkgs: [
      epkgs.mu4e
      epkgs.pdf-tools
    ];
  };

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        name = "user";
        email = "user@localhost";
      };
      diff = {
        tool = "nvimdiff";
      };
    };
  };
}
