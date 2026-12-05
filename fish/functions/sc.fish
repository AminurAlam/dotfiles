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
            [ -n "$argv[2]" ] && set id "$argv[2]" || set id id=0
            [ -n "$argv[3]" ] && set size "$argv[3]" || set size size=1920x1440
            [ -n "$argv[4]" ] && set fps "$argv[4]" || set fps fps=30
            [ -n "$argv[5]" ] && set time "$argv[5]" || set time 600

            printf '\e[?25l'
            scrcpy --no-audio-playback --no-window \
                --no-audio --video-source=camera -b 30M \
                --time-limit=$time \
                --camera-{$id,$size,$fps} \
                --record=(date +%s).mp4 2>/dev/null | pv -tX
            printf '\e[?25h'
            command -vq termux-vibrate
            and { termux-vibrate -fd 70 & sleep 0.15 && termux-vibrate -fd 70 }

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
