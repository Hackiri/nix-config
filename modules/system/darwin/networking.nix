# Darwin networking configuration
_: {
  networking = {
    # DNS resolvers (Cloudflare + Quad9). These replace the DHCP-provided
    # resolvers on the services below; they are not a fallback.
    dns = [
      "1.1.1.1"
      "9.9.9.9"
    ];

    # Common macOS network service names. Update this list if your hardware
    # has different interface names (check: networksetup -listallnetworkservices).
    knownNetworkServices = [
      "Wi-Fi"
      "iPad USB"
      "iPhone USB"
    ];
  };
}
