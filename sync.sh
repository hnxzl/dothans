#!/bin/bash
set -e
D="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$D"/config "$D"/bin "$D"/system "$D"/assets
rm -rf "$D"/config/waybar "$D"/config/swaync "$D"/config/wlogout

for d in hypr kitty fish rofi noctalia; do
  rsync -a --delete \
    --exclude '*.bak*' --exclude 'backup-*' --exclude '*.pre-*' \
    --exclude 'fish_variables' --exclude '*.log' \
    ~/.config/$d/ "$D/config/$d/"
done
cp ~/.config/starship.toml "$D/config/"

cp ~/.local/bin/{appearance-menu.sh,cheatsheet-keybinds.sh,rofi-colors.sh} "$D/bin/"
cp /usr/local/bin/sddm-set-appearance "$D/system/"

# tema SDDM + konfigurasinya
sudo rsync -a --exclude .git /usr/share/sddm/themes/pixie/ "$D/system/pixie/"
sudo chown -R "$USER": "$D/system/pixie"
[ -f /etc/sddm.conf ] && sudo cp /etc/sddm.conf "$D/system/" && sudo chown "$USER": "$D/system/sddm.conf"
[ -d /etc/sddm.conf.d ] && sudo rsync -a /etc/sddm.conf.d/ "$D/system/sddm.conf.d/" && sudo chown -R "$USER": "$D/system/sddm.conf.d"

rsync -a ~/Pictures/Wallpapers/ "$D/assets/Wallpapers/"
rsync -a ~/Pictures/Profiles/ "$D/assets/Profiles/"

sudo rsync -a /etc/keyd/ "$D/system/keyd/" && sudo chown -R "$USER": "$D/system/keyd"
sudo rsync -a /etc/keyd/ "$D/system/keyd/" && sudo chown -R "$USER": "$D/system/keyd"
# daftar lengkap sebagai referensi (bukan untuk diinstal mentah)
pacman -Qqen > "$D/pkglist-native.txt"
pacman -Qqem > "$D/pkglist-aur.txt"
echo "sync selesai"
