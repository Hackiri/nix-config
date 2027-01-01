{
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf pkgs.stdenv.isDarwin {
    # AeroSpace is optional; its tap is wired in modules/services/darwin/homebrew.nix.

    # Source aerospace config from the home-manager store
    home.file.".aerospace.toml".source = ./aerospace.toml;
  };
}
