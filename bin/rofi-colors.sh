#!/bin/bash

#!/bin/bash
f=/home/hnxzl/.config/hypr/noctalia.lua
get() { grep -oP "local $1 = \"rgb\(\K[0-9a-fA-F]{6}" "$f"; }
p=$(get primary); s=$(get surface); o=$(get on_surface)
cat > /home/hnxzl/.config/rofi/colors.rasi <<EOF
* {
    bg: #${s}b8;
    bg-alt: #${p}24;
    border-c: #${p}59;
    fg: #${o};
    accent: #${p};
}
EOF
