{
  # Turn the laptop keyboard off while an external one is in use.
  # `internal-keyboard off` grabs the device, so niri sees no keys from it.
  # It comes back with `internal-keyboard on`, Mod+Shift+K (Hyp+K on the
  # Kagu), on reboot, or when any keyboard is unplugged.
  flake.nixosModules.internalKeyboard =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      device = "/dev/input/by-path/platform-i8042-serio-0-event-kbd";
      unit = "internal-keyboard-off.service";
      toggle = pkgs.writeShellApplication {
        name = "internal-keyboard";
        runtimeInputs = [
          pkgs.systemd
          pkgs.libnotify
        ];
        text = ''
          case "''${1:-toggle}" in
            on) systemctl stop ${unit} ;;
            off) systemctl start ${unit} ;;
            toggle)
              if systemctl is-active -q ${unit}; then
                systemctl stop ${unit}
              else
                systemctl start ${unit}
              fi
              ;;
            status) ;;
            *)
              echo "usage: internal-keyboard [on|off|toggle|status]" >&2
              exit 2
              ;;
          esac
          if systemctl is-active -q ${unit}; then state=off; else state=on; fi
          echo "internal keyboard: $state"
          notify-send -t 2000 "Internal keyboard" "$state" || true
        '';
      };
    in
    {
      environment.systemPackages = [ toggle ];

      systemd.services.internal-keyboard-off = {
        description = "Grab the laptop keyboard so it sends no keys";
        serviceConfig = {
          ExecStart = "${lib.getExe pkgs.evtest} --grab ${device}";
          StandardOutput = "null";
        };
      };

      # Losing the external keyboard must never leave the laptop without one.
      services.udev.extraRules = ''
        ACTION=="remove", SUBSYSTEM=="input", ENV{ID_INPUT_KEYBOARD}=="1", RUN+="${pkgs.systemd}/bin/systemctl --no-block stop ${unit}"
      '';

      # Let the user toggle it without a password.
      security.polkit = {
        enable = true;
        extraConfig = ''
          polkit.addRule(function (action, subject) {
            if (action.id == "org.freedesktop.systemd1.manage-units" &&
                action.lookup("unit") == "${unit}" &&
                subject.user == "${config.preferences.user.name}") {
              return polkit.Result.YES;
            }
          });
        '';
      };
    };

  flake.homeModules.internalKeyboard =
    { lib, config, ... }:
    let
      bind = {
        action.spawn = [
          "internal-keyboard"
          "toggle"
        ];
        hotkey-overlay.title = "Toggle Internal Keyboard";
      };
    in
    {
      programs.niri.settings.binds = {
        "Mod+Shift+K" = bind;
      }
      // lib.optionalAttrs config.preferences.user.keyboard.kagu.enable {
        "Mod+Ctrl+Alt+Shift+K" = bind;
      };
    };
}
