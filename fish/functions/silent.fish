function silent -d 'Runs the provided command with all output silenced.'
    $argv &>/dev/null
end
