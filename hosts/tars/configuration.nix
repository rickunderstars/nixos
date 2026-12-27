{
  pkgs,
  globals,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../shared
  ];

  networking.hostName = globals.hostname;

  boot.kernelParams = [ "amdgpu.dcdebugmask=0x10" ];

  services = {
    xserver.videoDrivers = [ "amdgpu" ];
    power-profiles-daemon.enable = false;
    tlp = {
      enable = true;
      pd.enable = true;
      settings = {
        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_performance";
        START_CHARGE_THRESH_BAT0 = 0;
        STOP_CHARGE_THRESH_BAT0 = 1;
      };
    };
  };

  programs.gamescope = {
    package = pkgs.gamescope;
    args = [
      "-w 1920 -h 1200"
      "-W ${toString globals.primary.width} -H ${toString globals.primary.height}"
      "--mangoapp"
      "-r 150"
      "--fullscreen"
      "--backend wayland"
      "--force-grab-cursor"
      "--rt"
    ];
  };

  system.stateVersion = "24.11";
}
