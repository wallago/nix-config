{ self, ... }: {
  flake.nixosModules.ntfy =
    { config, lib, ... }:
    let
      prefs = config.preferences.ntfy;
      secret = config.sops.placeholder;
      # Each user, by the sops key of its password hash (`ntfy user hash`).
      users = {
        wallago = "ntfyWallagoHash";
        monitor = "ntfyMonitorHash";
        todo = "ntfyTodoHash";
        skimmer = "ntfySkimmerHash";
        media = "ntfyMediaHash";
      };
      # `<user>:<topic>:<ro|wo|rw>`.
      access = [
        "wallago:monitor:ro"
        "monitor:monitor:wo"
        "wallago:todo:ro"
        "todo:todo:wo"
        "wallago:skimmer:ro"
        "skimmer:skimmer:wo"
        "wallago:media:ro"
        "media:media:wo"
      ];
      # Each user's access token, by its sops key (`ntfy token generate`).
      tokens = {
        monitor = "ntfyMonitorToken";
        todo = "ntfyTodoToken";
        skimmer = "ntfySkimmerToken";
        media = "ntfyMediaToken";
      };
      # One env variable; single quotes keep the `$` in the hashes literal.
      envList = name: entries: "${name}='${lib.concatStringsSep "," entries}'";
    in
    {
      imports = [
        self.nixosModules.ntfyOptions
      ];

      services.ntfy-sh = {
        enable = true;
        environmentFile = config.sops.templates."ntfy.env".path;
        settings = {
          base-url = prefs.url;
          listen-http = "0.0.0.0:${toString prefs.port}";
          behind-proxy = true;
          auth-default-access = "deny-all";
        };
      };

      sops.templates."ntfy.env" = {
        content = lib.concatLines [
          (envList "NTFY_AUTH_USERS" (lib.mapAttrsToList (user: key: "${user}:${secret.${key}}:user") users))
          (envList "NTFY_AUTH_ACCESS" access)
          (envList "NTFY_AUTH_TOKENS" (lib.mapAttrsToList (user: key: "${user}:${secret.${key}}") tokens))
        ];
        restartUnits = [ "ntfy-sh.service" ];
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ prefs.port ];
    };
}
