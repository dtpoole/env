{
  perSystem = {pkgs, ...}: {
    # herdr itself isn't in nixpkgs; only ship the config and point
    # HERDR_CONFIG_PATH at it (see environment.nix).
    packages.herdr-config = pkgs.writeText "herdr-config.toml" ''
      onboarding = false

      [keys]
      prefix = "ctrl+a"
      last_pane = "prefix+;"

      [theme]
      name = "nord"
    '';
  };
}
