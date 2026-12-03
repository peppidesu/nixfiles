{ pkgs, lib, ... }:
let
  # Entries: "Label|shell command". Shown in anyrun (stdin plugin), so it
  # inherits the existing anyrun theme.
  palette = pkgs.writeShellApplication {
    name = "command-palette";
    runtimeInputs = [
      pkgs.anyrun
      pkgs.coreutils
      pkgs.gnugrep
      pkgs.libnotify
      pkgs.brightnessctl
    ];
    text = ''
      # hyprland action via lua eval
      hl() { echo "hyprctl eval 'hl.dispatch($1)'"; }

      entries=(
        "Power: Shut down|systemctl poweroff"
        "Power: Reboot|systemctl reboot"
        "Power: Reboot to firmware|systemctl reboot --firmware-setup"
        "Power: Suspend|systemctl suspend"
        "Power: Hibernate|systemctl hibernate"
        "Session: Lock|gtklock"
        "Session: Log out|hyprctl eval 'hl.dispatch(hl.dsp.exit())'"
        "Window: Close|$(hl 'hl.dsp.window.close()')"
        "Window: Toggle floating|$(hl 'hl.dsp.window.float({ action = \"toggle\" })')"
        "Window: Pseudo-tile|$(hl 'hl.dsp.window.pseudo()')"
        "Window: Toggle split|$(hl 'hl.dsp.layout(\"togglesplit\")')"
        "Window: Fullscreen|$(hl 'hl.dsp.window.fullscreen({ mode = 1 })')"
        "Window: Maximize|$(hl 'hl.dsp.window.fullscreen({ mode = 0 })')"
        "Window: Move to scratchpad|$(hl 'hl.dsp.window.move({ workspace = \"special:scratchpad\" })')"
        "Window: Move to left monitor|$(hl 'hl.dsp.window.move({ monitor = \"left\" })')"
        "Window: Move to right monitor|$(hl 'hl.dsp.window.move({ monitor = \"right\" })')"
        "Workspace: Toggle scratchpad|$(hl 'hl.dsp.workspace.toggle_special(\"scratchpad\")')"
        "Workspace: Move to left monitor|$(hl 'hl.dsp.workspace.move({ monitor = \"left\" })')"
        "Workspace: Move to right monitor|$(hl 'hl.dsp.workspace.move({ monitor = \"right\" })')"
        "Hyprland: Reload config|hyprctl reload"
        "Hyprland: Restart waybar|sh -c 'killall waybar; waybar'"
        "Hyprland: Restart hyprpaper|sh -c 'killall hyprpaper; hyprpaper'"
        "Hyprland: Color picker|hyprpicker -a"
        "Monitor: Disable all but primary|sh -c 'hyprctl monitors -j | grep -o \"\\\"name\\\": *\\\"[^\\\"]*\\\"\" | tail -n +2 | cut -d\\\" -f4 | xargs -I{} hyprctl keyword monitor {},disable'"
        "Monitor: Reset to config (reload)|hyprctl reload"
        "Monitor: Scale 1.0|sh -c 'hyprctl keyword monitor ,preferred,auto,1'"
        "Monitor: Scale 1.33|sh -c 'hyprctl keyword monitor ,preferred,auto,1.33'"
        "Monitor: Scale 1.5|sh -c 'hyprctl keyword monitor ,preferred,auto,1.5'"
        "Monitor: Scale 2.0|sh -c 'hyprctl keyword monitor ,preferred,auto,2'"
        "Monitor: Mirror to external|sh -c 'hyprctl keyword monitor ,preferred,auto,1,mirror,eDP-1'"
        "Monitor: Toggle VRR|hyprctl keyword misc:vrr 0"
        "Display: Brightness 25%|brightnessctl set 25%"
        "Display: Brightness 50%|brightnessctl set 50%"
        "Display: Brightness 100%|brightnessctl set 100%"
        "Theme: Toggle dark/light|darkman toggle"
        "Audio: Toggle mute|pactl set-sink-mute @DEFAULT_SINK@ toggle"
        "Audio: Toggle mic mute|pamixer --default-source -t"
        "Notifications: Toggle pause|dunstctl set-paused toggle"
        "Waybar: Toggle visibility|killall -SIGUSR1 waybar"
      )

      choice=$(printf '%s\n' "''${entries[@]}" | cut -d'|' -f1 \
        | anyrun --plugins ${pkgs.anyrun}/lib/libstdin.so --show-results-immediately true 2>/dev/null) || exit 0
      [ -z "$choice" ] && exit 0

      for e in "''${entries[@]}"; do
        if [ "''${e%%|*}" = "$choice" ]; then
          exec sh -c "''${e#*|}"
        fi
      done
    '';
  };
in
{
  home.packages = [ palette ];
}
