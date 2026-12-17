{
  flake.nixosModules.preferencesNtfyKrill = {
    preferences.ntfy = {
      port = "5507";
      url = "https://ntfy.wallago.xyz";
    };
  };
}
