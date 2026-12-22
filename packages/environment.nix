{
  lib,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
    self',
    ...
  }: let
    runtimeInputs = [
      pkgs.file
      pkgs.unzip
      pkgs.zip
      pkgs.fd
      pkgs.dust
      pkgs.ripgrep
      pkgs.lazygit
      pkgs.just
      pkgs.zoxide

      # completions
      pkgs.zsh-completions

      # wrapped
      self'.packages.bat
      self'.packages.btop
      self'.packages.fzf
      self'.packages.git
      self'.packages.neovim
      self'.packages.tealdeer
      self'.packages.tmux
    ];
  in {
    # primary shell with packages
    packages.default = self'.packages.environment;

    # wrapPackage inherits the wrapped package's name, so without the rename this
    # lands in `nix profile list` as "zsh" and collides with packages.zsh.
    packages.environment =
      (inputs.wrappers.lib.wrapPackage {
        inherit pkgs runtimeInputs;
        package = self'.packages.zsh;
        env = {
          EDITOR = "nvim";
          HERDR_CONFIG_PATH = "${self'.packages.herdr-config}";
          NIX_EXTRA_PATHS = lib.makeBinPath runtimeInputs;
        };
      })
      .overrideAttrs (old: {
        name = "environment";
        meta = old.meta // {mainProgram = "zsh";};
      });
  };
}
