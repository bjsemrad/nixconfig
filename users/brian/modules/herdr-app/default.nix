{ inputs, ... }:
{
  imports = [ inputs.herdr-app-nix.homeModules.default ];

  programs.herdr-app.enable = true;

  # Theme files only; settings.json stays app-managed (pick the theme in Settings).
  xdg.configFile."herdr-app/themes/kanso-hai.json".source = ./kanso-hai.json;
}
