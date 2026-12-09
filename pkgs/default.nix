# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
pkgs: {
  bluetooth-manager-sidebar = pkgs.callPackage ./bluetooth-manager-sidebar { };
  hyprlandPlugins = pkgs.callPackage ./hyprland-plugins { };
  samiam = pkgs.callPackage ./samiam { };
  libron = pkgs.callPackage ./libron { };
  jellyfin-ffmpeg-shim = pkgs.callPackage ./jellyfin-ffmpeg-shim { };
}
