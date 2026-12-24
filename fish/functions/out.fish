function out -d "compile and run some code"
    switch (path resolve "$argv[1]")
        case "*.c" "*.cpp"
            cc -lm -oout -Wno-all $argv[1]
            and ./out
            rm -f out
        case "*.rs"
            set root (cargo locate-project --workspace | jq -r .root | path dirname)
            if [ -e "$root" ]
                pushd "$root"
                command -vq bacon
                and $TERM -- bacon clippy &>/dev/null & disown
                or cargo run
                popd
            else
                rustc -oout -- $argv[1]
                and ./out
                rm -f out
            end
        case "*.tex"
            latexmk -pdf -interaction=nonstopmode -synctex=1 $argv[1]
            open (path change-extension pdf "$argv[1]")
            latexmk -c
        case "*.typ"
            if [ (path dirname $argv[1]) = /home/fisher/repos/dev-random/typst/archive ]
                typst c --root .. $argv[1]
            else
                typst c $argv[1]
            end
            set pdffile (path change-extension pdf "$argv[1]")
            if not pgrep -fx --quiet "zathura $pdffile"
                zathura "$pdffile"
            end
        case "*.py"
            uv run "$argv[1]"
        case "*.kbd"
            echo '{"Reload":{}}' | nc -w 1 127.0.0.1 10002
        case "*.l"
            printf "\r\n"
            cc -oout (flex -t -- $argv[1] | psub -s .c)
            and ./out <(path change-extension txt $argv[1])
            rm -f out
        case "*"
    end
end
