function edit
    if test -n "$ZELLIJ"
        set -l pane_id (zellij run --close-on-exit -- $EDITOR $argv)
        if test -n "$pane_id"
            zellij action move-pane-backwards --pane-id "$pane_id"
        else
            zellij action move-pane-backwards
        end
    else if test -n "$TMUX"
        ~/.dotfiles/tmux/layout.py split -b -- $EDITOR $argv
    else if test "$TERM_PROGRAM" = "WezTerm"
        wezterm cli split-pane --left -- $EDITOR $argv
    else
        $EDITOR $argv
    end
end
