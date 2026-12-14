function adb -d "adb wrapper"
    set OG_HOME "$HOME"
    set -fx ANDROID_USER_HOME "$XDG_DATA_HOME"/.android
    set -fx HOME "$XDG_DATA_HOME"

    if [ "$argv[1]" = init ] && ! set -q TERMUX_VERSION
        command adb devices | rg -q '^[A-Z0-9]+\tdevice$'
        and command adb -d tcpip 5555

        command adb devices | rg -q '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}:5555'
        or adb connect (route -n | rg '^[0\.]+' | kt 2 | uniq)

        # env HOME=$OG_HOME ctl updateip

        # set -f shizuku_lib (command adb -e shell pm path moe.shizuku.privileged.api | sed -E 's#^package:(.*)/base.apk$#\1/lib/arm64/libshizuku.so#')
        # [ -n "$shizuku_lib" ] && command adb -e shell $shizuku_lib
        # command adb -e shell settings put secure icon_blacklist rotate,headset,fuseboxon,rotate,headset,ims_volte,ims_volte2,volume,mute
        command adb -e shell settings put secure multi_audio_focus_enabled 0
        command adb -e shell settings put secure sysui_quick_bar_collapsed_row 3
        command adb -e shell settings put system adjust_media_volume_only 1
    else if [ "$argv[1]" = init ] && set -q TERMUX_VERSION
        [ (count (adb devices)) -lt 3 ]
        and adb connect localhost
    else if [ "$argv[1]" = list ]
        command adb devices
    else
        command adb $argv
    end

    rmdir $OG_HOME/.android &>/dev/null
end
