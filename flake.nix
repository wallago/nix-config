{
  description = "Welcome in how i see Nixos";

  outputs =
    { self, ... }@args:
    let
      pins = (import ./.tack) {
        overrides = args.tackOverrides or { };
      };
      # flake-parts builds `inputs'` from `self.inputs`, so expose the pins there too
      inputs = pins // {
        self = self // {
          inputs = pins;
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
