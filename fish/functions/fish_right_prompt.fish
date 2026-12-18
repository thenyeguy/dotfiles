function fish_right_prompt
    switch $fish_bind_mode
        case insert
        case default
            set_color brblack;   printf " ‹ normal"
        case replace replace_one
            set_color brred;     printf " ‹ replace"
        case visual
            set_color yellow;    printf " ‹ visual"
        case "*"
            set_color brmagenta; printf " ‹ %s" "$fish_bind_mode"
    end
    set_color reset
end
