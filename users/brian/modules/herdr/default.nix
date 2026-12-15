{ ... }:
{
  xdg.configFile."herdr/config.toml".text = ''
    onboarding = false
    [theme]
    name = "terminal"
    auto_switch = false

    [keys]
    prefix = "ctrl+a"

    # kanso-hai
    [theme.custom]
    sidebar_bg    = "#121212"
    active_row_bg = "#36383d"
    selection_bg  = "#26282c"
    panel_bg      = "reset"

    text     = "#c5c9c7"
    subtext0 = "#909398"
    overlay0 = "#909398"
    overlay1 = "#75797f"

    surface0    = "#26282c"
    surface1    = "#36383d"
    surface_dim = "#46484e"

    accent = "#7fb4ca"
    green  = "#8a9a7b"
    blue   = "#7fb4ca"
    red    = "#c4746e"
    yellow = "#c4b28a"
    teal   = "#8ea4a2"
    mauve  = "#a292a3"
    peach  = "#b6927b"

    # One Dark darker
    # [theme.custom]
    # # Structural backgrounds
    # sidebar_bg    = "#181B20"  # bg_d — sits below the panel, sidebar recedes
    # active_row_bg = "#30363F"  # bg2 — current row/tab
    # selection_bg  = "#282C34"  # bg1 — between panel and active row
    # panel_bg      = "reset"    # transparent — shows Ghostty's #1F2329 through
    #
    # # Text
    # text     = "#A0A8B7"  # fg
    # subtext0 = "#7A818E"  # light_grey — inactive tabs, still legible
    # overlay0 = "#7A818E"  # light_grey
    # overlay1 = "#535965"  # grey — comments, disabled
    #
    # # Surfaces (panels, borders)
    # surface0    = "#282C34"  # bg1
    # surface1    = "#30363F"  # bg2
    # surface_dim = "#434A56"  # see note — not a real darker value
    #
    # # Accent + syntax-style tokens
    # accent = "#4FA6ED"  # One Dark blue
    # green  = "#8EBD6B"
    # blue   = "#4FA6ED"
    # red    = "#E55561"
    # yellow = "#E2B86B"
    # teal   = "#48B0BD"
    # mauve  = "#BF68D9"
    # peach  = "#CC9057"  # orange — the amber variant
  '';
}
