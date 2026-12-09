{ config, inputs, ... }: {
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    discord.enable = false;
    vesktop.enable = true;
    vesktop.settings = {
      hardwareAcceleration = true;
      hardwareVideoAcceleration = true;   # the "Video Hardware Acceleration" toggle
      hardwareVideoEncoding = true;       # newer; also gates encoder features

      discordBranch = "stable";
      nativeTitleBar = false;
      staticTitle = false;
      enableMenu = false;
      enableShadow = true;
      enableRoundedCorners = true;
      enableSplashScreen = true;
      splashTheming = true;
      splashPixelated = false;
      splashColor = "rgb(211, 198, 170)";
      splashBackground = "rgb(39, 46, 51)";
      tray = true;
      minimizeToTray = true;
      clickTrayToShowHide = false;
      disableMinSize = false;
      disableSmoothScroll = false;
      enableTaskbarFlashing = false;
      arRPC = true;
      openLinksWithElectron = false;
      autoStartMinimized = false;
      webRTCIPHandlingPolicy = "default_public_and_private_interfaces";
      appBadge = true;
      transparencyOption = "none";
    };

    quickCss = builtins.readFile ./theme.css;
    config = {
      useQuickCss = true;
      themeLinks = [
        "https://raw.githubusercontent.com/refact0r/midnight-discord/refs/heads/master/themes/flavors/midnight-vencord.theme.css"
      ];
      frameless = true;
      plugins = {
        fakeNitro.enable = true;
        fixSpotifyEmbeds.enable = true;
        callTimer.enable = true;
        fixYoutubeEmbeds.enable = true;
        noF1.enable = true;
        spotifyCrack.enable = true;
        typingTweaks.enable = true;
        unindent.enable = true;
      };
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
