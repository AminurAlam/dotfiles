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

def fs_percent(comp; total; all):
    if (comp == total) then
        pad((total | fs) + " \u001b[38;5;2m100%\u001b[0m"; 23)
    else
            pad(if all then total else comp end | fs; 5)
            + " "
            + pad(100 * (comp | tonumber) / (total | tonumber) | round | tostring; 3)
            + "%"
    end
;

def eta(comp; total; speed):
    if comp == total then
        ""
    elif speed == "0" then
        "  "
    else
        ((total|tonumber) - (comp|tonumber))
        / (speed|tonumber)
        | round 
        | strftime("%H:%M:%S")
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
    "\u001b[0m " +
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
(active_icon( .status) + (.dir | gsub("^/home/fisher"; "~")) + "/" + .bittorrent.info.name),
("DL: "
    + pad(.downloadSpeed | fs; 5) + "B/s "
    + fs_percent(.completedLength; .totalLength; true) + " "
    + eta(.completedLength; .totalLength; .downloadSpeed)),
("UP: "
    + pad(.uploadSpeed | fs; 5) + "B/s "
    + pad(.uploadLength | fs; 5) + " "),
"=" * $width,
(
    .files[]
    | select(.selected == "true")
    | fs_percent(.completedLength; .length; false)
    + " \u001b[38;5;4m" + pad(.index; 2) + fmt_path(.path)
),
(
    .files[]
    | select(.selected == "false")
    | fs_percent(.completedLength; .length; false)
    + " \u001b[38;5;1m" + pad(.index; 2) + fmt_path(.path)
),
(if .errorMessage then .errorMessage else "" end),
"q: quit | space: pause/resume"
