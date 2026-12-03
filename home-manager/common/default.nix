{
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}:
{
  imports = [
    ./console
  ]
  ++ lib.optionals osConfig.profiles.graphical.enable [
    ./theme
    ./hyprland
    ./hyprpaper
    ./darkman
    ./dunst
    ./kitty
    ./waybar
    ./zed
    ./chromium
    ./nwg-drawer
    ./command-palette
    ./bluetooth-manager-sidebar
    ./gtklock
    # ./common/swaync
  ];
  home.packages = lib.optionals osConfig.profiles.graphical.enable [
    pkgs.nautilus
    pkgs.nautilus-open-any-terminal
    pkgs.sushi
    pkgs.gnome-disk-utility
    pkgs.seahorse
    pkgs.gnome-calendar
    pkgs.wl-clipboard
    pkgs.swappy
    pkgs.spotify
  ];

  # xdg desktop portal
  xdg.portal = {
    enable = osConfig.profiles.graphical.enable;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    xdgOpenUsePortal = true;
  };


}
