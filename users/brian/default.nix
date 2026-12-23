{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./modules/alacritty
    ./modules/kitty
    ./modules/firefox
    ./modules/git
    ./modules/hyprland
    ./modules/niri
    ./modules/mango
    ./modules/umbriel
    ./modules/luciole
    ./modules/herdr
    ./modules/herdr-app
    ./modules/java
    ./modules/gradle
    ./modules/neovim
    ./modules/shell
    ./modules/starship
    ./modules/tmux
    ./modules/openrgb
    ./modules/atuin
    ./modules/kitty
    ./modules/yazi
    ./modules/helix
    ./modules/ghostty
    ./modules/zoxide
    ./modules/vial
    ./modules/tailscale
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    ./modules/flatpak
    ./modules/webapps
    ./modules/wmscripts
    ./modules/xdg
    ./modules/epochshell
    ./modules/pi
    # ./modules/rex
  ];

  home = {
    username = "brian";
    homeDirectory = "/home/brian";
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      OZONE_PLATFORM = "wayland";
      XDG_SESSION_TYPE = "wayland";
    };

    packages =
      with pkgs;
      [
        bitwarden-desktop
        bitwarden-cli
        sops
        nautilus
        pinentry-qt
        wtype
        rustup
        cargo-watch
        ffmpeg-full
        libheif
        pinta
        zig
        nodejs_24
        gcc
        clang-tools
        bear
        cmake
        lldb
        kotlin
        kora-icon-theme
        vial
        via
        qmk
        qmk-udev-rules
        fastfetch
        discord
        gnumake
        quickemu
        python3
        exercism
        vlc
        httpie
        fzf
        yubikey-manager
        backblaze-b2
        #Failed to download try again later mblock-mlink
        gimp
        nixd
        docker-compose
        pciutils
        slides
        file
        lm_sensors
        dig
        lazygit
        btop
        fd
        gnome-disk-utility
        podman-tui
        kubectl
        cosign
        devpod
        devpod-desktop
        jq
        proton-vpn
        loupe
        iperf3
        ethtool
        kdePackages.kdialog
        kdePackages.qt5compat
        kdePackages.qtbase
        kdePackages.qtdeclarative
        kdePackages.qtimageformats
        kdePackages.qtmultimedia
        kdePackages.qtpositioning
        kdePackages.qtquicktimeline
        kdePackages.qtsensors
        kdePackages.qtsvg
        kdePackages.qttools
        kdePackages.qttranslations
        kdePackages.qtvirtualkeyboard
        kdePackages.qtwayland
        kdePackages.syntax-highlighting
        system-config-printer

        wakeonlan
        trayscale
        wayfreeze
        inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.herdr

        satty
        mpv
        zathura
      ]
      ++ [
        pkgs.unstable.temporal-cli
        pkgs.unstable.go
        pkgs.unstable.claude-code
        pkgs.unstable.codex
        pkgs.unstable.zed-editor
        inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.quickshell
        inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default
        # inputs.codex.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

    sessionVariables = {
      # EDITOR = "emacs";
    };
    # This value determines the Home Manager release that your configuration is
    # compatible with. This helps avoid breakage when a new Home Manager release
    # introduces backwards incompatible changes.
    #
    # You should not change this value, even if you update Home Manager. If you do
    # want to update the value, then make sure to first check the Home Manager
    # release notes.
    stateVersion = "26.05"; # Please read the comment before changing.
  };

  # environment.
  programs.direnv = {
    enable = true;
    enableNushellIntegration = true;
    enableZshIntegration = true;
  };

  #CONFIRM  programs.home-manager.enable = true;

}
