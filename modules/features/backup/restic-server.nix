{ self, ... }:
{
  # restic REST server on wg0. Append-only: clients can add snapshots but not
  # delete them, so a compromised client can't wipe its backups. Old
  # snapshots are pruned here, weekly, per client.
  #
  # Secrets in this host's sops file:
  # - resticHtpasswd: one `htpasswd -nB <client>` line per client.
  # - restic-<client>: that client's repository key, for pruning.
  flake.nixosModules.resticServer =
    { config, lib, ... }:
    let
      cfg = config.preferences.backup;
      inherit (config.services.restic.server) dataDir;
      wg0Ip = self.lib.wireguard.wg0.hosts.${config.networking.hostName}.ip;
      port = 8000;
    in
    {
      sops.secrets = {
        resticHtpasswd.owner = "restic";
      }
      // lib.genAttrs (map (c: "restic-${c}") cfg.clients) (_: {
        owner = "restic";
      });

      services.restic.server = {
        enable = true;
        listenAddress = "${wg0Ip}:${toString port}";
        appendOnly = true;
        # Each client only reaches the repository named after its login.
        privateRepos = true;
        htpasswd-file = config.sops.secrets.resticHtpasswd.path;
      };

      # Bind before wg0 has its address.
      systemd.sockets.restic-rest-server.socketConfig.FreeBind = true;

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ port ];

      services.restic.backups = lib.genAttrs (map (c: "prune-${c}") cfg.clients) (
        name:
        let
          client = lib.removePrefix "prune-" name;
        in
        {
          repository = "${dataDir}/${client}";
          # Same owner as the files rest-server writes.
          user = "restic";
          passwordFile = config.sops.secrets."restic-${client}".path;
          pruneOpts = [
            "--keep-daily 7"
            "--keep-weekly 4"
            "--keep-monthly 6"
          ];
          timerConfig = {
            OnCalendar = "Sun 06:00";
            Persistent = true;
          };
        }
      );
    };
}
