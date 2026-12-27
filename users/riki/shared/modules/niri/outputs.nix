{
  globals,
  ...
}:

{
  wayland.windowManager.niri.settings._children = map (m: {
    output = {
      _args = [ m.name ];
      mode = "${toString m.width}x${toString m.height}@${m.refresh}";
      position._props = {
        inherit (m) x y;
      };
      hot-corners.off = { };
    }
    // (if m == globals.primary then { focus-at-startup = { }; } else { });
  }) globals.monitors;
}
