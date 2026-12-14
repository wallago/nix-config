{
  flake.homeModules.niriSpawnAtStartup =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    let
      # niri's `open-on-workspace` window rule only applies at map time, so it
      # misses whenever an app sets its title after mapping. Place the window
      # explicitly instead, keyed on the pid we spawned rather than on focus:
      # `move-window-to-workspace` without --window-id acts on the *focused*
      # window, which races when several session entries start at once.
      placeOnWorkspace =
        e:
        pkgs.writeShellScript "session-${baseNameOf (builtins.head e.command)}-${e.workspace}" ''
          ${lib.escapeShellArgs e.command} &
          pid=$!
          for _ in $(seq 1 40); do
            id=$(niri msg --json windows \
              | ${lib.getExe pkgs.jq} -r --argjson p "$pid" 'map(select(.pid == $p))[0].id // empty')
            if [ -n "$id" ]; then
              niri msg action move-window-to-workspace \
                --window-id "$id" --focus false ${lib.escapeShellArg e.workspace}
              break
            fi
            sleep 0.25
          done
          ${lib.optionalString e.maximized ''
            # Zen (Firefox) re-applies its saved sizemode right after mapping and
            # un-maximizes itself, undoing `open-maximized-to-edges`. Watch for a
            # while and maximize once more if the tile is smaller than its output;
            # the action toggles, so only fire when it really isn't full size.
            [ -n "$id" ] && for _ in $(seq 1 40); do
              full=$(${lib.getExe pkgs.jq} -n --argjson i "$id" \
                --argjson w "$(niri msg --json windows)" \
                --argjson s "$(niri msg --json workspaces)" \
                --argjson o "$(niri msg --json outputs)" '
                  ($w[] | select(.id == $i)) as $win
                  | ($s[] | select(.id == $win.workspace_id) | .output) as $out
                  | $o[$out].logical as $l
                  | $win.layout.tile_size == [$l.width, $l.height]')
              if [ "$full" = false ]; then
                niri msg action maximize-window-to-edges --id "$id"
                break
              fi
              sleep 0.25
            done
          ''}
          wait
        '';
    in
    {
      programs.niri.settings.spawn-at-startup =
        map (
          e:
          if e.workspace == null then { inherit (e) command; } else { command = [ "${placeOnWorkspace e}" ]; }
        ) (lib.filter (e: e.key == null) config.preferences.session)
        ++ lib.optional (config.preferences.user.keyboard.startLayout != 0) {
          command = [
            "niri"
            "msg"
            "action"
            "switch-layout"
            (toString config.preferences.user.keyboard.startLayout)
          ];
        };
    };
}
