#!/usr/bin/env bash
# logout: exits the running compositor
#
# Detects the compositor by its own socket variables first, then XDG_CURRENT_DESKTOP: Hyprland
# keeps whatever XDG_CURRENT_DESKTOP it inherited, so that alone can name the wrong one.

set -euo pipefail

desktop="${XDG_CURRENT_DESKTOP:-}"
if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
  desktop=Hyprland
elif [ -n "${NIRI_SOCKET:-}" ]; then
  desktop=niri
elif [ -n "${MANGO_INSTANCE_SIGNATURE:-}" ]; then
  desktop=mango
elif [ -n "${UMBRIEL_SOCKET:-}" ]; then
  desktop=umbriel
fi

case "$desktop" in
  *Hyprland*|*hyprland*)
    echo "Logging out of Hyprland..."
    hyprctl dispatch 'hl.dsp.exit()'
    ;;
  *Niri*|*niri*)
    echo "Logging out of Niri..."
    niri msg action quit
    ;;
  *Mango*|*mango*)
    echo "Logging out of MangoWC..."
    mmsg dispatch quit
    ;;
  *Umbriel*|*umbriel*)
    echo "Logging out of Umbriel..."
    umbriel msg session-quit skip-confirmation
    ;;
  *)
    echo "Unknown or unsupported desktop: ${XDG_CURRENT_DESKTOP:-<unset>}"
    exit 1
    ;;
esac
