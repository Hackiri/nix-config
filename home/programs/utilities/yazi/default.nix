{pkgs, ...}: {
  config = {
    programs.yazi = {
      enable = true;
      package = pkgs.yazi;
      shellWrapperName = "y";
      enableZshIntegration = true;
      settings = {
        mgr = {
          show_hidden = true;
          ratio = [
            1
            2
            5
          ];
        };
      };
      theme = {
        mgr = {
          cwd.fg = "#8be9fd";
          border_symbol = "│";
          border_style.fg = "#8be9fd";
        };
        tabs = {
          active = {
            bg = "#8be9fd";
            fg = "#282a36";
            bold = true;
          };
          inactive = {
            bg = "#282a36";
            fg = "#6272a4";
          };
        };
        indicator = {
          current = {
            bg = "#8be9fd";
            fg = "#282a36";
          };
          preview = {
            bg = "#44475a";
            fg = "#f8f8f2";
          };
        };
        status = {
          overall = {
            bg = "#282a36";
            fg = "#f8f8f2";
          };
        };
        mode = {
          normal_main = {
            bg = "#8be9fd";
            fg = "#282a36";
            bold = true;
          };
          normal_alt = {
            bg = "#44475a";
            fg = "#f8f8f2";
          };
          select_main = {
            bg = "#50fa7b";
            fg = "#282a36";
            bold = true;
          };
          select_alt = {
            bg = "#44475a";
            fg = "#f8f8f2";
          };
        };
        input = {
          border.fg = "#8be9fd";
          title.fg = "#6272a4";
          value.fg = "#f8f8f2";
          selected = {
            bg = "#8be9fd";
            fg = "#282a36";
          };
        };
        cmp = {
          border.fg = "#8be9fd";
          active = {
            bg = "#8be9fd";
            fg = "#282a36";
          };
          inactive.fg = "#f8f8f2";
        };
        tasks = {
          border.fg = "#8be9fd";
          title.fg = "#6272a4";
          hovered = {
            bg = "#8be9fd";
            fg = "#282a36";
          };
        };
        which = {
          mask.bg = "#282a36";
          cand.fg = "#8be9fd";
          rest.fg = "#6272a4";
          desc.fg = "#f8f8f2";
        };
        filetype.rules = [
          {
            mime = "inode/directory";
            fg = "#8be9fd";
          }
        ];
      };
    };
  };
}
