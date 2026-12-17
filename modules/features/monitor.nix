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
              krill = "04d0c71f5e5d7c7555fcd47bcbcafd930edd77f0a8e7886a47f0aca5a40eb8f1";
            };
          };
          wireguard = {
            interface = "wg0";
            peers = lib.mapAttrs (_: host: host.publicKey) (
              removeAttrs self.lib.wireguard.wg0.hosts [ "coral" ]
            );
          };
          supabase = {
            url = "https://kphqqjsdrjmjnpkhjoih.supabase.co";
            key_file = config.sops.secrets.supabaseMonitorSecretKey.path;
          };
        };
        firewallInterfaces = [ "wg0" ];
        ntfy = {
          url = "http://ntfy.wallago.xyz";
          topic = "monitor";
          token_file = config.sops.secrets.ntfyMonitorToken.path;
          click = "https://monitor.wallago.xyz";
        };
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
