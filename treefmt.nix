{
  # Project root
  projectRootFile = "flake.nix";

  programs = {
    # Nix
    alejandra.enable = true;
    deadnix.enable = true;
    statix.enable = true;

    # Lua (for Neovim config)
    stylua.enable = true;

    # Shell
    shellcheck.enable = true;
    shfmt = {
      enable = true;
      # treefmt-nix changed the defaults to tabs/no-simplify; keep the
      # repo's existing 2-space, simplified style explicit.
      indent_size = 2;
      simplify = true;
    };

    # Other
    prettier.enable = true;
  };
}
