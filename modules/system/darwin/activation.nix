# System activation scripts for macOS
{
  pkgs,
  username,
  ...
}: {
  # nix-darwin only runs its fixed set of activation script names, so custom
  # steps must live in postActivation (or pre/extraActivation).
  # Run after activation:
  # 1. Show package changes (additions, removals, version changes)
  # 2. Disable macOS built-in Apache httpd (CVE-2021-44790, etc.)
  # 3. Ensure the Screenshots directory exists (referenced in defaults/dock.nix).
  #    Uses an explicit path since system activation runs as root ($HOME = /var/root)
  system.activationScripts.postActivation.text = ''
    if [[ -e /run/current-system ]]; then
      ${pkgs.nix}/bin/nix store diff-closures /run/current-system "$systemConfig" || true
    fi

    /bin/launchctl disable system/org.apache.httpd 2>/dev/null || true

    mkdir -p "/Users/${username}/Screenshots"
    chown ${username} "/Users/${username}/Screenshots"
  '';
}
