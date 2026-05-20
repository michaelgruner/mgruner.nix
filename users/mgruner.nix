{ pkgs, ... }:

{
  home.username = "mgruner";
  home.homeDirectory = "/Users/mgruner";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    sessionVariables = {
      PAGER="bat";
      EDITOR="te";
      EZA_CONFIG_DIR="$HOME/.config/eza";
      TERM="xterm-256color";
    };

    syntaxHighlighting = {
      enable = true;
    };
    
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git" "catimg" "colorize" "docker" "emacs" "gcloud" "gh" "gnu-utils" "ssh-agent" "uv" "nvm"
      ];
    };
  };

  programs.git = {
    enable = true;

    settings = {
      user.name = "Michael Gruner";
      user.email = "michael.gruner@ridgerun.com";
      pager.diff = "diffnav";
      init.defaultBranch = "main";
    };
  };

  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty-bin;

    enableZshIntegration = true;

    settings = {
      theme = "Catppuccin Mocha";
      font-size = 18;
      macos-option-as-alt = "left";
    };
  };
  
  programs.tmux = {
    enable = true;
    mouse = true;
    clock24 = true;
    plugins = with pkgs; [
      {
        plugin = tmuxPlugins.catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor "mocha"
          set -g @catppuccin_window_status_style "rounded"
        '';
      }
      {
        plugin = tmuxPlugins.cpu;
        extraConfig = ''
          set -g status-right-length 100
          set -g status-left-length 100
          set -g status-left ""
          set -g status-right "#{E:@catppuccin_status_application}"
          set -agF status-right "#{E:@catppuccin_status_cpu}"
          set -agF status-right "#{E:@catppuccin_status_ram}"
          set -ag status-right "#{E:@catppuccin_status_session}"
          set -ag status-right "#{E:@catppuccin_status_uptime}"
          set -agF status-right "#{E:@catppuccin_status_battery}"
        '';
      }
      tmuxPlugins.battery
    ];
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd=cd" ];
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    tmux.enableShellIntegration = true;
  };

  programs.eza = {
    enable = true;
    git = true;
    icons = "auto";
    enableZshIntegration = true;
    theme = {
      colourful = true;

      filekinds = {
        normal = { foreground = "#cdd6f4"; };
        directory = { foreground = "#b4befe"; };
        symlink = { foreground = "#89b4fa"; };
        pipe = { foreground = "#bac2de"; };
        block_device = { foreground = "#eba0ac"; };
        char_device = { foreground = "#eba0ac"; };
        socket = { foreground = "#bac2de"; };
        special = { foreground = "#cba6f7"; };
        executable = { foreground = "#a6e3a1"; };
        mount_point = { foreground = "#94e2d5"; };
      };

      perms = {
        user_read = { foreground = "#f38ba8"; is_bold = true; };
        user_write = { foreground = "#f9e2af"; is_bold = true; };
        user_execute_file = { foreground = "#a6e3a1"; is_bold = true; };
        user_execute_other = { foreground = "#a6e3a1"; is_bold = true; };
        group_read = { foreground = "#f38ba8"; };
        group_write = { foreground = "#f9e2af"; };
        group_execute = { foreground = "#a6e3a1"; };
        other_read = { foreground = "#f38ba8"; };
        other_write = { foreground = "#f9e2af"; };
        other_execute = { foreground = "#a6e3a1"; };
        special_user_file = { foreground = "#cba6f7"; };
        special_other = { foreground = "#7f849c"; };
        attribute = { foreground = "#9399b2"; };
      };

      size = {
        major = { foreground = "#a6adc8"; };
        minor = { foreground = "#89dceb"; };
        number_byte = { foreground = "#bac2de"; };
        number_kilo = { foreground = "#a6adc8"; };
        number_mega = { foreground = "#89b4fa"; };
        number_giga = { foreground = "#cba6f7"; };
        number_huge = { foreground = "#cba6f7"; };
        unit_byte = { foreground = "#a6adc8"; };
        unit_kilo = { foreground = "#89dceb"; };
        unit_mega = { foreground = "#cba6f7"; };
        unit_giga = { foreground = "#cba6f7"; };
        unit_huge = { foreground = "#94e2d5"; };
      };

      users = {
        user_you = { foreground = "#cdd6f4"; };
        user_root = { foreground = "#f38ba8"; };
        user_other = { foreground = "#eba0ac"; };
        group_yours = { foreground = "#a6adc8"; };
        group_other = { foreground = "#9399b2"; };
        group_root = { foreground = "#f38ba8"; };
      };

      links = {
        normal = { foreground = "#89b4fa"; };
        multi_link_file = { foreground = "#89b4fa"; };
      };

      git = {
        new = { foreground = "#a6e3a1"; };
        modified = { foreground = "#f9e2af"; };
        deleted = { foreground = "#eba0ac"; };
        renamed = { foreground = "#94e2d5"; };
        typechange = { foreground = "#f5c2e7"; };
        ignored = { foreground = "#7f849c"; };
        conflicted = { foreground = "#fab387"; };
      };

      git_repo = {
        branch_main = { foreground = "#a6adc8"; };
        branch_other = { foreground = "#cba6f7"; };
        git_clean = { foreground = "#a6e3a1"; };
        git_dirty = { foreground = "#eba0ac"; };
      };

      security_context = {
        colon = { foreground = "#6c7086"; };
        user = { foreground = "#7f849c"; };
        role = { foreground = "#cba6f7"; };
        typ = { foreground = "#585b70"; };
        range = { foreground = "#cba6f7"; };
      };

      file_type = {
        image = { foreground = "#f9e2af"; };
        video = { foreground = "#f38ba8"; };
        music = { foreground = "#a6e3a1"; };
        lossless = { foreground = "#94e2d5"; };
        crypto = { foreground = "#7f849c"; };
        document = { foreground = "#cdd6f4"; };
        compressed = { foreground = "#f5c2e7"; };
        temp = { foreground = "#eba0ac"; };
        compiled = { foreground = "#74c7ec"; };
        source = { foreground = "#89b4fa"; };
      };

      punctuation = { foreground = "#6c7086"; };
      date = { foreground = "#f9e2af"; };
      inode = { foreground = "#a6adc8"; };
      blocks = { foreground = "#6c7086"; };
      header = { foreground = "#cdd6f4"; };
      octal = { foreground = "#94e2d5"; };
      flags = { foreground = "#cba6f7"; };

      symlink_path = { foreground = "#89dceb"; };
      control_char = { foreground = "#74c7ec"; };
      broken_symlink = { foreground = "#f38ba8"; };
      broken_path_overlay = { foreground = "#585b70"; };
    };
  };
  
  programs.emacs = {
    enable = true;
    extraPackages = epkgs: [
      epkgs.nix-mode
      epkgs.magit
      epkgs.catppuccin-theme
      epkgs.lsp-mode
      epkgs.lsp-ui
      epkgs.flycheck
      epkgs.lsp-treemacs
      epkgs.helm-lsp
      epkgs.dap-mode
      epkgs.meson-mode
      epkgs.yaml-mode
    ];
    extraConfig = ''
      ;; catppuccin theme
      (setq catppuccin-flavor 'mocha)
      (load-theme 'catppuccin :no-confirm)

      ;; silence annoying bell
      (setq ring-bell-function 'ignore)

      ;; lsp configuration
      (require 'lsp-mode)
      (add-hook 'c-mode-hook 'lsp)
      (add-hook 'c++-mode-hook 'lsp)
      (add-hook 'svelte-mode-hook #'lsp)
      (add-hook 'python-mode-hook #'lsp)
      (add-hook 'typescript-mode-hook #'lsp)

      ;; don't use tabs, use spaces
      (setq-default indent-tabs-mode nil)

      ;; show and clean trailing whitespaces
      (require 'whitespace)
      (setq whitespace-style '(trailing))
      (global-whitespace-mode 1)
    '';
  };

  programs.uv = {
    enable = true;
  };

  programs.bat = {
    enable = true;

    config = {
      theme = "Catppuccin Mocha";
    };

    themes = {
      "Catppuccin Mocha" = {
        src = pkgs.fetchFromGitHub {
          owner = "catppuccin";
          repo = "bat";
          rev = "6810349";
          hash = "sha256-lJapSgRVENTrbmpVyn+UQabC9fpV1G1e+CdlJ090uvg=";
        };
        file = "themes/Catppuccin Mocha.tmTheme";
      };
    };
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      "$schema" = "https://starship.rs/config-schema.json";

      format = "[](red)$username$hostname($localip)[](bg:peach fg:red)$battery[](bg:yellow fg:peach)$directory[](fg:yellow bg:green)$git_branch[](fg:green bg:sapphire)$python$container[](fg:sapphire bg:lavender)$time[ ](fg:lavender)$cmd_duration$line_break$character";

      palette = "catppuccin_mocha";

      username = {
        show_always = true;
        style_user = "bg:red fg:crust";
        style_root = "bg:red fg:crust";
        format = "[$user@]($style)";
      };

      hostname = {
        ssh_only = false;
        style = "bg:red fg:crust";
        format = "[$hostname]($style)";
      };

      localip = {
        disabled = false;
        ssh_only = false;
        style = "bg:red fg:crust";
        format = "[ \\($localipv4\\) ]($style)";
      };

      battery = {
        format = "[ $symbol$percentage ]($style)";
        display = [
          {
            threshold = 100;
            style = "bg:peach fg:crust";
          }
        ];
      };

      directory = {
        style = "bg:yellow fg:crust";
        format = "[ $path ]($style)";
        truncation_length = 3;
        truncation_symbol = "…/";

        substitutions = {
          Documents = "󰈙 ";
          Downloads = " ";
          Music = "󰝚 ";
          Pictures = " ";
          Developer = "󰲋 ";
        };
      };

      git_branch = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol $branch ](fg:crust bg:green)]($style)";
      };

      git_status = {
        style = "bg:yellow";
        format = "[[($all_status$ahead_behind )](fg:crust bg:yellow)]($style)";
      };

      nodejs = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      bun = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      c = {
        symbol = " ";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      rust = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      golang = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      php = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      java = {
        symbol = " ";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      kotlin = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      haskell = {
        symbol = "";
        style = "bg:green";
        format = "[[ $symbol( $version) ](fg:crust bg:green)]($style)";
      };

      python = {
        symbol = "";
        style = "bg:sapphire";
        format = "[[ $symbol( $version)(\\(#$virtualenv\\)) ](fg:crust bg:sapphire)]($style)";
      };

      container = {
        symbol = "";
        style = "bg:sapphire";
        format = "[[ $symbol \\[$name\\] ](fg:crust bg:sapphire)]($style)";
      };

      time = {
        disabled = false;
        time_format = "%F  %R";
        style = "bg:lavender";
        format = "[[  $time ](fg:crust bg:lavender)]($style)";
      };

      line_break.disabled = true;

      character = {
        disabled = false;
        success_symbol = "[❯](bold fg:green)";
        error_symbol = "[❯](bold fg:red)";
        vimcmd_symbol = "[❮](bold fg:green)";
        vimcmd_replace_one_symbol = "[❮](bold fg:lavender)";
        vimcmd_replace_symbol = "[❮](bold fg:lavender)";
        vimcmd_visual_symbol = "[❮](bold fg:yellow)";
      };

      cmd_duration = {
        show_milliseconds = true;
        format = " in $duration ";
        style = "bg:lavender";
        disabled = false;
        show_notifications = true;
        min_time_to_notify = 45000;
      };

      palettes.catppuccin_mocha = {
        rosewater = "#f5e0dc";
        flamingo = "#f2cdcd";
        pink = "#f5c2e7";
        mauve = "#cba6f7";
        red = "#f38ba8";
        maroon = "#eba0ac";
        peach = "#fab387";
        yellow = "#f9e2af";
        green = "#a6e3a1";
        teal = "#94e2d5";
        sky = "#89dceb";
        sapphire = "#74c7ec";
        blue = "#89b4fa";
        lavender = "#b4befe";
        text = "#cdd6f4";
        subtext1 = "#bac2de";
        subtext0 = "#a6adc8";
        overlay2 = "#9399b2";
        overlay1 = "#7f849c";
        overlay0 = "#6c7086";
        surface2 = "#585b70";
        surface1 = "#45475a";
        surface0 = "#313244";
        base = "#1e1e2e";
        mantle = "#181825";
        crust = "#11111b";
      };
    };
  };

  #programs.ty.enable = true;
  programs.ruff = {
    enable = true;
    settings = {};
  };

  programs.gh.enable = true;
  
  home.packages = with pkgs; [
    git
    ripgrep
    fd
    ffmpeg
    jq
    tree
    slack
    diffnav
    ncdu
    clang-tools
    gcc
  ];
}
