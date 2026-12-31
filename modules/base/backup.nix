{
  flake.nixosModules.backupOptions =
    { lib, ... }:
    {
      options.preferences.backup = {
        target = lib.mkOption {
          type = lib.types.enum [
            "coral"
            "krill"
          ];
          description = "Host whose restic REST server receives this host's snapshots.";
        };
        paths = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "State to back up. Nothing is backed up while this is empty.";
        };
        exclude = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "restic exclude patterns.";
        };
        stopUnits = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Units stopped during the snapshot so their databases are consistent.";
        };
        clients = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Hosts whose repositories this host serves and prunes (servers only).";
        };
      };
    };
}
