{ config, pkgs, ... }:
let
  domain = "forgejo.semrad.net"; # web, via nginx
  sshDomain = "git.semrad.net"; # points straight at this VM
  nginxIp = "10.0.10.6"; # your nginx box
in
{
  networking.hostName = "mimir";
  services.qemuGuest.enable = true;

  services.forgejo = {
    enable = true;
    package = pkgs.forgejo-lts; # must be >= your TrueNAS version (see migration)
    user = "git";
    group = "git";
    database.type = "sqlite3";
    lfs.enable = true;
    dump = {
      enable = true;
      interval = "daily";
    };

    settings = {
      server = {
        DOMAIN = domain;
        ROOT_URL = "https://${domain}/";
        HTTP_ADDR = "0.0.0.0";
        HTTP_PORT = 3000;
        SSH_DOMAIN = sshDomain;
        SSH_PORT = 22;
      };
      security.REVERSE_PROXY_TRUSTED_PROXIES = nginxIp;
      service.DISABLE_REGISTRATION = true;
      session.COOKIE_SECURE = true;
    };
  };

  # The git user gets SSH through the host's sshd. Forgejo writes authorized_keys
  # with forced commands, so these keys can only run git operations, not a shell.
  users.users.git = {
    isSystemUser = true;
    group = "git";
    home = config.services.forgejo.stateDir;
    useDefaultShell = true;
  };
  users.groups.git = { };

  networking.nftables.enable = true;
  networking.firewall = {
    allowedTCPPorts = [ 22 ];
    extraInputRules = "ip saddr ${nginxIp} tcp dport 3000 accept"; # only nginx reaches the web port
  };
}
