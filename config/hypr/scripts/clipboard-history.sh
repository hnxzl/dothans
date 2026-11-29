#!/bin/bash
# Clipboard History dengan Image Preview
# Digunakan untuk keybinding: Super + V

# Pastikan cliphist dan wl-clipboard terpasang
if ! command -v cliphist &> /dev/null; then
    notify-send "Error" "cliphist tidak terpasang"
    exit 1
fi

# Pastikan wofi terpasang
if ! command -v wofi &> /dev/null; then
    notify-send "Error" "wofi tidak terpasang"
    exit 1
fi

# Dapatkan riwayat clipboard
HISTORY=$(cliphist list)

if [ -z "$HISTORY" ]; then
    notify-send "Clipboard" "Tidak ada riwayat clipboard"
    exit 0
fi

# Buat temporary file untuk menu
TEMP_DIR=$(mktemp -d)
MENU_FILE="$TEMP_DIR/menu.txt"

# Buat menu dengan indeks (batasi 50 item terakhir)
echo "$HISTORY" | head -50 | nl > "$MENU_FILE"

# Tampilkan pilihan dengan wofi (mode dmenu)
CHOICE=$(cat "$MENU_FILE" | cut -f2- | wofi -d -i -p "Clipboard History" -w 600 -h 400)

if [ -n "$CHOICE" ]; then
    # Dapatkan index yang dipilih
    LINE_NUM=$(grep -n "^$CHOICE" "$MENU_FILE" | head -1 | cut -f1 -d':')

    if [ -n "$LINE_NUM" ]; then
        # Dapatkan konten clipboard
        CLIP_CONTENT=$(echo "$HISTORY" | sed -n "${LINE_NUM}p")

        # Decode dan copy ke clipboard
        cliphist decode "$CLIP_CONTENT" 2>/dev/null | wl-copy

        # Tampilkan notifikasi
        notify-send "Copied" "Item berhasil disalin ke clipboard"
    fi
fi

# Bersihkan
rm -rf "$TEMP_DIR"

exit 0