function compress -d "reencode files to save some space"
    # count $argv &>/dev/null || set argv *.mp4
    if not count $argv &>/dev/null
        printf "no input files supplied\n"
        return 1
    end

    if [ (path basename $PWD) = compressed ]
        printf 'you are in `compressed` dummy\n'
        printf ' $ cd ..\n'
        cd ..
        return 1
    end

    command -vq pv || sudo pacman -S pv

    # TODO: add flac from flac2opus
    mkdir -p compressed
    set total (count $argv)
    for i in $argv
        set count (math $count + 1)
        [ -e "compressed/$i" ] && begin
            printf "already compressed: %s\n" $i
            continue
        end

        if [ "$(path extension $i)" = ".mp4" ]
            ffprobe -hide_banner "$i" 2>| rg --only-matching 'Duration: [0-9:.]+'
            set size (du $i | kt \t 1)
            set start (date +%s)
            # NOTE: requies mov files
            pv -i 0.2 "$i" | ffmpeg -y -hide_banner -loglevel error -v warning -i pipe:0 -vcodec h264 -acodec copy -preset fast compressed/$i
            and trash-put $i
            printf "[%02d/%02d] saved:%s\n" "$count" "$total" (qalc $size kB - (du compressed/$i | kt \t 1) kB | kt = 2)
            [ "$i" = "$argv[-1]" ] || sleep (math "min 40, ( ($(date +%s)-$start) / 2 )")
        else if [ "$(path extension $i)" = ".png" ]
            set size (du $i | kt \t 1)
            magick -quality 80 $i compressed/(path change-extension jpg $i)
            and trash-put $i
            printf "[%02d/%02d] saved:%s\n" "$count" "$total" (qalc $size kB - (du compressed/(path change-extension jpg $i) | kt \t 1) kB | kt = 2)
        else
            printf "[%02d/%02d] skipped: no compressor defined\n" "$count" "$total"
        end
    end
end
