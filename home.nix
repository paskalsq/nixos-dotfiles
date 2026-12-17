{ config, pkgs, ... }:

{

    imports = [
      ./modules/gtk.nix
      ./modules/git.nix
      ./modules/zsh.nix
    ];

  home.username = "paskalsq";
  home.homeDirectory = "/home/paskalsq";
  home.stateVersion = "26.05";

  xdg.configFile."qtile" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/qtile";
    recursive = true;
  };
  xdg.configFile."nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/nvim";
    recursive = true;
  };
  
  xdg.configFile."alacritty" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/alacritty";
  };

  xdg.configFile."dunst" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/dunst";
  };

  xdg.configFile."quickshell" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/quickshell";
  };
  
  xdg.configFile."niri" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/paskalsq/nixos-dotfiles/config/niri";
  };

  home.file.".local/share/v2rayN/bin/xray/xray" = {
    source = "${pkgs.xray}/bin/xray";
  };
  home.file."Music".source = config.lib.file.mkOutOfStoreSymlink "/DataHDD/Music";
  home.file."Documents".source = config.lib.file.mkOutOfStoreSymlink "/DataHDD/Documents";
  home.file."Videos".source = config.lib.file.mkOutOfStoreSymlink "/DataHDD/Videos";
  home.file."Pictures".source = config.lib.file.mkOutOfStoreSymlink "/DataHDD/Pictures";
  
  services.wlsunset = {
    enable = true;
    latitude = "51.67";
    longitude = "39.18";
    systemdTarget = "graphical-session.target";
  };

  programs.swaylock = {
  enable = true;
  settings = {
    color = "808080";
    font-size = 24;
    indicator-idle-visible = false;
    indicator-radius = 100;
    line-color = "ffffff";
    show-failed-attempts = true;
  };
};
  programs.obs-studio = {
    enable = true;
    package = (
      pkgs.obs-studio.override {
        cudaSupport = true;
      }
    );

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-gstreamer
      obs-vkcapture
    ];
  };

  home.packages = with pkgs; [
  neovim
  ripgrep
  nil
  nixpkgs-fmt
  nodejs
  gcc
  btop
  vesktop
  ayugram-desktop
  signal-desktop
  v2rayn
  xray
  obsidian
  mpv
  picard
  zerotierone
  prismlauncher
  thunderbird
  qbittorrent
  feh
  libnotify
  flameshot
  rofi
  dracula-theme
  papirus-icon-theme
  bibata-cursors
  libayatana-appindicator
  libappindicator-gtk3
  lmstudio
  jamesdsp
  grim
  slurp
  dunst
  quickshell
  xwayland-satellite
  vulkan-tools
  umu-launcher
  rustdesk
  filezilla
  unzip
  unrar
  parsec-bin
  teamspeak6-client
  dnsutils
  spotify
  wireshark
];

}

