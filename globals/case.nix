let
  monitors = [
    {
      name = "DP-2";
      width = 1920;
      height = 1080;
      refresh = "144.001";
      x = 0;
      y = 0;
    }
    {
      name = "HDMI-A-1";
      width = 1920;
      height = 1080;
      refresh = "74.973";
      x = -1920;
      y = 0;
    }
  ];
in
import ./shared.nix
// {
  hostname = "case";
  inherit monitors;
  primary = builtins.head monitors;
}
