# -------------------------- #
# Configure general settings #
# -------------------------- #

set -x EDITOR "nvim"

set -x FZF_TMUX 1
set -x FZF_TMUX_OPTS "-p"

# Update path
fish_add_path --path --move /opt/homebrew/bin ~/.cargo/bin
fish_add_path --path --move ~/.dotfiles/bin ~/.dotfiles/git ~/.dotfiles/fzf/bin
fish_add_path --path --move ~/.local/bin

# FZF colors
set -x FZF_DEFAULT_OPTS "--color=bg+:#3B4252,bg:#2E3440,spinner:#81A1C1,hl:#81A1C1,fg:#D8DEE9,header:#616E88,info:#5E81AC,pointer:#EBCB8B,marker:#81A1C1,fg+:#D8DEE9,prompt:#81A1C1,hl+:#81A1C1"

if status is-interactive
    # Fix typos
    abbr --global --add sl 'ls'
    abbr --global --add dc 'cd'
    abbr --global --add mr 'rm'
    abbr --global --add pc 'cp'

    # Make standard commands safer
    alias cp 'cp -i'
    alias rm 'rm -i'
    alias mv 'mv -i'

    # Customize ripgrep flags
    alias rg "rg --smart-case"

    # Shortcuts to common calls
    abbr --add rmorig --position command --set-cursor=% 'find % -name "*.orig" -delete'
    alias callgrind "valgrind --tool=callgrind --callgrind-out-file=callgrind.out"

    # Load LS_COLORS
    if test -r ~/.dircolors; and type -q dircolors
        set -l ls_colors (dircolors -b ~/.dircolors | string match -r "(?<=LS_COLORS=')[^']*")
        if test -n "$ls_colors"
            set -gx LS_COLORS "$ls_colors"
        end
    end

    # Syntax highlighting colors
    set -g fish_color_command white --bold
    set -g fish_color_comment brblack --dim
    set -g fish_color_error brred
    set -g fish_color_param blue
    set -g fish_color_quote green

    # Key bindings
    set -g fish_key_bindings fish_vi_key_bindings
    bind \cf accept-autosuggestion
    bind -M insert \cf accept-autosuggestion
    bind \cg fzf-git-commit
    bind -M insert \cg fzf-git-commit

    # FZF key bindings
    source ~/.dotfiles/fzf/shell/key-bindings.fish
    fzf_key_bindings
    if not set -q FZF_CTRL_T_COMMAND
        if type -q fd
            set -g FZF_CTRL_T_COMMAND 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git . "$dir"'
        else if type -q rg
            set -g FZF_CTRL_T_COMMAND 'rg --files --hidden --glob "!.git" -- "$dir" | sed "s@^\./@@"'
        end
    end
end


# ------------------------ #
# Source additional config #
# ------------------------ #
maybe_source $local_fish_config_file
maybe_source ~/.opam/opam-init/init.fish
