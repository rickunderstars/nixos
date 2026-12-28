#!/usr/bin/env fish

function set_app
    env -u LD_PRELOAD -u LD_LIBRARY_PATH steam "steam://forceinputappid/$argv[1]" >/dev/null 2>&1
end

function reset_app --on-event fish_exit
    set_app 0
end

function on_signal --on-signal INT --on-signal TERM --on-signal HUP
    exit 1
end

if test (count $argv) -eq 0
    echo "Usage: force-input <command> [args...]"
    exit 1
end

if set -q SteamAppId; and test -n "$SteamAppId"
    set_app $SteamAppId
end

$argv
exit $status
