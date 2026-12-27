{
  pkgs,
  globals,
  ...
}:

{
  programs.fish = {
    plugins = [
      {
        name = "bass";
        src = pkgs.fishPlugins.bass.src;
      }
    ];

    interactiveShellInit = ''
      if status is-login
        if test "$XDG_VTNR" = "1"
          exec niri-session
        end
      end
      set -g fish_greeting
      if command -q nix-your-shell
        nix-your-shell fish | source
      end
      if not set -q IN_NIX_SHELL
        if set -q WAYLAND_DISPLAY
          ff
        end
      end
    '';

    functions = {
      br = ''
        			set -l cmd_file (mktemp)
        			if broot --outcmd $cmd_file $argv
        			source $cmd_file
        			rm -f $cmd_file
        			else
        			set -l code $status
        			rm -f $cmd_file
        			return $code
        			end
        			'';
      onedrive-status = ''
        			systemctl --user status onedrive.timer onedrive.service
        			'';
      onedrive-start = ''
        			systemctl --user start onedrive.timer
        			'';
      onedrive-stop = ''
        			systemctl --user stop onedrive.timer
        			'';
      onedrive-restart = ''
        			systemctl --user restart onedrive.timer
        			'';
      onedrive-sync = ''
        			systemctl --user start onedrive.service
        			'';
      onedrive-log = ''
        			journalctl --user -u onedrive.service -f
        			'';

      # ls
      l = "eza -lah";
      ls = "eza";
      tree = "eza --tree --git-ignore";

      # nixos
      config = "cd ~/nixos-config";
      nixos-clean = "sudo nix-collect-garbage -d --delete-older-than 28d; sudo nix-store --optimise";

      # set volume (0-100)
      vol = ''
        if test (count $argv) -ne 1
        echo "Usage: volume <volume(0-100)>"
        return 1
        end

        set -l volume $argv[1]

        if not string match -qr '^(100|[1-9]?[0-9])$' -- $volume
        echo "Error: volume must be between 0 and 100"
        return 1
        end

        set -l percent (math "$volume / 100")

        wpctl set-volume @DEFAULT_AUDIO_SINK@ $percent
      '';

      mute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 1";
      unmute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0";

      wifi-toggle = "rfkill list wifi | string match -q '*Soft blocked: no*'; and rfkill block wifi; or rfkill unblock wifi";

      idle-toggle = ''
        if systemctl --user is-active --quiet hypridle
            systemctl --user stop hypridle
            dunstify 'caffeinated'
        else
            systemctl --user start hypridle
            dunstify 'no caffeine'
        end
      '';

      # try package from nixpkgs-unstable
      try = ''
        set packages
        for arg in $argv
          set -a packages "nixpkgs#$arg"
        end
        NIXPKGS_ALLOW_UNFREE=1 nix shell --impure $packages --command env IN_NIX_SHELL=impure fish
      '';
      # try package from nixpkgs (current stable)
      try-stable = ''
        set packages
        for arg in $argv
          set -a packages "stable#$arg"
        end
        NIXPKGS_ALLOW_UNFREE=1 nix shell --impure $packages --command env IN_NIX_SHELL=impure fish
      '';

      reload-gtk = ''
        set current_theme (gsettings get org.gnome.desktop.interface gtk-theme)
        echo "Reloading GTK theme: $current_theme..."
        gsettings set org.gnome.desktop.interface gtk-theme "Default"
        sleep 0.5
        gsettings set org.gnome.desktop.interface gtk-theme $current_theme
        echo "Done."
      '';

      rotate-toggle = ''
        set -l output (niri msg -j workspaces | jq -r '.[] | select(.is_focused == true) | .output')
        set -l state_file /tmp/rotate-toggle-$output
        if test -f $state_file
            niri msg output $output transform normal
            rm $state_file
        else
            niri msg output $output transform 90
            touch $state_file
        end
      '';

      focus-monitor-next = ''
        set -l before (niri msg -j workspaces | jq -r '.[] | select(.is_focused == true) | .output')
        niri msg action focus-monitor-right
        set -l after (niri msg -j workspaces | jq -r '.[] | select(.is_focused == true) | .output')
        if test "$before" = "$after"
            niri msg action focus-monitor-left
        end
      '';

      # misc
      cls = "clear";
      ff = "clear; fastfetch --logo (random choice ~/.logos/*.{png,jpg,jpeg,webp,gif,apng})";
      py = "python";
      auch = "audio-switch";
      here = "pwd | wl-copy; pwd";
      home = "cd ~";
      dl = "cd ~/Downloads";
      goodnight = "shutdown now";
      ros = "distrobox enter ros-humble -- bash -c 'source /opt/ros/humble/setup.bash && exec bash'";
      moveit = "distrobox enter ros-humble -- bash -c 'source /opt/ros/humble/setup.bash && source ~/ws_moveit/install/setup.bash && exec bash'";
    };

    shellAbbrs = {
      # utilities
      cat = "bat";
      top = "btop";
      man = "batman";
      spf = "superfile";
      airplay = "uxplay -p -fps 60 -vsync no";
      calc = "kalker";

      mime = "xdg-mime query filetype";

      # trash-cli
      tp = "trash-put";
      te = "trash-empty";
      tl = "trash-list";

      # nixos rebuild
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-config#${globals.hostname} --show-trace";
      nrb = "sudo nixos-rebuild boot --flake ~/nixos-config#${globals.hostname} --show-trace";

      # shells
      gopxl = "nix develop ~/nixos-config#gopxlDev";
    };
  };
}
