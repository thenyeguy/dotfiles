function notify -a title -a message \
        -d "A platform-independent function for generating desktop notifications"
    if type -q osascript
        osascript -e 'on run argv' \
            -e 'display notification (item 2 of argv) with title (item 1 of argv)' \
            -e 'end run' -- "$title" "$message"
    else if type -q notify-send
        notify-send --icon terminal "$title" "$message"
    else
        echo "No supported notification function found." >&2
        return 1
    end
end
