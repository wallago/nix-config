{
  # Admin node: joins by hand once (`tailscale up`, then
  # `headscale nodes register` on coral), untagged under the wallago user.
  flake.nixosModules.preferencesHeadscaleSquid = {
    preferences.headscale.client.hostName = "squid";
  };
}
