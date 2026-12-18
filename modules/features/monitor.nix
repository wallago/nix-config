{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.monitor =
    { lib, config, ... }:
    {
      imports = [ inputs.monitor.nixosModules.default ];
      services.monitor = {
        enable = true;
        readPower = true;
        settings = {
          server = {
            address = "0.0.0.0";
            port = 5506;
          };
          services.checks = {
            attic = {
              unit = "atticd.service";
              url = "http://127.0.0.1:${toString config.preferences.attic.port}/";
            };
            postgresql.unit = "postgresql.service";
            headscale.unit = "headscale.service";
            miniflux.unit = "miniflux.service";
            nginx.unit = "nginx.service";
          };
          resources = {
            mounts = [
              "/"
              "/boot"
            ];
            # Each host's agent token, hashed: run
            #   openssl rand -hex 32 | tee /dev/stderr | tr -d '\n' | sha256sum | cut -d' ' -f1
            # The first line is the token: put it in that host's sops file as
            # monitorAgentSecretKey. The second is its sha256: put it here.
            agents = {
              anemone = "54304ff0f84607f8666d38dfdf447bb2b1d5d1b32ad630107c613531f8950b72";
              krill = "efb7f15f3826b5b828751f8299c202b7f4cf6da8501f8e3a25803273e2d8ee8e";
            };
          };
          wireguard = {
            interface = "wg0";
            peers = lib.mapAttrs (_: host: host.publicKey) (
              removeAttrs self.lib.wireguard.wg0.hosts [ "coral" ]
            );
          };
          supabase = {
            url = "https://fijxkmpacdpupekvrvbh.supabase.co";
            key_file = config.sops.secrets.supabaseMonitorSecretKey.path;
          };
        };
        firewallInterfaces = [ "wg0" ];
      };
    };

  flake.nixosModules.monitorAgent =
    { config, ... }:
    let
      prefs = config.preferences.monitor;
    in
    {
      imports = [
        inputs.monitor.nixosModules.default
        self.nixosModules.monitorOptions
      ];
      services.monitor.agent = {
        enable = true;
        inherit (prefs) url;
        tokenFile = config.sops.secrets.monitorAgentSecretKey.path;
      };
    };
}
