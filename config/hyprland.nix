{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  symlink = config.lib.file.mkOutOfStoreSymlink;
  home_dir = "${config.home.homeDirectory}";
  dotfiles = "${home_dir}/.dotfiles";
in

{
  imports = [
    ./theme.nix
  ];

  home = {
    packages = with pkgs; [
      aubio
      brightnessctl
      dux-gop
      inotify-tools
      jq
      libnotify
      nwg-look
      (pass-wayland.withExtensions (ext: with ext; [ pass-otp ]))
      polkit_gnome
      pyprland
      wev
      wl-clipboard
    ];
    file = {
      ".config/dfiles".source = symlink "${dotfiles}/dms/.config/dfiles";
      ".config/gtk-3.0/bookmarks".source = ./file/hyprland/gtk-3.0_bookmarks_config;
      ".config/hypr".source = symlink "${dotfiles}/hypr/.config/hypr";

      ".cache/dms".source = symlink "${dotfiles}/dms/.cache/dms";
      ".config/dms".source = symlink "${dotfiles}/dms/.config/dms";
      ".local/state/dms".source = symlink "${dotfiles}/dms/.local/state/dms";

      ".config/kitty".source = symlink "${dotfiles}/kitty/.config/kitty";
      ".cache/kitty".source = symlink "${dotfiles}/kitty/.cache/kitty";
    };
    sessionVariables = {
    };
  };

}
