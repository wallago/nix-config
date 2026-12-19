{
  flake.nixosModules.preferencesMonitorCoral =
    { config, ... }:
    let
      prefs = config.preferences;
    in
    {
      preferences.monitor = {
        server = {
          port = 5506;
          address = "0.0.0.0";
        };
        firewallInterfaces = [ "wg0" ];
        supabase = {
          url = "https://fijxkmpacdpupekvrvbh.supabase.co";
          key_file = config.sops.secrets.supabaseMonitorSecretKey.path;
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
        services.checks = {
          attic = {
            unit = "atticd.service";
            url = "http://127.0.0.1:${toString prefs.attic.port}/";
          };
          postgresql.unit = "postgresql.service";
          headscale.unit = "headscale.service";
          miniflux = {
            unit = "miniflux.service";
            url = "http://127.0.0.1:${toString prefs.miniflux.port}/";
          };
          nginx.unit = "nginx.service";
          syncthing = {
            unit = "syncthing.service";
            url = "http://127.0.0.1:${toString prefs.syncthing.port}/rest/noauth/health";
          };
          skimmer = {
            unit = "skimmer-serve.service";
            url = "http://127.0.0.1:${toString prefs.skimmer.server.port}/";
          };
          atuin.unit = "atuin.service";
        };
        ntfy = {
          url = "http://10.100.0.5:5507";
          topic = "monitor";
          token_file = config.sops.secrets.ntfyMonitorToken.path;
          click = "https://monitor.wallago.xyz";
        };
      };
    };
}
