{ inputs, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole.enable = true;

  xdg.configFile."luciole/colors.toml".text = ''
    [colors]
    primary = "#7fb4ca"
    on_primary = "#121212"
    primary_container = "#3f5a65"
    on_primary_container = "#d5e7ef"

    secondary = "#909398"
    on_secondary = "#121212"
    secondary_container = "#36383d"
    on_secondary_container = "#c5c9c7"

    tertiary = "#a292a3"
    on_tertiary = "#121212"
    tertiary_container = "#4a424b"
    on_tertiary_container = "#e3dbe3"

    error = "#c4746e"
    on_error = "#121212"
    error_container = "#5a3431"
    on_error_container = "#f0d0cd"

    surface = "#121212"
    surface_container_low = "#212226"
    surface_container = "#26282c"
    surface_container_high = "#36383d"
    surface_container_highest = "#5c6066"
    on_surface = "#c5c9c7"
    on_surface_variant = "#909398"

    outline_variant = "#36383d"
    hover = "#3f5a65"
    on_hover = "#e6eaea"
    shadow = "#000000"
    scrim = "#000000"
  '';
}
