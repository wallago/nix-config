{
  description = "Welcome in how i see Nixos";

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
