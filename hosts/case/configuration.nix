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

  fileSystems."/mnt/ssd" = {
    device = "/dev/disk/by-uuid/440bb6bb-09e3-4dd0-a481-b57921a0bf45";
    fsType = "ext4";
    options = [
      "nofail"
      "noatime"
      "nosuid"
      "nodev"
      "x-gvfs-show"
    ];
  };

  fileSystems."/mnt/hdd" = {
    device = "/dev/disk/by-uuid/c45c2cf3-4d92-4961-95e4-6f461a246cbc";
    fsType = "ext4";
    options = [
      "nofail"
      "noatime"
      "nosuid"
      "nodev"
      "x-gvfs-show"
    ];
  };

  systemd.tmpfiles.rules = [
    "z /mnt/ssd 0755 ${globals.user} users -"
    "z /mnt/hdd 0755 ${globals.user} users -"
    "z ${globals.home}/OneDrive 0750 ${globals.user} users -"
  ];

  networking.hostName = globals.hostname;

  # Hardware-specific logic
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    package = pkgs.nvidia_cachyos-bore;
    open = true;
    modesetting.enable = true;
  };

  hardware.openrazer = {
    enable = true;
    keyStatistics = true;
    batteryNotifier = {
      enable = true;
      percentage = 15;
      frequency = 600;
    };
  };

  environment.systemPackages = with pkgs; [
    openrazer-daemon
    polychromatic
    linuxKernel.packages.linux_zen.xone
  ];

  services.jellyfin = {
    enable = true;
    openFirewall = true;
    group = "users";
  };

  systemd.services.jellyfin.unitConfig.RequiresMountsFor = [
    "/mnt/ssd/media"
    "/mnt/hdd/media"
  ];

  users.users.jellyfin.extraGroups = [
    "users"
    "video"
    "render"
  ];

  programs.gamescope = {
    args = [
      "--prefer-output ${globals.primary.name}"
      "-w 1920 -h 1080"
      "-W ${toString globals.primary.width} -H ${toString globals.primary.height}"
      "-r 200"
      "--mangoapp"
      "--fullscreen"
      "--backend wayland"
      "--force-grab-cursor"
      "--rt"
    ];
  };

  time.hardwareClockInLocalTime = true;
  boot.kernelParams = [ "amd_pstate=disable" ];
  services.power-profiles-daemon.enable = true;

  system.stateVersion = "25.05";
}
