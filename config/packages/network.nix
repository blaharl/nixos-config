{ pkgs, ... }:

{
  home = {
    packages = with pkgs; [
      arti
      # chatterino2
      elinks
      element-desktop
      inetutils
      isync
      librewolf
      mu
      mullvad-browser
      neomutt
      # openssl
      qutebrowser
      signal-desktop
      termshark
      tor-browser
      transmission_4
      urlscan
      v2ray
      w3m
      wget
      wireshark
    ];

    sessionVariables = {
      BROWSER = "qutebrowser";
    };
  };
}
