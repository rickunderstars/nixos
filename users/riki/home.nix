{
  pkgs,
  config,
  inputs,
  globals,
  ...
}:

{
  home = {
    username = globals.user;
    homeDirectory = globals.home;

    packages = [ ];

    pointerCursor = {
      gtk.enable = true;
      enable = true;
      package = pkgs.catppuccin-cursors.mochaDark;
      name = "catppuccin-mocha-dark-cursors";
    };

    file = {
      ".arduinoIDE/.clang-format" = {
        source = ./assets/arduino/.clang-format;
      };

      # using mkOutOfStoreSymlink avoids copying files
      ".assets".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/users/riki/assets";
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      serif = [
        "CaskaydiaCove Nerd Font"
        "Noto Serif CJK JP"
      ];
      sansSerif = [
        "CaskaydiaCove Nerd Font"
        "Noto Sans CJK JP"
      ];
      monospace = [
        "CaskaydiaCove Nerd Font Mono"
        "Noto Sans Mono CJK JP"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  imports = [
    inputs.zen-browser.homeModules.twilight
    ./assets/scripts/scripts.nix
    ./shared
  ];
}
