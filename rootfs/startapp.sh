#!/bin/sh
set -eu

# The keyring holds the Steam session, so it needs a bus and an unlocked secrets daemon
[ -n "${SGI_SESSION:-}" ] || SGI_SESSION=1 exec dbus-run-session -- "$0"

export HOME=/config
# Xvnc has no GPU, so keep WebKitGTK off its DMA-BUF renderer
export WEBKIT_DISABLE_DMABUF_RENDERER=1
cd /config

echo "" | gnome-keyring-daemon --unlock --components=secrets >/dev/null

# There's no tray to bring back a window closed to it, so keep a "Show window" button under the
# app window
GTK_THEME=Adwaita:dark yad --class=SgiRestore --borders=$(((DISPLAY_HEIGHT - 120) / 2)) \
  --text="Steam Game Idler is running in the background" --text-align=center \
  --button='Show window:sgi-show-window' --buttons-layout=center --no-escape &
trap 'kill $!' EXIT

"/usr/bin/Steam Game Idler"
