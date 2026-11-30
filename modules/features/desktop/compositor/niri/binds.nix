{ self, ... }:
{
  flake.homeModules.niriBinds =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      binds = lib.filter (b: b.action != null) (self.lib.niri.keybinds { inherit pkgs lib; });

      bind = mods: key: action: title: {
        name = lib.concatStringsSep "+" (mods ++ [ key ]);
        value = {
          inherit action;
          hotkey-overlay.title = title;
        };
      };

      # `kagu` is one bind or a list of them.
      kaguBinds = lib.concatMap (
        b: map (k: bind k.mods k.key (k.action or b.action) b.title) (lib.toList b.kagu)
      ) (lib.filter (b: b ? kagu) binds);

      # Kagu Hyp keys with no plain Mod bind, since Mod+digits are the slots:
      # workspaces 1-9 and 0 (= 10), column width - and =, tabbed column.
      hyp = [
        "Mod"
        "Ctrl"
        "Alt"
        "Shift"
      ];
      workspace =
        n:
        let
          ws = if n == 0 then 10 else n;
        in
        bind hyp (toString n) { focus-workspace = ws; } "Workspace ${toString ws}";
      kaguOnly = map workspace (lib.range 0 9) ++ [
        (bind hyp "Minus" { set-column-width = "-10%"; } "Narrower Column")
        (bind hyp "Equal" { set-column-width = "+10%"; } "Wider Column")
        (bind hyp "W" { toggle-column-tabbed-display = [ ]; } "Tabbed Column")
      ];
    in
    {
      programs.niri.settings.binds = lib.listToAttrs (
        map (b: bind b.mods b.key b.action b.title) binds
        ++ lib.optionals config.preferences.user.keyboard.kagu.enable (kaguBinds ++ kaguOnly)
      );
    };
}
