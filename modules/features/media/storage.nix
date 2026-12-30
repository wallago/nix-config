{ self, ... }:
{
  flake.nixosModules.mediaStorage =
    { config, lib, ... }:
    let
      inherit (config.preferences.media) root group;
      # Downloads and library share one filesystem, so imports are hardlinks.
      dirs = [
        "downloads"
        "downloads/incomplete"
        "downloads/movies"
        "downloads/series"
        "media"
        "media/movies"
        "media/series"
      ];
    in
    {
      imports = [ self.nixosModules.mediaOptions ];

      users.groups.${group} = { };

      systemd.services.media-storage = {
        description = "Create the media folders on ${root}";
        wantedBy = [ "multi-user.target" ];
        unitConfig = {
          RequiresMountsFor = root;
          # Never write to the root disk when the drive is unplugged.
          ConditionPathIsMountPoint = root;
        };
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        # setgid: new files keep the group, whichever service writes them.
        script = ''
          for d in ${lib.escapeShellArgs dirs}; do
            install -d -m 2775 -g ${group} ${root}/"$d"
          done
        '';
      };
    };
}
