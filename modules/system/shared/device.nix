# Device metadata options — set per-host via meta.nix, queried by modules
{lib, ...}: {
  options.device = {
    type = lib.mkOption {
      type = lib.types.enum [
        "desktop"
        "laptop"
        "server"
        "vm"
      ];
      description = "Physical device form factor.";
    };

    hostname = lib.mkOption {
      type = lib.types.str;
      description = "Human-readable host identifier.";
    };
  };
}
