#!/bin/bash
/home/hnxzl/.local/bin/rofi-colors.sh
WP=/home/hnxzl/Pictures/Wallpapers
PF=/home/hnxzl/Pictures/Profiles
R="rofi -theme /home/hnxzl/.config/rofi/glass.rasi"
THEME='listview {columns: 4; lines: 3;} element {orientation: vertical;} element-icon {size: 9em;} window {width: 60%;}'

pick() {
  sel=$(
    for f in "$1"/*.{png,jpg,jpeg,webp}; do
      [ -s "$f" ] && printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f"
    done | $R -dmenu -i -show-icons -p "$2" -theme-str "$THEME"
  )
  [ -n "$sel" ] && echo "$1/$sel"
}

mode=$(printf '%s\n' "wallpaper + warna" "lockscreen (gambar sendiri)" "lockscreen (ikut desktop)" "login SDDM (wallpaper)" "foto profil" "sync semua (wallpaper + login)" | $R -dmenu -i -p "Appearance")

case "$mode" in
  wallpaper*)
    img=$(pick "$WP" "Wallpaper") && { noctalia msg wallpaper-set "$img"; noctalia msg templates-apply; } ;;
  "lockscreen (gambar"*)
    img=$(pick "$WP" "Lockscreen") && noctalia msg config-set lockscreen.wallpaper "\"$img\"" ;;
  "lockscreen (ikut"*)
    noctalia msg config-set lockscreen.wallpaper '""' ;;
  login*)
    img=$(pick "$WP" "Login SDDM") && pkexec /usr/local/bin/sddm-set-appearance wallpaper "$img" ;;
  foto*)
    img=$(pick "$PF" "Foto profil") && pkexec /usr/local/bin/sddm-set-appearance face "$img" ;;
  sync*)
    img=$(pick "$WP" "Sync semua") && {
      noctalia msg wallpaper-set "$img"; noctalia msg templates-apply
      pkexec /usr/local/bin/sddm-set-appearance wallpaper "$img"
    } ;;
esac
