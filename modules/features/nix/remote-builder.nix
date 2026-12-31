{ self, ... }:
let
  inherit (self.lib.ssh) hosts;
  inherit (self.lib.wireguard) wg0;
  builderUser = "nixremote";
in
{
  # krill side: a locked-down user the Nix daemons of the clients log in as
  flake.nixosModules.remoteBuilder =
    { config, ... }:
    let
      daemon = "${config.nix.package}/bin/nix-daemon --stdio";
      mkKey = name: ''restrict,command="${daemon}" ${hosts.${name}.hostKey}'';
    in
    {
      users.groups.${builderUser} = { };
      users.users.${builderUser} = {
        isSystemUser = true;
        group = builderUser;
        # sshd refuses nologin shells, even for a forced command
        useDefaultShell = true;
        # add "sponge" once its host key is in lib/ssh.nix
        openssh.authorizedKeys.keys = map mkKey [ "squid" ];
      };

      nix.settings.trusted-users = [ builderUser ];
    };

  # squid / sponge side: hand builds to krill, build locally when it's unreachable
  flake.nixosModules.remoteBuilderClient = {
    nix = {
      distributedBuilds = true;
      settings.builders-use-substitutes = true;
      buildMachines = [
        {
          hostName = "krill-builder";
          protocol = "ssh-ng";
          sshUser = builderUser;
          # root runs the daemon; the host key is persisted by impermanence
          sshKey = "/etc/ssh/ssh_host_ed25519_key";
          systems = [ "x86_64-linux" ];
          maxJobs = 4;
          speedFactor = 2;
          supportedFeatures = [
            "nixos-test"
            "benchmark"
            "big-parallel"
            "kvm"
          ];
        }
      ];
    };

    programs.ssh = {
      extraConfig = ''
        Host krill-builder
          HostName ${wg0.hosts.krill.ip}
          Port ${toString hosts.krill.port}
          ConnectTimeout 3
      '';
      knownHosts.krill-builder = {
        hostNames = [ "[${wg0.hosts.krill.ip}]:${toString hosts.krill.port}" ];
        publicKey = hosts.krill.hostKey;
      };
    };
  };
}
