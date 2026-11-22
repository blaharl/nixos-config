{ pkgs-unstable, ... }:

{
  home = {
    packages = with pkgs-unstable; [
      concord-tui
      opencode
      pi-coding-agent
      yt-dlp
    ];
  };
}
