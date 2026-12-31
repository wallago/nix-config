{
  # The user's home folder, minus caches, downloads and things that can be
  # fetched again.
  flake.nixosModules.homeBackup =
    { config, ... }:
    let
      home = "/home/${config.preferences.user.name}";
    in
    {
      preferences.backup = {
        paths = [ home ];
        exclude = [
          "${home}/.cache"
          "${home}/Downloads"
          "${home}/.local/share/Trash"
          "${home}/.local/share/Steam"
          "${home}/.local/share/Ankama"
          "${home}/.local/share/containers"
          "${home}/.local/share/docker"
          "${home}/.cargo/registry"
          "${home}/.cargo/git"
          "${home}/.rustup"
          "${home}/.npm"
          "**/node_modules"
          "**/target"
          "**/.direnv"
          "**/result"
        ];
      };
    };
}
