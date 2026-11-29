function install-deb
    if test (count $argv) -ne 1
        echo "Usage: install-deb file.deb"
        return 2
    end
    debtap -u >/dev/null
    debtap "$argv[1]"
end

function wiztree
    ncdu $argv
end

set -gx ANDROID_HOME "$HOME/Android/Sdk"
set -gx CHROME_EXECUTABLE "$HOME/.local/bin/thorium"
fish_add_path "$HOME/.local/bin" "$ANDROID_HOME/platform-tools"
