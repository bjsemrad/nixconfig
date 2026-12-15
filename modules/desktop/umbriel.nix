{
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel.enable = true;

  services.blueman.enable = true;
  programs.thunar.enable = true;

  security.polkit.enable = true;

  security.pam.services.hyprlock = { };
  environment.systemPackages = with pkgs; [
    wf-recorder
    wl-clipboard
    brightnessctl
    wlogout
    pavucontrol
    pamixer
    cliphist
    xdg-desktop-portal-gtk
    grim
    slurp
    gojq
    adw-gtk3
    glib
    gnome-firmware
  ];
}
