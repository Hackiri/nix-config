# macOS-specific profile - includes macOS desktop environment and tools
# Inherits from layers/development.nix -> layers/foundation.nix
# Adds macOS-specific applications, window management, and system integration.
{
  config,
  pkgs,
  ...
}: {
  imports = [
    # Features: Development environment (includes minimal)
    ../layers/development.nix

    # Packages: macOS-specific packages
    ../../packages/platform/darwin.nix
  ];

  # Point Nix-packaged fontconfig tools (fc-list, Emacs/Doom, ImageMagick, etc.)
  # at macOS and nix-darwin font directories; nixpkgs' fontconfig ships without
  # default <dir> entries on Darwin.
  home.sessionVariables.FONTCONFIG_FILE = pkgs.makeFontsConf {
    fontDirectories = [
      "/System/Library/Fonts"
      "/Library/Fonts"
      "${config.home.homeDirectory}/Library/Fonts"
    ];
  };

  # nix-darwin installs fonts from modules/system/shared/fonts.nix system-wide.
  # Home Manager's Darwin target also derives a font bundle from every
  # home.packages entry and rsyncs it into ~/Library/Fonts/HomeManager. On recent
  # Determinate Nix this evaluation can intermittently fail with
  # "polling file descriptor: Invalid argument" at
  # home.file."Library/Fonts/.home-manager-fonts-version". Disable the redundant
  # per-user font sync and leave font installation to nix-darwin.
  home.file."Library/Fonts/.home-manager-fonts-version".enable = false;
}
