function at -d "torrent download helper"
    function call_aria_rpc -a port method
        [ (count $argv) -lt 2 ] && return 1
        set params (string join , $argv[3..]) # NOTE: each param should be a valid json object

        curl -s http://localhost:$port/jsonrpc -d \
            '{"jsonrpc":"2.0","id":"1","method":"aria2.'$method'", "params": ['$params']}'
    end

    # TODO: -O, --index-out=<INDEX>=<PATH>
    if [ -z "$argv[1]" ]
        set -f argv[1] (fd -e torrent | fzf -d3 --height 100% --preview-border line --preview-window right --preview 'aria2c -S {}')
    else if string match -q -- 'magnet:*' "$argv[1]"
        aria2c --bt-save-metadata --bt-metadata-only "$argv[1]"
        set file (echo "$argv[1]" | rg -or '$1' 'btih:([0-9a-f]{40})' | string lower).torrent
        [ -e "$file" ]
        and set argv[1] "$file"
        or return 1
    end
    [ -z "$argv[1]" ] && return 1

    set -f files (aria2c $argv[1] -S | rg '\d+\|' | sed -E 's#\|.*/# #' | fzf --multi | kt 1 | string join ,)
    [ -z "$files" ] && return 2

    clear
    # aria2c --check-integrity --select-file $files $argv[1]

    set port (random 20000 60000)
    aria2c --enable-rpc --rpc-save-upload-metadata=false --dir . --rpc-listen-port $port &>/dev/null &
    set pid (jobs -lp | rg '\d+')
    sleep 0.5

    set gid (call_aria_rpc $port addTorrent \
            \"(base64 -w0 42244ac71218431c8912f22782eeb1e669e3a8fa.torrent)\" \
            "[]" \
            '{"select-file":"'$files'","check-integrity":"true"}' \
            | jq .result)

    [ "$gid" = null ] && return 3
    [ -z "$gid" ] && return 3

    while :
        printf '\e[?2026h'
        clear
        call_aria_rpc $port tellStatus $gid \
            | jq -rf --argjson width $COLUMNS ~/repos/dotfiles/scripts/torrent.jq || break
        # printf "gid: $gid | port: $port\n"
        printf '\e[?2026l'
        # TODO: different buttons do different things
        # d: debug
        # f: reselect files
        switch (timeout --foreground 1 fish -c fish_key_reader 2>/dev/null | rg -r '$1' "bind (.*) 'do something'")
            case q
                break
            case space
                set -l new_state
                if [ "$(call_aria_rpc $port tellStatus $gid | jq -r '.result.status')" = paused ]
                    set new_state unpause
                else
                    set new_state pause
                end
                call_aria_rpc $port $new_state $gid

            case f
                # TODO: pick files and change settings
                # set -f files (aria2c $argv[1] -S | rg '\d+\|' | sed -E 's#\|.*/# #' | fzf --multi | kt 1 | string join ,)
                # aria2.changeGlobalOption([secret], options)
        end
        # timeout 1 fish -c fish_key_reader 2>/dev/null | rg -q "bind q 'do something'"
        # and break
    end
    printf '\e[?2026l'

    call_aria_rpc $port remove $gid >/dev/null
    echo "quitting..."

    while :
        set stat (call_aria_rpc $port tellStatus $gid | jq -r '.result.status')
        if contains $stat complete removed error
            # TODO: use aria2.shutdown() instead
            kill $pid
            break
        else if contains $stat active
            continue
        else
            echo $stat
        end
        sleep 0.5
    end
end
