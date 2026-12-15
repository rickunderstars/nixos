{
  pkgs,
  stable,
  inputs,
  ...
}:

{
  home.packages = with pkgs; [
    ####### cli/tui #######
    (writeShellScriptBin "xdg-open" ''exec ${glib}/bin/gio open "$@"'')
    ookla-speedtest
    zip
    unzip
    unar
    _7zz
    wl-clipboard
    bc
    bat-extras.batman
    playerctl
    bluetui
    wifitui
    serie
    wiremix
    pulseaudio
    wl-mirror
    cpufetch
    youtube-tui
    exiftool # for superfile metadata plugin
    zoxide # for superfile zoxide plugin
    jq
    wev
    dust
    diskbloom
    bit-logo
    mcat
    nix-search-cli
    caligula
    kalker
    numr
    rename
    ffmpeg
    libnotify
    mdfried
    cliamp
    feishin
    trash-cli
    pomo
    qpdf
    usbtree
    imagemagick
    rembg
    emoji-picker
    emote
    gifski
    mediainfo
    mkvtoolnix-cli
    graphviz

    ####### desk env #######
    # hyprpicker # niri does not support ext-image-copy-capture-v1, using input as temporary fix
    inputs.nixpkgs-hyprpicker.legacyPackages.${pkgs.stdenv.hostPlatform.system}.hyprpicker
    papirus-icon-theme
    nautilus
    nautilus-open-any-terminal
    turtle
    glib
    gsettings-desktop-schemas
    gnome-control-center
    nerd-fonts.caskaydia-cove
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.roboto-mono
    roboto
    font-awesome

    ####### coding #######
    vscodium
    gitflow
    nixfmt
    kdlfmt
    nixd
    gcc
    llvmPackages.clang-tools
    gnumake
    gdb
    cmake
    openjdk
    python3
    texliveFull
    rustc
    cargo
    rustfmt
    arduino-ide
    arduino-language-server
    nodejs
    dotnet-sdk
    typst
    tinymist
    gopls
    # plugdata # broken, using input as temporary fix; input is wrapped to make it work with mesa
    # TODO: remove, temporary fix
    (
      let
        pinned = inputs.nixpkgs-plugdata.legacyPackages.${pkgs.stdenv.hostPlatform.system};
      in
      symlinkJoin {
        name = "plugdata-wrapped";
        paths = [ pinned.plugdata ];
        nativeBuildInputs = [ makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/plugdata \
            --prefix LD_LIBRARY_PATH : ${pinned.mesa}/lib \
            --set LIBGL_DRIVERS_PATH ${pinned.mesa}/lib/dri
        '';
      }
    )
    (pkgs.callPackage ./modules/fmod.nix { })

    ####### shell eye candy #######
    cbonsai
    cmatrix
    pipes
    tty-clock
    astroterm
    countryfetch
    pokeget-rs
    element

    ####### apps #######
    protonmail-desktop
    proton-vpn-cli
    proton-vpn
    video-trimmer
    loupe
    gimp
    satty
    blender
    krita
    uxplay
    pavucontrol
    catppuccinifier-gui
    scrcpy
    # localsend 1.18 broken, using temporary fix
    (symlinkJoin {
      name = "localsend-fixed";
      paths = [ localsend ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        rm $out/bin/localsend_app
        makeWrapper ${localsend}/bin/localsend_app $out/bin/localsend_app \
          --prefix LD_LIBRARY_PATH : "${localsend}/app/localsend/lib:${lib.makeLibraryPath [ zlib ]}"
      '';
    })
    ayugram-desktop
    whatsapp-electron
    signal-desktop
    teams-for-linux
    godot-mono
    godot
    gdscript-formatter
    unityhub
    itch
    heroic
    retroarch
    (symlinkJoin {
      name = "prismlauncher-wrapped";
      paths = [ prismlauncher ];
      buildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/prismlauncher \
          --set QT_QPA_PLATFORMTHEME ""
      '';
    })
    protonplus
    prusa-slicer
    cura-appimage
    freecad
    meshlab
    f3d
    wings
    ente-auth
    bitwarden-desktop
    spotify
    aseprite
    stable.discord
    (pkgs.discover-overlay.overridePythonAttrs (old: {
      dependencies = (old.dependencies or [ ]) ++ [
        pkgs.python3Packages.pkg-resources-backport
      ];
    }))
    chameleos
    stremio-linux-shell
    fuse
    umu-launcher
    steam-run
    sgdboop
    boilr
    sm64coopdx
    dolphin-emu
    quickemu
    pdfarranger
    pdfmixtool
    logseq
    space-cadet-pinball
  ];
}
