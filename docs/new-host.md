# Deploying a new host

Two kinds of host are built on these modules:

- **Own hosts** live in this repo under `modules/hosts/<name>/`.
- **Add-on hosts** live in their own private repo, which imports this flake
  and only holds what is specific to that machine (hardware, disk, users,
  secrets, project modules).

Both are installed the same way: boot the provisioning USB key on the target,
reach it over the external network (Headscale on coral), then run
`nixos-anywhere`.

## 1. Boot the target on the provisioning key

The key is the `provisionIso` host. It joins the external network as
`provision` (`tag:provision`, ephemeral) once unlocked.

Only when the key is new, or its pre-auth key has expired (90 days):

```bash
ssh -t coral-wg0 sudo ext-key provision   # prints the shared ISO key
just secret provision-iso                 # set headscale-provision-key: <key>
just boot-key-iso                         # build the ISO and burn it
```

On the target: boot the key. On tty1 it asks for the passphrase
(`provision-unlock`), decrypts its age key and joins the network.

From an admin host (squid, sponge):

```bash
just ext-nodes                       # "provision" should be online
ssh -p 2222 root@$(tailscale ip -4 provision)
```

Useful while you are logged in, to fill in the host's files:

```bash
ls -l /dev/disk/by-id/ | grep nvme                                # disk id for disko
nixos-generate-config --show-hardware-config --no-filesystems     # hardware config
```

## 2. Write the host

### Own host (this repo)

Copy an existing host directory, e.g. `modules/hosts/squid/`, and adapt:

- `configuration.nix`: `nixosConfigurations.<name>` with `specialArgs.hostName`,
  and the feature modules to import. Hosts import `self.nixosModules.general`
  plus `self.nixosModules.personal` (secrets, netrc).
- `disko.nix`: `diskoConfigurations.host<Name>`, with the disk from step 1.
- `hardware.nix` + `_hardware-configuration.nix` from step 1.
- `secrets.nix` and `modules/secrets/<name>.yaml`.
- To be an admin node on the external network, import
  `self.nixosModules.headscaleClient` and add
  `preferences/headscale.nix` (see squid).

### Add-on host (separate repo)

The flake pulls this repo in and reuses its pins:

```nix
inputs = {
  nix-config.url = "github:wallago/nix-config";
  nixpkgs.follows = "nix-config/nixpkgs";
  flake-parts.follows = "nix-config/flake-parts";
  import-tree.follows = "nix-config/import-tree";
  disko.follows = "nix-config/disko";
  sops-nix.follows = "nix-config/sops-nix";
};

outputs =
  inputs:
  inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    imports = [
      inputs.nix-config.flakeModules.default
      (inputs.import-tree ./modules)
    ];
  };
```

The host imports shared modules as `inputs.nix-config.nixosModules.<name>`
(`general`, `audio`, `intel`, …) and `inputs.nix-config.homeModules.general`,
next to its own `self.nixosModules.*` (secrets, user, disko, project).

Things to know:

- **Hostname:** set it only through `specialArgs.hostName`. The shared
  networking module sets `networking.hostName` from it, so a second
  definition conflicts. Use letters, digits and `-` only.
- **Headscale client:** `nixosModules.headscaleClient` looks up a per-host
  module inside this repo, so an add-on host can't use it. Configure
  `services.tailscale` directly instead:

  ```nix
  services.tailscale = {
    enable = true;
    openFirewall = true;
    authKeyFile = config.sops.secrets."headscale-client-key".path;
    extraUpFlags = [ "--login-server=https://${inputs.nix-config.lib.headscale.url}" ];
  };
  environment.persistence."/persist".directories = [ "/var/lib/tailscale" ];
  ```

- **Disk:** use the target's own `/dev/disk/by-id/…` path from step 1.
- **No dev shell** comes with `flakeModules.default`; add one if the repo's
  `.envrc` runs `use flake`.
- **Recipes:** `just` runs against the flake in the current directory, so an
  add-on repo needs its own copy of the `install` and `switch-remote` recipes
  from this repo's `justfile`. They work unchanged there.

## 3. Secrets

1. Mint the host's join key right before installing (single use, 2 hours):

   ```bash
   ssh -t coral-wg0 sudo ext-key client
   ```

2. Put it in the host's sops file as `headscale-client-key`, with any other
   secrets (e.g. a password hash from `mkpasswd -m yescrypt` used through
   `hashedPasswordFile` and `neededForUsers = true`).

3. `just install <host>` prints the host's new age key before it installs:
   add it to `.sops.yaml`, run `just secrets-rotate`, then press Enter.

## 4. Install

```bash
nix flake lock          # when inputs changed
just install <host>     # nixos-anywhere: partition, install, reboot
```

`nixos-anywhere` wipes the target disk. `nh os switch --target-host` is for
updating an installed host, not for installing: on the live key it only
activates in RAM and fails at the bootloader.

`just install <host>` finds the key with `tailscale ip -4 provision`; pass an
address to override it: `just install <host> 100.64.0.7`.

## 5. After the first boot

```bash
just ext-nodes   # the host is online with tag:external
ssh -p 2222 <user>@<host>.ext.internal
```

Later updates go over ssh (port defaults to 2222):

```bash
just switch-remote <host> <user>@<host>.ext.internal
just switch-remote <host> <ssh-alias> 2201
```

The node name is fixed when the host first registers. To rename it later:

```bash
ssh -t coral-wg0 sudo headscale nodes rename -i <id> <new-name>
```

## Admin nodes

An admin host (untagged, owned by the `wallago` user) reaches every client on
the ports in `modules/lib/headscale.nix`. It joins by hand once:

```bash
sudo tailscale up --login-server https://vpn.wallago.xyz --force-reauth
ssh -t coral-wg0 sudo headscale auth register --auth-id <id> --user wallago
```
