function sc -d "scrcpy wrapper"
    adb init

    switch "$argv[1]"
        case -
            scrcpy -eS -b 15M --max-fps 30 --window-title phone $argv[2..]
        case 5g
            scrcpy --crop=160:124:745:20 --no-audio -b 2M --window-title 5g
        case cam
            if [ (count (adb devices)) -lt 3 ]
                set -q TERMUX_VERSION
                and adb connect localhost
                and adb init
            end

            printf '\e[?25l'
            scrcpy --no-audio-playback --no-window \
                --no-audio --video-source=camera -b 30M \
                --time-limit=600 \
                --camera-id=([ -n "$argv[2]" ] && echo "$argv[2]" || echo 0) \
                --camera-size=1920x1440 \
                --camera-fps=30 \
                --record=(date --iso)_(date +%H-%M-%S).mp4 2>/dev/null | pv -tX
            printf '\e[?25h'
            command -vq termux-vibrate
            and termux-vibrate -fd 120

        case v4l
            sudo modprobe v4l2loopback
            scrcpy -e --video-source camera --camera-id 0 --camera-ar sensor --v4l2-sink /dev/video2 -N
        case "*"
            scrcpy -eS -b 15M --max-fps 30 --background-color=#24283b
            # set app (scrcpy -e --list-apps 2>/dev/null | rg --replace '' '^ (\*|-) ' | fzf -q "$argv[1]" | awk '{print $NF}')
            # [ -z "$app" ]
            # and scrcpy -eS -b 15M --max-fps 30 & disown
            # or scrcpy -eS -b 15M --max-fps 30 --new-display=960x1045/200 --no-vd-destroy-content --no-vd-system-decorations --start-app "$app" & disown
    end
end
