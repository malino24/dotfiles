set -g fish_greeting ""
set -g fish_autosuggestion_enabled 0

if set -q KITTY_WINDOW_ID
    function fish_title
        echo Kitty
    end
end
