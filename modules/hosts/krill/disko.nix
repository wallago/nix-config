{
  flake.diskoConfigurations.hostKrill = {
    disko.devices = {
      disk.disk1 = {
        device = "/dev/disk/by-id/nvme-Samsung_SSD_980_500GB_S78GNL0XA17983W";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            # BIOS Boot Partition for legacy GRUB (optional)
            boot = {
              name = "boot";
              size = "2M";
              type = "EF02";
            };
            # EFI System Partition (ESP) for UEFI systems
            esp = {
              name = "ESP";
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };
            root = {
              size = "100%";
              content = {
                type = "btrfs";
                extraArgs = [ "-f" ]; # Override existing partition
                # Subvolumes must set a mountpoint in order to be mounted,
                # unless their parent is mounted
                subvolumes = {
                  "@root" = {
                    mountpoint = "/";
                    mountOptions = [ "compress=zstd" ];
                  };
                  "@home" = {
                    mountpoint = "/home";
                    mountOptions = [ "compress=zstd" ];
                  };
                  "@persist" = {
                    mountpoint = "/persist";
                    mountOptions = [
                      "compress=zstd"
                      "noatime"
                    ];
                  };
                  "@nix" = {
                    mountpoint = "/nix";
                    mountOptions = [
                      "compress=zstd"
                      "noatime"
                    ];
                  };
                  "@swap" = {
                    mountOptions = [
                      "compress=zstd"
                      "noatime"
                    ];
                    mountpoint = "/swap";
                    swap.swapfile = {
                      size = "16G";
                      path = "swapfile";
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };

  # External media drive, a config of its own so it can be formatted alone.
  flake.diskoConfigurations.hostKrillData = {
    disko.devices.disk.data = {
      device = "/dev/disk/by-id/wwn-0x5000cca61dd4dd40";
      type = "disk";
      content = {
        type = "gpt";
        partitions.data = {
          size = "100%";
          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];
            subvolumes."@data" = {
              mountpoint = "/data";
              # Boot without the drive instead of dropping to emergency mode.
              mountOptions = [
                "noatime"
                "nofail"
                "x-systemd.device-timeout=10s"
              ];
            };
          };
        };
      };
    };
  };
}
