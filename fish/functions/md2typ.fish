function md2typ -d "convert markdown to typst"
    prettier --parser markdown \
        | sed -E '
            # s/\\\*//g;
            s/—(.{10,80})—/ (\1) /g;
            s/—/ /g;
            s/e\.g\.,/eg:/g
            s/^---$//' \
        | pandoc -f markdown -t typst -i - -o - --columns 85 -L ~/repos/dotfiles/scripts/md2typ.lua \
        | sed -E '
            # s/^<[.a-zA-Z0-9-]+>$//;
            s|^- (.*):|/ \1:|;
            s|^\+ (.*):|/ \1:|;
            s|’|\'|;
            # s/^===/==/;
            s/ vs\.~/ vs. /;
            s/^== [0-9]+\. /== /;'
end
