{
  globals,
  ...
}:

{
  xdg.mimeApps = {
    defaultApplications = {
      "inode/directory" = [ globals.fileManagerDesktop ];
      "image/jpeg" = [ "imv-dir.desktop" ];
      "image/png" = [ "imv-dir.desktop" ];
      "image/apng" = [ "mpv.desktop" ];
      "image/gif" = [ "imv-dir.desktop" ];
      "image/bmp" = [ "imv-dir.desktop" ];
      "image/webp" = [ "imv-dir.desktop" ];
      "image/tiff" = [ "imv-dir.desktop" ];
      "image/svg+xml" = [ "imv-dir.desktop" ];
      "image/heif" = [ "imv-dir.desktop" ];
      "image/heic" = [ "imv-dir.desktop" ];
      "image/avif" = [ "imv-dir.desktop" ];
      "video/x-matroska" = [ "mpv.desktop" ];
      "video/mp4" = [ "mpv.desktop" ];
      "audio/mpeg" = [ "mpv.desktop" ];
      "audio/ogg" = [ "mpv.desktop" ];
      "audio/flac" = [ "mpv.desktop" ];
      "audio/wav" = [ "mpv.desktop" ];
      "audio/aac" = [ "mpv.desktop" ];
      "audio/opus" = [ "mpv.desktop" ];
      "audio/x-m4a" = [ "mpv.desktop" ];
      "audio/x-musepack" = [ "mpv.desktop" ];
      "text/plain" = [ "codium-new-window.desktop" ];
      "text/x-go" = [ "codium-new-window.desktop" ];
      "text/x-csrc" = [ "codium-new-window.desktop" ];
      "text/x-chdr" = [ "codium-new-window.desktop" ];
      "text/x-c++src" = [ "codium-new-window.desktop" ];
      "text/x-java-source" = [ "codium-new-window.desktop" ];
      "text/x-python" = [ "codium-new-window.desktop" ];
      "text/rust" = [ "codium-new-window.desktop" ];
      "text/markdown" = [ "codium-new-window.desktop" ];
      "application/json" = [ "codium-new-window.desktop" ];
      "application/yaml" = [ "codium-new-window.desktop" ];
      "application/toml" = [ "codium-new-window.desktop" ];
      "application/xml" = [ "codium-new-window.desktop" ];
      "text/x-shellscript" = [ "codium-new-window.desktop" ];
      "text/css" = [ "codium-new-window.desktop" ];
      "application/javascript" = [ "codium-new-window.desktop" ];
      "text/html" = [ "${globals.browser}.desktop" ];
      "application/xhtml+xml" = [ "${globals.browser}.desktop" ];
      "x-scheme-handler/http" = [ "${globals.browser}.desktop" ];
      "x-scheme-handler/https" = [ "${globals.browser}.desktop" ];
      "x-scheme-handler/about" = [ "${globals.browser}.desktop" ];
      "x-scheme-handler/unknown" = [ "${globals.browser}.desktop" ];
      "x-scheme-handler/mailto" = [ "proton-mail.desktop" ];
      "text/calendar" = [ "proton-mail.desktop" ];
      "x-scheme-handler/webcal" = [ "proton-mail.desktop" ];
      "text/x-arduino" = [ "arduino-arduinoide.desktop" ];
      "application/pdf" = [ "zen-new-window.desktop" ];
      "model/stl" = [ "f3d.desktop" ];
      "model/obj" = [ "f3d.desktop" ];
      "model/ply" = [ "f3d.desktop" ];
      "application/x-blender" = [ "blender.desktop" ];
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [
        "onlyoffice-desktopeditors.desktop"
      ];
      "application/msword" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.text" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = [
        "onlyoffice-desktopeditors.desktop"
      ];
      "application/vnd.ms-excel" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.spreadsheet" = [ "onlyoffice-desktopeditors.desktop" ];
      "text/csv" = [ "codium-new-window.desktop" ];
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = [
        "onlyoffice-desktopeditors.desktop"
      ];
      "application/vnd.ms-powerpoint" = [ "onlyoffice-desktopeditors.desktop" ];
      "application/vnd.oasis.opendocument.presentation" = [ "onlyoffice-desktopeditors.desktop" ];
    };
  };
}
