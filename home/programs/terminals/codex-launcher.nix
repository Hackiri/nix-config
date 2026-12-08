# Shared Codex launcher: run codex, report its exit status, then drop to a
# login shell so the tab/window/popup stays usable.
# Usage: import ../codex-launcher.nix {inherit pkgs;} "script-name"
{pkgs}: name:
pkgs.writeScriptBin name ''
  #!${pkgs.bash}/bin/bash
  set +e

  codex_bin="$(command -v codex 2>/dev/null || true)"
  [ -n "$codex_bin" ] || [ ! -x /opt/homebrew/bin/codex ] || codex_bin=/opt/homebrew/bin/codex

  if [ -n "$codex_bin" ]; then
    "$codex_bin" "$@"
    status=$?
    printf '\n[codex exited: %s]\n' "$status"
  else
    printf 'codex was not found on PATH or at /opt/homebrew/bin/codex. Install it with Homebrew or npm, then rerun.\n'
  fi

  exec ${pkgs.zsh}/bin/zsh -l
''
