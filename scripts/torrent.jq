def fs:
    . | tonumber |
    if . == 0 then
        "0"
    elif . > (1024*1024*1024) then
        (100 * . / (1024*1024*1024) | round/100 | tostring) + "G"
    elif . > (1024*1024) then
        (. / (1024*1024)      | floor  | tostring) + "M"
    else
        (. / (1024)           | floor  | tostring) + "K"
    end
;

def pad(str; count):
    if (str | length) > count then
        str
    else
    " " * (count - (str|length)) + str
    end
;

def fs_percent(comp; total):
    if (comp == total) then
        pad((total | fs) + " \u001b[38;5;2m  \u001b[0m"; 22)
    else
        pad(comp | fs; 5)
        + " "
        + pad(100 * (comp | tonumber) / (total | tonumber) | round | tostring; 2)
        + "%"
    end
;

def active_icon(status):
    if status == "active" then
        ""
    elif status == "paused" then
        " \u001b[38;5;1m󰏤\u001b[0m "
    else
        "["+status+"] "
    end
;

def fmt_path(path):
    " " +
    if (path | [match("S\\d+E\\d+(v\\d+)?")] | any) then
        (path | match("S\\d+E\\d+(v\\d+)?") | .string)
    elif (path | [match(" v\\d+ ")] | any) then
        (path / "/" | .[-1] | gsub("(?<x>v\\d+) .*"; "\(.x)"))
    elif (path | length) > $width then
        (path / "/" | .[-1])[:$width-14]
    else
        path[:$width-14]
    end
;

.result |
"─" * $width,
(active_icon( .status) + (.dir | gsub("^/home/fisher"; "~")) + "/" + .bittorrent.info.name),
(
    " 󰇚 "
    + pad((.totalLength | fs); 5) + " "
    + if (.completedLength == .totalLength) then
        "\u001b[38;5;2m  \u001b[0m"
    else
            pad(100 * (.completedLength | tonumber) / (.totalLength | tonumber) | round | tostring; 2)
            + "%"
            + pad(.downloadSpeed | fs; 5) + "B/s "
            + if .downloadSpeed == "0" then
                "       "
            else
                ((.totalLength|tonumber) - (.completedLength|tonumber))
                / (.downloadSpeed|tonumber)
                | round
                | strftime("%H:%M:%S")
            end
    end
),
"─" * $width,
(
    .files[]
    | select(.selected == "true")
    | "\u001b[38;5;4m" + pad(.index; 2) + "\u001b[0m " + fs_percent(.completedLength; .length) + fmt_path(.path)
),
(
    .files[]
    | select(.selected == "false")
    | "\u001b[38;5;1m" + pad(.index; 2) + "\u001b[0m " + fs_percent(.completedLength; .length) + fmt_path(.path)
),
"─" * $width,
(if .errorMessage then .errorMessage else empty end),
"[" + $port + "] q: quit │ space: pause/resume"
