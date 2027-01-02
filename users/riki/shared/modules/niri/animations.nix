{ ... }:

let
  shader-duration = 400;
in
{
  wayland.windowManager.niri.settings.animations = {
    slowdown = 0.8;
    window-open = {
      duration-ms = shader-duration;
      curve = "linear";
      custom-shader._props.path = "${./open-window.glsl}";
    };
    window-close = {
      duration-ms = shader-duration;
      curve = "linear";
      custom-shader._props.path = "${./close-window.glsl}";
    };
  };
}
