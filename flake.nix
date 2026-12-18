{
  description = "Welcome in how i see Nixos";

  # Pins live in .tack/pins.toml. These placeholders only let flakes consuming
  # nix-config override a pin (`follows = "empty"` falls back to tack).
  inputs = {
    empty = {
      url = "file:///dev/null";
      flake = false;
    };
    nixpkgs.follows = "empty";
    flake-parts.follows = "empty";
    import-tree.follows = "empty";
    disko.follows = "empty";
    sops-nix.follows = "empty";
  };

  outputs =
    { self, ... }@args:
    let
      inputs =
        (import ./.tack) {
          overrides = args.tackOverrides or { };
          flakeInputs = args;
        }
        // {
          inherit self;
        };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
