#!/usr/bin/env python3

import re, os, subprocess
subprocess.run([os.path.expanduser("~/.local/bin/rofi-colors.sh")])
base = os.path.expanduser("~/.config/hypr")

kb = {}
for l in open(base + "/variables.lua"):
    m = re.match(r'\s*(kb\w+)\s*=\s*(.*)', l)
    if m: kb[m[1]] = re.findall(r'"([^"]*)"', m[2])

GROUPS = [
 ("Aplikasi", [
  ("kbTerminal", "Terminal"), ("kbBrowser", "Browser"), ("kbEditor", "Editor"),
  ("kbFileExplorer", "File manager"), ("kbAudioSettings", "Pengaturan audio")]),
 ("Noctalia", [
  ("kbLauncher", "Launcher aplikasi"), ("kbShowSidebar", "Control center"),
  ("kbShowPanels", "Pengaturan Noctalia"), ("kbSession", "Menu power / logout"),
  ("kbLock", "Kunci layar"), ("kbClearNotifs", "Panel notifikasi"),
  ("kbClipboard", "Riwayat clipboard"), ("kbClipboardDel", "Hapus item clipboard"),
  ("kbEmoji", "Pemilih emoji")]),
 ("Jendela", [
  ("kbCloseWindow", "Tutup jendela"), ("kbToggleWindowFloating", "Floating on/off"),
  ("kbWindowFullscreen", "Fullscreen"), ("kbWindowBorderedFullscreen", "Maximize"),
  ("kbPinWindow", "Pin jendela"), ("kbCenterWindow", "Tengahkan jendela"),
  ("kbNormalizeWindow", "Ukuran normal"), ("kbWindowPip", "Mode picture-in-picture"),
  ("kbMoveWindow", "Geser jendela (tahan + mouse)"), ("kbResizeWindow", "Ubah ukuran (tahan + mouse)"),
  ("kbWindowDecreaseWidth", "Perkecil lebar"), ("kbWindowIncreaseWidth", "Perbesar lebar"),
  ("kbWindowDecreaseHeight", "Perkecil tinggi"), ("kbWindowIncreaseHeight", "Perbesar tinggi"),
  ("kbWindowCycleNext", "Jendela berikutnya"), ("kbWindowCyclePrev", "Jendela sebelumnya")]),
 ("Grup jendela (tab)", [
  ("kbToggleGroup", "Buat / lepas grup"), ("kbUngroup", "Keluarkan dari grup"),
  ("kbGroupLockActive", "Kunci grup"), ("kbWindowGroupCycleNext", "Tab grup berikutnya"),
  ("kbWindowGroupCyclePrev", "Tab grup sebelumnya")]),
 ("Workspace", [
  ("kbNextWs", "Workspace berikutnya"), ("kbPrevWs", "Workspace sebelumnya"),
  ("kbMoveWinToWsNext", "Kirim jendela ke workspace berikutnya"),
  ("kbMoveWinToWsPrev", "Kirim jendela ke workspace sebelumnya"),
  ("kbMoveWinToWsSpecial", "Kirim jendela ke special workspace"),
  ("kbMoveWinFromWsSpecial", "Kembalikan dari special workspace"),
  ("kbSpecialWs", "Special workspace (scratchpad)"), ("kbSystemMonitorWs", "System monitor"),
  ("kbMusicWs", "Musik"), ("kbCommunicationWs", "Komunikasi"), ("kbTodoWs", "Todo")]),
 ("Screenshot & utilitas", [
  ("kbScreenshot", "Screenshot area"), ("kbScreenshotFreeze", "Screenshot area (freeze)"),
  ("kbScreenshotRegion", "Screenshot area"), ("kbColorPicker", "Color picker")]),
]
EXTRA = [
 ("Khusus", [
  ("Super+Alt+T", "Menu Appearance (wallpaper, lockscreen, SDDM, foto)"),
  ("Super+/", "Cheatsheet ini"),
  ("Ctrl+Super+Alt+R", "Restart Noctalia"), ("Ctrl+Super+Shift+R", "Matikan Noctalia")]),
 ("Workspace angka", [
  ("Super+1..0", "Pindah ke workspace 1-10"), ("Super+Alt+1..0", "Kirim jendela ke workspace 1-10"),
  ("Super+Shift+1..0", "Kirim jendela diam-diam"), ("Super+Panah", "Fokus jendela arah panah"),
  ("Super+Shift+Panah", "Pindahkan jendela arah panah")]),
 ("Perangkat", [("Brightness keys", "Kecerahan layar +/- 5%")]),
]
NAMES = {"SUPER":"Super","CTRL":"Ctrl","ALT":"Alt","SHIFT":"Shift","Minus":"-","Equal":"=",
 "Backslash":"\\","Comma":",","Space":"Space","Page_Up":"PgUp","Page_Down":"PgDn",
 "mouse_down":"Scroll↓","mouse_up":"Scroll↑","Escape":"Esc"}
def pk(k):
    return "+".join(NAMES.get(p.strip(), p.strip()) for p in k.split("+")) if "+" in k else NAMES.get(k, k)

out = []
for title, items in GROUPS:
    rows = []
    for var, desc in items:
        if var in kb and kb[var]:
            rows.append(f"  {' / '.join(pk(k) for k in kb[var][:2]):<38} {desc}")
    if rows: out += [f"━━ {title} ━━"] + rows + [""]
for title, items in EXTRA:
    out += [f"━━ {title} ━━"] + [f"  {k:<38} {d}" for k, d in items] + [""]

subprocess.run(["rofi", "-theme", os.path.expanduser("~/.config/rofi/glass.rasi"),
    "-dmenu", "-i", "-p", "Keybinds", "-theme-str",
    "window {width: 760px;} listview {lines: 22;}"], input="\n".join(out), text=True)
