# Completion system with fzf-tab and compinit optimization
{pkgs, ...}: {
  config = {
    programs.zsh = {
      plugins = [
        {
          name = "fzf-tab";
          src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
        }
      ];

      # Replaces home-manager's default uncached `compinit` (it used to run
      # in addition to ours). Runs before fzf-tab is sourced, as fzf-tab requires.
      completionInit = ''
        # Ensure cache directory exists
        ZSH_CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
        if [[ ! -d "$ZSH_CACHE_DIR" ]]; then
          mkdir -p "$ZSH_CACHE_DIR"
        fi

        # Optimize completion loading — only rebuild cache once per day
        ZSH_COMPDUMP="$ZSH_CACHE_DIR/.zcompdump"
        autoload -Uz compinit
        # (#q...) inside [[ ]] only globs with EXTENDED_GLOB (options.nix sets it later)
        setopt EXTENDED_GLOB
        if [[ ! -f "$ZSH_COMPDUMP" || -n $ZSH_COMPDUMP(#qN.mh+24) ]]; then
          compinit -d "$ZSH_COMPDUMP"
          # compinit rewrites the dump only when completions changed
          touch "$ZSH_COMPDUMP"
        else
          compinit -C -d "$ZSH_COMPDUMP"
        fi
      '';

      initContent = ''
        # Completion styling
        zstyle ':completion:*' matcher-list "" 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        # fzf-tab needs the native menu off to capture the unambiguous prefix
        zstyle ':completion:*' menu no
        zstyle ':completion:*' verbose yes
        zstyle ':completion:*' special-dirs true
        zstyle ':completion:*:descriptions' format '[%d]'
        zstyle ':completion:*' group-name ""

        # fzf-tab configuration
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --tree --color=always --level=1 $realpath'
        zstyle ':fzf-tab:complete:ls:*' fzf-preview 'eza --tree --color=always --level=1 $realpath'
        zstyle ':fzf-tab:complete:cat:*' fzf-preview 'bat --color=always --line-range :500 $realpath'
        zstyle ':fzf-tab:complete:bat:*' fzf-preview 'bat --color=always --line-range :500 $realpath'
        zstyle ':fzf-tab:complete:vim:*' fzf-preview 'bat --color=always --line-range :500 $realpath'
        zstyle ':fzf-tab:complete:nvim:*' fzf-preview 'bat --color=always --line-range :500 $realpath'
        zstyle ':fzf-tab:complete:kill:argument-rest' fzf-preview 'ps -p $word -o pid,user,%cpu,%mem,start,command'
        zstyle ':fzf-tab:complete:kill:argument-rest' fzf-flags '--preview-window=down:3:wrap'
        zstyle ':fzf-tab:*' fzf-flags '--height=50%'
        zstyle ':fzf-tab:*' show-group full
        zstyle ':fzf-tab:*' switch-group '<' '>'
      '';
    };
  };
}
