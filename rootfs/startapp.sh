#!/bin/sh
set -eu

# Xvnc has no GPU, so keep WebKitGTK off its DMA-BUF renderer
export WEBKIT_DISABLE_DMABUF_RENDERER=1
cd /config

# The keyring holds the Steam session. --replace takes over from the one left by an app restart
echo "" | gnome-keyring-daemon --replace --unlock --components=secrets >/dev/null

# There's no tray to bring back a window closed to it, so keep a "Show window" button under the
# app window
GTK_THEME=Adwaita:dark yad --class=SgiRestore --borders=$(((DISPLAY_HEIGHT - 120) / 2)) \
  --text="Steam Game Idler is running in the background" --text-align=center \
  --button='Show window:sgi-show-window' --buttons-layout=center --no-escape &
trap 'kill $!' EXIT
# The app window has to map after the button to stack above it
timeout 10 xdotool search --sync --onlyvisible --class SgiRestore >/dev/null || true

"/usr/bin/Steam Game Idler"
