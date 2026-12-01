# The Kagu keymap (wallago/kagu), drawn after its keymap/keymap.svg.
#
# A layer is four rows written like the kagu repo's keymap.txt: ten keys,
# ten, ten, then the six thumbs. Cells are separated by two or more spaces.
#
#   TAP         tap label only
#   TAP@HOLD    small HOLD label under the tap label
#   SUB^TAP     small SUB label above the tap label
#   --          blank key
#   ##          the key held to reach this layer
#
# `$$mdi:<name>$$` draws a Material Design icon, as in keymap-drawer.
{ lib, ... }:
let
  shift = "$$mdi:apple-keyboard-shift$$";
  super = "$$mdi:linux$$";
  esc = "$$mdi:keyboard-esc$$";
  ret = "$$mdi:keyboard-return$$";
  bksp = "$$mdi:backspace-outline$$";
  space = "$$mdi:keyboard-space$$";
  tab = "$$mdi:keyboard-tab$$";
  up = "$$mdi:arrow-up$$";
  down = "$$mdi:arrow-down$$";
  left = "$$mdi:arrow-left$$";
  right = "$$mdi:arrow-right$$";
  bt = "$$mdi:bluetooth$$";

  cell =
    c:
    let
      hold = builtins.match "(.+)@(.+)" c;
      sub = builtins.match "(.+)\\^(.+)" c;
    in
    if c == "--" then
      ""
    else if c == "##" then
      { held = true; }
    else if hold != null then
      {
        t = lib.elemAt hold 0;
        h = lib.elemAt hold 1;
      }
    else if sub != null then
      {
        s = lib.elemAt sub 0;
        t = lib.elemAt sub 1;
      }
    else
      c;

  cells = row: lib.filter (c: lib.isString c && c != "") (builtins.split "  +" row);

  keys =
    rows:
    let
      ks = map cell (lib.concatMap cells rows);
    in
    lib.throwIf (
      lib.length ks != 36
    ) "cheatsheet/kagu: a layer needs 36 keys, got ${toString (lib.length ks)}" ks;

  layers = {
    base = {
      name = "Base";
      subtitle = "Colemak-DH, home row mods, one-shot thumbs";
      accent = "#4a9eff";
      keys = keys [
        "Q           W       F      P           B     J  L           U      Y       '"
        "A@${shift}  R@Ctrl  S@Alt  T@${super}  G     M  N@${super}  E@Alt  I@Ctrl  O@${shift}"
        "Z           X       C      D           V     K  H           ,      .       /"
        "${bksp}  ${ret}@${shift}  Lwr@Lwr     Rse@Rse  ${space}  Hyp"
      ];
    };

    rse = {
      name = "Rse";
      subtitle = "Numbers, navigation and Bluetooth";
      accent = "#a855f7";
      keys = keys [
        "--  7  8  9  0^${bt}    Home  word^$$mdi:arrow-collapse-left$$  ${up}  word^$$mdi:arrow-collapse-right$$  End"
        "--  4  5  6  1^${bt}    back^$$mdi:arrow-u-left-top$$  ${left}  ${down}  ${right}  fwd^$$mdi:arrow-u-right-top$$"
        "--  1  2  3  2^${bt}    prev tab^$$mdi:tab-minus$$  ✦ [  ✦ \\  ✦ ]  next tab^$$mdi:tab-plus$$"
        "--  0  clear^$$mdi:bluetooth-off$$    ##  --  --"
      ];
    };

    lwr = {
      name = "Lwr";
      subtitle = "Symbols, outer thumb enters Game";
      accent = "#f59e0b";
      keys = keys [
        "~       ^  @  $  %     &  /  \\  |  `"
        "${esc}  <  [  (  {     -  _  :   ;  #"
        "*       >  ]  )  }     +  =  ?   !  \""
        "Game  --  ##    $$mdi:keyboard-tab-reverse$$  ${tab}  --"
      ];
    };

    hyp = {
      name = "Hyp";
      subtitle = "Hold the right outer thumb: Ctrl+Alt+Shift+Super (✦), for niri";
      accent = "#f43f5e";
      keys = keys [
        "✦ ,@to mon ←  ✦ 7  ✦ 8@ganymede  ✦ 9@res  ✦ .@to mon →     ✦ C@center  ✦ Q@close  ✦ ${up}@move  ✦ O@overview  ✦ F@max"
        "✦ H@mon ←  ✦ 4@web  ✦ 5@habit  ✦ 6@cal  ✦ L@mon →     ✦ R@width  ✦ ${left}@move  ✦ ${down}@move  ✦ ${right}@move  ✦ V@float"
        "✦ T@term  ✦ 1@todo  ✦ 2@notes  ✦ 3@mail  ✦ D@menu     ✦ -@narrow  ✦ =@wide  ✦ W@tabs  ✦ M@full  ✦ P@shot"
        "✦ [@consume  ✦ 0@slot term  ✦ ]@expel     --  --  ##"
      ];
    };

    game = {
      name = "Game";
      subtitle = "Dofus, left hand: plain keys, Shift for 6-0. Right half (▽) is Base";
      accent = "#84cc16";
      keys = keys [
        "6^1      7^2      8^3      9^4      0^5        ▽  ▽  ▽  ▽  ▽"
        "C 6^C 1  C 7^C 2  C 8^C 3  C 9^C 4  C 0^C 5    ▽  ▽  ▽  ▽  ▽"
        "~        --       --       --       --         ▽  ▽  ▽  ▽  ▽"
        "${shift}  F1@end turn  Menu@hold    ▽  ▽  ▽"
      ];
    };

    menu = {
      name = "Menu";
      subtitle = "Hold Menu in Game: Dofus windows";
      accent = "#eab308";
      keys = keys [
        "${esc}     M@map      G@guild    F@friends  J@jobs         ▽  ▽  ▽  ▽  ▽"
        "I@invent.  C@chars    S@spells   Q@quests   H@havre-sac    ▽  ▽  ▽  ▽  ▽"
        "${super} 8  C+S A  C+S E  ${super} 4  Base@leave    ▽  ▽  ▽  ▽  ▽"
        "▽  ▽  ##    ▽  ▽  ▽"
      ];
    };
  };

  page = order: subtitle: names: _: {
    inherit order subtitle;
    title = "Kagu";
    keyboard = "kagu";
    inherit (layers.${lib.head names}) accent;
    footer = "Big label: tap. Small label above: shifted or Bluetooth. Small label below: hold, or the niri action on Hyp. Filled key: the hold that opened the layer.";
    legend = [
      {
        key = "✦";
        label = "Ctrl+Alt+Shift+Super";
      }
    ];
    layers = map (n: layers.${n}) names;
  };
in
{
  flake.lib.cheatsheets = {
    kagu-typing = page 1 "Typing and niri layers" [
      "base"
      "rse"
      "lwr"
      "hyp"
    ];
    kagu-game = page 3 "Game layers" [
      "game"
      "menu"
    ];
  };
}
