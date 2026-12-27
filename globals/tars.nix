import ./shared.nix

// {
  hostname = "tars";
  terminal = "kitty";
  monitors = [
    {
      name = "eDP-1";
      width = 2880;
      height = 1800;
      refresh = "120.001";
      x = 1920;
      y = 0;
    }
  ];
}
