{ inputs, ... }:
{
  imports = [ inputs.herdr-app-nix.homeModules.default ];

  programs.herdr-app.enable = true;
}
