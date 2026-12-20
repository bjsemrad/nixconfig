{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

{
  networking.hostName = "odin";

  imports = with inputs.self.nixosModules; [
    ./hardware-configuration.nix
    ./kernel.nix
    ./power-management.nix
    # Temporary ./ups.nix

    services-firmware
    # desktop-gnome
    desktop-greetd
    desktop-hyprland
    desktop-niri
    desktop-mangowc
    desktop-umbriel
    services-tailscale
    services-network
    services-sound
    services-displayserver
    services-printing
    services-envfs
    services-disks
    services-smartd
    services-openrgb
    common-nixsettings
    common-alacritty
    common-locale
    common-fonts
    common-graphics
    common-packages
    common-bluetooth

    programs-steam
    programs-localsend

    keyboard-qmk
    virt-podman
    programs-nix-ld
    programs-appimage
  ];

  # Bootloader.
  boot = {
    binfmt.emulatedSystems = [
      "aarch64-linux"
      "armv7l-linux"
      "armv6l-linux"
      "riscv64-linux"
    ];
    loader = {
      # Replaced by lanzaboote for Secure Boot.
      systemd-boot.enable = lib.mkForce false;
      efi.canTouchEfiVariables = true;
    };
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
  };

  # boot.loader.systemd-boot.enable = true;
  # boot.loader.efi.canTouchEfiVariables = true;

  services.ollama = {
    enable = true;
    host = "[::]";
    package = pkgs.ollama-rocm;
    # acceleration = "rocm";
    # rocmOverrideGfx = "10.3.0";
    environmentVariables = {
      HSA_OVERRIDE_GFX_VERSION = "10.3.0";
      HCC_AMDGPU_TARGET = "gfx1030";
    };
    # package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.ollama;
  };

  # services.open-webui = {
  #   enable = true;
  #   openFirewall = true;
  #   port = 11435;
  #   host = "0.0.0.0";
  #   environment = {
  #     ANONYMIZED_TELEMETRY = "False";
  #     DO_NOT_TRACK = "True";
  #     SCARF_NO_ANALYTICS = "True";
  #     OLLAMA_API_BASE_URL = "http://127.0.0.1:11434/api";
  #     OLLAMA_BASE_URL = "http://127.0.0.1:11434";
  #   };
  # };

  sops.defaultSopsFile = ../../secrets.yaml;
  sops.age.keyFile = "/var/lib/sops-nix/key.txt";
  sops.secrets."home-assistant-token" = {
    owner = "brian";
  };
  # GitHub token for nix, so flake fetches from github.com are authenticated
  # instead of rate limited.
  sops.secrets.github_token = {
    owner = "brian";
  };
  sops.templates."nix-access-tokens.conf" = {
    owner = "brian";
    content = "access-tokens = github.com=${config.sops.placeholder.github_token}";
  };
  nix.extraOptions = "!include ${config.sops.templates."nix-access-tokens.conf".path}";

  networking = {
    interfaces = {
      enp6s0 = {
        wakeOnLan.enable = true;
      };
    };
    firewall = {
      allowedUDPPorts = [ 9 ];
      allowedTCPPorts = [
        22
        11434
      ];
    };
  };

  # Enable the OpenSSH daemon.
  security.pam.sshAgentAuth.enable = true;
  services.openssh.enable = true;

  users.users.brian = {
    isNormalUser = true;
    description = "Brian Semrad";
    extraGroups = [
      "networkmanager"
      "wheel"
      "storage"
      "dialout"
      "podman"
      "docker"
      "cdrom"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [ ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINxG6NiEQZOEJiqpEDXg/eERqe71XNqnNLlI7VaOGqch bjsemrad@gmail.com"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICBlihWxnAF0W+cuKqpQbN1yOY0bABNhQx7qb1sp83Z1 bjsemrad@gmail.com"
    ];

  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hmbackup2";
    users = import "${inputs.self}/users";
    extraSpecialArgs = { inherit inputs; };
  };

  # Set your time zone.
  time.timeZone = "America/Chicago";

  environment.systemPackages = with pkgs; [
    nut
    sbctl
    makemkv
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
