{
  globals,
  ...
}:

{
  programs.ssh = {
    enableDefaultConfig = false;

    settings = {
      "*" = {
        SendEnv = "LANG LC_*";
        HashKnownHosts = true;
      };

      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };

      "codeberg.org" = {
        HostName = "codeberg.org";
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };

      "tars" = {
        HostName = "tars.local";
        User = globals.user;
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };

      "case" = {
        HostName = "case.local";
        User = globals.user;
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };
    };
  };

}
