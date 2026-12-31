{
  flake.nixosModules.cleanuparr =
    { config, ... }:
    let
      cfg = config.services.cleanuparr;
    in
    {
      # Removes stalled, slow or failed downloads from the queue, and can
      # blocklist the release so Radarr and Sonarr search for another one.
      # Rules (strikes, timeouts) are set in its UI. SQLite, no Postgres.
      services.cleanuparr.enable = true;

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ cfg.settings.PORT ];
    };
}
