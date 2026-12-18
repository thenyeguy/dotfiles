function fish_user_key_bindings
    fish_vi_key_bindings
    fzf_key_bindings

    bind \cf accept-autosuggestion
    bind -M insert \cf accept-autosuggestion

    bind \cg fzf-git-commit
    bind -M insert \cg fzf-git-commit

    if not set -q FZF_CTRL_T_COMMAND
        if type -q fd
            set -g FZF_CTRL_T_COMMAND 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git . "$dir"'
        else if type -q rg
            set -g FZF_CTRL_T_COMMAND 'rg --files --hidden --glob "!.git" -- "$dir" | sed "s@^\./@@"'
        end
    end
end
