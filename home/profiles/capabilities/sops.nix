# SOPS Encrypted Secrets Feature
# Purpose: Configure sops-nix when this capability is imported.
#
# Usage:
#   imports = [ ../../home/profiles/capabilities/sops.nix ];
#
# This module owns the sops-nix machinery and the git identity secrets.
# Add or remove any other secret in hosts/<host>/sops.nix, which documents the
# add-a-value workflow.
#
# Prerequisites (when enabled):
#   1. Generate age key:  age-keygen > ~/.config/sops/age/keys.txt
#   2. Update .sops.yaml with your age public key
#   3. Encrypt secrets:   sops -e -i secrets/secrets.yaml
{
  config,
  hostName,
  lib,
  pkgs,
  ...
}: let
  signingKeySecret = "git-signingKey-${hostName}";
  ageKeyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
in {
  config = {
    # Sops configuration
    sops = {
      defaultSopsFile = ../../../secrets/secrets.yaml;
      age.keyFile = ageKeyFile;

      # Core git identity secrets. Host-specific secrets (SSH configs, API
      # tokens, keys) are declared in hosts/<host>/sops.nix.
      secrets = {
        git-userName = {};
        git-userEmail = {};
        "${signingKeySecret}" = {};
      };

      # Git identity rendered as a config fragment and included globally, so
      # every repository gets it without per-repository hooks (which pointed
      # into the Nix store and broke after garbage collection).
      templates."git-identity".content = ''
        [user]
          name = "${config.sops.placeholder.git-userName}"
          email = "${config.sops.placeholder.git-userEmail}"
          signingkey = "${config.sops.placeholder.${signingKeySecret}}"
      '';
    };

    # Git configuration: only sops-specific additions
    # (base git settings like delta, difftool, mergetool, signing
    #  are already defined in programs/development/git/default.nix)
    programs.git = {
      enable = true;
      signing.signByDefault = true;
      includes = [{inherit (config.sops.templates."git-identity") path;}];
    };

    home = {
      shellAliases = {
        sops-edit = "sops";
        sops-encrypt = "sops -e -i";
        sops-decrypt = "sops -d";
      };
      sessionVariables.SOPS_AGE_KEY_FILE = ageKeyFile;

      # Create the sops age directory
      file.".config/sops/.keep".text = "";

      # Enforce restrictive permissions on age key (Critical: prevents local reads)
      activation.fixSopsPermissions = lib.hm.dag.entryAfter ["writeBoundary"] ''
        if [ -f "${ageKeyFile}" ]; then
          chmod 600 "${ageKeyFile}"
          chmod 700 "${config.home.homeDirectory}/.config/sops/age"
        fi
      '';
    };

    # Fix sops-nix launchd service PATH (Darwin only)
    launchd.agents."sops-nix" = lib.mkIf pkgs.stdenv.isDarwin {
      config.EnvironmentVariables.PATH = lib.mkForce "/usr/bin:/bin:/usr/sbin:/sbin";
    };
  };
}
