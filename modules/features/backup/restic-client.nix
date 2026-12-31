{
  # Nightly restic snapshot of `preferences.backup.paths` to the REST server on
  # `preferences.backup.target`, over wg0. The repository is encrypted here.
  #
  # Secrets in this host's sops file:
  # - resticPassword: the repository key. Keep a copy off this host too.
  # - resticRepository: rest:http://<host>:<htpasswd password>@<target wg0 ip>:8000/<host>/
  flake.nixosModules.resticClient =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.preferences.backup;
      systemctl = lib.getExe' pkgs.systemd "systemctl";
      units = lib.escapeShellArgs cfg.stopUnits;
    in
    {
      config = lib.mkIf (cfg.paths != [ ]) {
        sops.secrets = {
          resticPassword = { };
          resticRepository = { };
        };

        services.restic.backups.${config.networking.hostName} = {
          initialize = true;
          repositoryFile = config.sops.secrets.resticRepository.path;
          passwordFile = config.sops.secrets.resticPassword.path;
          inherit (cfg) paths exclude;
          extraBackupArgs = [ "--exclude-caches" ];
          timerConfig = {
            OnCalendar = "04:00";
            RandomizedDelaySec = "30m";
            # Laptops: catch up on the next boot after a missed night.
            Persistent = true;
          };
          backupPrepareCommand = lib.mkIf (cfg.stopUnits != [ ]) "${systemctl} stop ${units}";
          # Runs even when the backup fails.
          backupCleanupCommand = lib.mkIf (cfg.stopUnits != [ ]) "${systemctl} start ${units}";
        };
      };
    };
}
