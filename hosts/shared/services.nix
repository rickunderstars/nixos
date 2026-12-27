{
  pkgs,
  lib,
  globals,
  ...
}:

{
  systemd.packages = [ pkgs.swayosd ];
  systemd.services.swayosd-libinput-backend.wantedBy = [ "graphical.target" ];
  services.dbus.packages = [ pkgs.swayosd ];

  services = {
    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    mullvad-vpn = {
      enable = true;
      gui.enable = true;
    };
    locate = {
      enable = true;
      interval = "22:00";
    };
    logind.settings.Login = {
      HandlePowerKey = "ignore";
      HandleLidSwitch = "ignore";
      HandleLidSwitchExternalPower = "ignore";
      HandleLidSwitchDocked = "ignore";
    };
    gvfs.enable = true;
    udisks2.enable = true;
    gnome = {
      gnome-keyring.enable = true;
      gnome-settings-daemon.enable = true;
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    navidrome = {
      enable = true;
      openFirewall = true;
      settings = {
        MusicFolder = "${globals.home}/OneDrive/media/music";
        Address = "0.0.0.0";
        EnableSharing = true;
        LyricsPriority = ".ttml,.yaml,.yml,.elrc,.srt,lyrics-plugin,embedded,.lrc,.txt";
      };
      # TODO: look how plugins work
      # withPlugins
      #  audiomuseai
      #  apple-music
      #  listenbrainz-daily-playlist

    };
    fwupd.enable = true;
    printing.enable = true;
    tumbler.enable = true;
  };
  systemd.services.navidrome.serviceConfig = {
    ProtectHome = lib.mkForce "read-only";
    BindReadOnlyPaths = [ "${globals.home}/OneDrive/media/music" ];
  };
}
