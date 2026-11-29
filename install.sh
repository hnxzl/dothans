
#!/bin/bash
set -e
D="$(cd "$(dirname "$0")" && pwd)"

PKGS="keyd hyprland kitty fish rofi starship sddm networkmanager zram-generator \
jq imagemagick rsync git wev eza zoxide direnv lazygit brightnessctl hyprpicker \
wl-clipboard cliphist polkit-gnome gnome-keyring pipewire wireplumber pipewire-pulse \
ttf-jetbrains-mono-nerd python"
sudo pacman -S --needed --noconfirm $PKGS

# AUR: butuh yay
if ! command -v yay >/dev/null; then
  git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
  (cd /tmp/yay-bin && makepkg -si --noconfirm)
fi
sudo pacman -S --needed --noconfirm noctalia

# config + script + aset
mkdir -p ~/.config ~/.local/bin ~/Pictures
rsync -a "$D/config/starship.toml" ~/.config/
for d in hypr kitty fish rofi noctalia; do rsync -a "$D/config/$d/" ~/.config/$d/; done
rsync -a "$D/bin/" ~/.local/bin/
chmod +x ~/.local/bin/*.sh
rsync -a "$D/assets/Wallpapers/" ~/Pictures/Wallpapers/
rsync -a "$D/assets/Profiles/" ~/Pictures/Profiles/

# SDDM
sudo rsync -a "$D/system/pixie/" /usr/share/sddm/themes/pixie/
[ -f "$D/system/sddm.conf" ] && sudo cp "$D/system/sddm.conf" /etc/
[ -d "$D/system/sddm.conf.d" ] && sudo rsync -a "$D/system/sddm.conf.d/" /etc/sddm.conf.d/
sudo install -m755 "$D/system/sddm-set-appearance" /usr/local/bin/sddm-set-appearance

# zram + sudo sekali per jam
printf '%s\n' '[zram0]' 'zram-size = ram / 2' 'compression-algorithm = zstd' | sudo tee /etc/systemd/zram-generator.conf >/dev/null
printf '%s\n' 'Defaults timestamp_timeout=60' 'Defaults !tty_tickets' | sudo tee /etc/sudoers.d/99-$USER >/dev/null
sudo chmod 440 /etc/sudoers.d/99-$USER

[ -d "$D/system/keyd" ] && sudo rsync -a "$D/system/keyd/" /etc/keyd/
[ -d "$D/system/keyd" ] && sudo rsync -a "$D/system/keyd/" /etc/keyd/
# service
sudo systemctl enable NetworkManager sddm keyd keyd
chsh -s /usr/bin/fish
echo "Selesai. Reboot, lalu pilih sesi Hyprland di SDDM."

