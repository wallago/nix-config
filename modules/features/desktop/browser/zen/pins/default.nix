{ self, ... }: {
  flake.homeModules.zenPins =
    { lib, ... }:
    let
      # Stamp a shared container onto flat pins; number from `start`. Ids and
      # workspace come from the attribute path / owning space (zen module).
      mkPins =
        {
          container,
          start ? 101,
        }:
        pins:
        lib.listToAttrs (
          lib.imap0 (
            i: p:
            lib.nameValuePair p.name {
              inherit (p) url;
              inherit container;
              position = start + i;
            }
          ) pins
        );

      # A collapsible folder with its children nested inside (numbered from
      # position + 1); they inherit its workspace and folderParentId.
      mkGroup =
        {
          name,
          container,
          position,
        }:
        children: {
          ${name} = {
            inherit container position;
            isFolderCollapsed = false;
            editedTitle = true;
            pins = mkPins {
              inherit container;
              start = position + 1;
            } children;
          };
        };
    in
    {
      _module.args = {
        inherit mkPins mkGroup;
      };

      imports = [
        self.homeModules.zenPinsDev
        self.homeModules.zenPinsShopping
        self.homeModules.zenPinsEntertainment
        self.homeModules.zenPinsSocial
        self.homeModules.zenPinsWork

      ];
    };
}
