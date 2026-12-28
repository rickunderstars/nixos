{
  pkgs,
  ...
}:

let
  mkGoBin =
    name: src:
    pkgs.runCommand name
      {
        nativeBuildInputs = [ pkgs.go ];
      }
      ''
        mkdir -p $out/bin
        export GOCACHE=$(mktemp -d)
        cp ${src} main.go
        go build -ldflags="-s -w" -o $out/bin/${name} main.go
      '';

  game-of-life = mkGoBin "game-of-life" ./go/game-of-life.go;
  langton-ant = mkGoBin "langton-ant" ./go/langton-ant.go;
  battery-info = mkGoBin "battery-info" ./go/battery-info.go;
  music-info = mkGoBin "music-info" ./go/music-info.go;
  mouse-battery = mkGoBin "mouse-battery" ./go/mouse-battery.go;

  audio-switch = pkgs.writers.writePython3Bin "audio-switch" {
    libraries = [ ];
    flakeIgnore = [
      "E302"
      "E501"
      "E305"
      "W292"
      "E265"
    ];
  } (builtins.readFile ./python/audio-switch.py);

  nawww = pkgs.writeShellScriptBin "nawww" ''
    exec ${pkgs.fish}/bin/fish ${./fish/nawww.fish} "$@"
  '';
  on-lid-close = pkgs.writeShellScriptBin "on-lid-close" ''
    exec ${pkgs.fish}/bin/fish ${./fish/on-lid-close.fish}
  '';
  on-lid-open = pkgs.writeShellScriptBin "on-lid-open" ''
    exec ${pkgs.fish}/bin/fish ${./fish/on-lid-open.fish}
  '';
  toggle-msg-notif = pkgs.writeShellScriptBin "toggle-msg-notif" ''
    exec ${pkgs.fish}/bin/fish ${./fish/toggle-msg-notif.fish}
  '';
  force-input = pkgs.writeShellScriptBin "force-input" ''
    exec ${pkgs.fish}/bin/fish ${./fish/force-input.fish} "$@"
  '';

in
{
  home.packages = [
    ### go
    game-of-life
    langton-ant
    battery-info
    music-info
    mouse-battery

    ### python
    audio-switch

    ### fish
    nawww
    on-lid-close
    on-lid-open
    toggle-msg-notif
    force-input
  ];
}
