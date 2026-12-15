{
  description = "NixOS Configuration";
  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-26.11";
    };

    nixpkgs-unstable = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    nixos-hardware = {
      url = "github:nixos/nixos-hardware";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      type = "git";
      url = "https://github.com/hyprwm/Hyprland";
      submodules = true;
      ref = "refs/tags/v0.57.2";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland-systeminfo = {
      type = "git";
      url = "https://github.com/hyprwm/hyprsysteminfo";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprpaper = {
      url = "github:hyprwm/hyprpaper/v0.8.4";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprlock = {
      url = "github:hyprwm/hyprlock/v0.9.6";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hypridle = {
      url = "github:hyprwm/hypridle/v0.1.8";
    };

    # hyprlauncher = {
    #   url = "github:hyprwm/hyprlauncher";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    hyprpwcenter = {
      type = "git";
      url = "https://github.com/hyprwm/hyprpwcenter";
      ref = "refs/tags/v0.1.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    alacritty-theme = {
      url = "github:alexghr/alacritty-theme.nix"; # /2cd654fa494fc8ecb226ca1e7c5f91cf1cebbba9";
    };

    waybar = {
      type = "git";
      url = "https://github.com/Alexays/Waybar";
      ref = "refs/tags/0.14.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      type = "git";
      url = "https://github.com/YaLTeR/niri";
      ref = "refs/tags/v26.04";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mangowm = {
      type = "git";
      url = "https://github.com/mangowm/mango";
      ref = "refs/tags/0.18.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel = {
      type = "git";
      url = "https://github.com/noctalia-dev/umbriel";
      ref = "refs/tags/v1.1.0";
    };

    luciole = {
      type = "git";
      url = "https://github.com/noctalia-dev/luciole";
      ref = "refs/tags/v1.2.0";
    };

    quickshell = {
      type = "git";
      url = "https://github.com/quickshell-mirror/quickshell";
      ref = "refs/tags/v0.3.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    tailscale = {
      type = "git";
      url = "https://github.com/tailscale/tailscale";
      ref = "refs/tags/v1.106.4";
    };

    ghostty = {
      type = "git";
      url = "https://github.com/ghostty-org/ghostty";
      ref = "refs/tags/v1.4.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    epochshell = {
      type = "git";
      url = "https://github.com/bjsemrad/epochshell";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.quickshell.follows = "quickshell";
    };

    herdr = {
      url = "github:herdrdev/herdr/v0.9.5";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    herdr-app-nix = {
      url = "github:bjsemrad/herdr-app-nix";
    };

    matugen = {
      url = "github:InioX/matugen?ref=v2.4.1";
    };
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };

    opencode = {
      type = "git";
      url = "https://github.com/anomalyco/opencode";
      ref = "refs/tags/v1.18.16";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    pi = {
      url = "github:lukasl-dev/pi.nix";
    };

    # Channels DVR metadata for Pinchflat downloads (hosts/loki/youtub3r.nix). Plain
    # source: scan.rb is run directly by a systemd timer.
    youtub3r = {
      url = "github:maddox/youtub3r";
      flake = false;
    };

    sops-nix.url = "github:Mic92/sops-nix";

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Official flake + NixOS module (Tier 2 upstream: main can break, so pin a tag).
    hermes-agent = {
      url = "github:NousResearch/hermes-agent/v1.0.3";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # rex.url = "https://pkgs.superlogical.com/rex/nix/snapshot.tar.gz";
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixos-hardware,
      sops-nix,
      hermes-agent,
      disko,
      ...
    }@inputs:
    let
      lib = nixpkgs.lib;
    in
    {
      nixosModules = import ./modules { lib = nixpkgs.lib; };
      # Bootable image for the Pi (same system as nixosConfigurations.pi). Build on
      # thor (aarch64 via binfmt) and flash the .img to the USB drive:
      #   nix build .#images.pi
      #   sudo dd if=result/sd-image/nixos-image-sd-card-*.img of=/dev/sdX bs=4M status=progress conv=fsync
      images.pi =
        (self.nixosConfigurations.pi.extendModules {
          modules = [
            "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
            # The generic image enables ZFS; the Pi doesn't use it.
            {
              boot.supportedFilesystems.zfs = nixpkgs.lib.mkForce false;
              # Plain .img (no zstd) so it can be flashed/mounted directly.
              sdImage.compressImage = false;
            }
          ];
        }).config.system.build.sdImage;
      nixosConfigurations = {
        thor = lib.nixosSystem {
          system = "x86_64-linux"; # explicitly set # Framework
          modules = [
            ./hosts/thor/configuration.nix
            home-manager.nixosModules.home-manager
            nixos-hardware.nixosModules.framework-12th-gen-intel
            sops-nix.nixosModules.sops
          ];
          specialArgs = { inherit inputs; };
        };
        odin = lib.nixosSystem {
          system = "x86_64-linux"; # explicitly set # Desktop
          modules = [
            ./hosts/odin/configuration.nix
            home-manager.nixosModules.home-manager
            nixos-hardware.nixosModules.common-cpu-amd
            nixos-hardware.nixosModules.common-hidpi
            nixos-hardware.nixosModules.common-pc-ssd
            sops-nix.nixosModules.sops
            inputs.lanzaboote.nixosModules.lanzaboote
          ];
          specialArgs = { inherit inputs; };
        };
        baldr = lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/baldr/configuration.nix
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
          ];
          specialArgs = { inherit inputs; };
        };
        loki = lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/loki/configuration.nix
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            hermes-agent.nixosModules.default
          ];
          specialArgs = { inherit inputs; };
        };
        semradpi = lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            ./hosts/semradpi/configuration.nix
          ];
          specialArgs = { inherit inputs; };
        };
        pi = lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            ./hosts/pi/configuration.nix
          ];
          specialArgs = { inherit inputs; };
        };
        mimir = lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            disko.nixosModules.disko
            sops-nix.nixosModules.sops
            ./hosts/mimir/configuration.nix
          ];
          specialArgs = { inherit inputs; };
        };
      };
    };
}
