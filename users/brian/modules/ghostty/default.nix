{ inputs, pkgs, ... }:
{
  home.packages = [
    # pkgs.ghostty
    inputs.ghostty.packages.x86_64-linux.default
  ];

  home.file = {
    ".config/ghostty/config".source = ./config;
    ".config/ghostty/themes/onedark-darker".source = ./onedark-darker;
    ".config/ghostty/themes/onedark-warmer".source = ./onedark-warmer;
    ".config/ghostty/themes/onedark".source = ./onedark;
    ".config/ghostty/themes/matteblack".source = ./matteblack;
    ".config/ghostty/themes/kanso-zen".source = ./kanso-zen;
    ".config/ghostty/themes/kanso-ink".source = ./kanso-ink;
    ".config/ghostty/themes/kanso-hai".source = ./kanso-hai;
    ".config/ghostty/themes/graphite".source = ./graphite;

  };
}
