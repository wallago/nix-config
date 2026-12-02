{
  # Admin node: joins by hand once (`tailscale up --login-server … --force-reauth`, then
  # `headscale auth register --auth-id <id> --user wallago` on coral), untagged under the wallago user.
  flake.nixosModules.preferencesHeadscaleSponge = {
    preferences.headscale.client.hostName = "sponge";
  };
}
