{ config, inputs, ... }: {
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    # Native Discord client (Phoenix) with Sunbird.
    # Electron-only things (Vesktop settings, Quick CSS, themeLinks, the
    # Vencord plugin set) don't apply to Phoenix, so they are dropped.
    vesktop.enable = false;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
      # Native .theme.css; Electron themes and Quick CSS do not work in Phoenix.
      sunbird.themes.everforest = ./everforest.theme.css;
    };

    config.plugins.sunbird = {
      desktop-themes = {
        enable = true;
        theme = "file:everforest.theme.css";
      };
      fakenitro.enable = true;
      call-timer.enable = true;
      no-f1.enable = true;
      spotify-tweaks.enable = true;
    };
  };
#   xdg.desktopEntries.discord-minimized = {
#     name = "Vesktop minimized";
#     exec = "${config.programs.nixcord.vesktop.package}/bin/vesktop --start-minimized";
#     icon = "vesktop";
#     terminal = false;
#     type = "Application";
#     settings = {
#       Hidden = "true";
#     };
#   };
#
#   xdg.autostart.entries = [
#     "${config.xdg.dataHome}/applications/discord-minimized.desktop"
#   ];
}
