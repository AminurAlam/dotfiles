# configs found here

- [alacritty](https://alacritty.org/) - terminal emulator
- [anki](https://apps.ankiweb.net/) - flashcards
- [aria2](https://aria2.github.io/) - download manager
- [bacon](https://dystroy.org/bacon) - A background rust code checker
- [biome](https://biomejs.dev/) - Formatter, linter, and more for Javascript, Typescript, JSON, and CSS
- [btop](https://github.com/aristocratos/btop) - system resource monitor
- [ChiPass](https://chipass.org) - password manager
- [clang-format](https://clang.llvm.org/docs/ClangFormat.html) - c formatter
- [clangd](https://clang.llvm.org/) - c++ lsp server
- [codebook](https://github.com/blopker/codebook) - spell checker lsp
- [curl](https://curl.se/) - request url
- [delta](https://dandavison.github.io/delta/) - git diff pager
- [dunst](https://dunst-project.org/) - notification daemon
- [fcitx5](https://fcitx-im.org/wiki/Fcitx_5) - generic input method framework
- [fish](https://fishshell.com/) :star2: - shell
- [fontconfig](https://www.freedesktop.org/wiki/Software/fontconfig/) - Library for configuring and customizing font access
- [foot](https://codeberg.org/dnkl/foot) :star2: - Fast, lightweight, and minimalistic Wayland terminal emulator
- [fuzzel](https://codeberg.org/dnkl/fuzzel) - application launcher
- [fzf](https://junegunn.github.io/fzf/) - fuzzy finder
- [git](https://git-scm.com/) - vcs
- [glow](https://github.com/charmbracelet/glow) - Command-line markdown renderer
- [helix](https://helix-editor.com) - A post-modern modal text editor
- [jujustu](https://github.com/jj-vcs/jj) - vcs
- [kanata](https://github.com/jtroo/kanata) :star2: - keyboard customizer
- [krita](https://krita.org) - Edit and paint images
- [lazygit](https://github.com/jesseduffield/lazygit) - ui for git
- [librewolf](https://librewolf.net/) :star2: - Community-maintained fork of Firefox, focused on privacy, security and freedom
- [ly](https://codeberg.org/fairyglade/ly) - TUI display manager
- [mgba](http://mgba.io) - GBA emulator
- [mpv](https://mpv.io) - media player
- [newsraft](https://codeberg.org/newsraft/newsraft) - feed reader for terminal
- [niri](https://github.com/YaLTeR/niri) :star2: - scrollable-tiling wayland compositor
- [npm](https://npmjs.com/) - javascript runtime
- [nvim](https://neovim.io/) :star2: - text editor
- [okular](https://apps.kde.org/okular/) - Document Viewer
- [pacman](https://archlinux.org/pacman/) - package manager
- [picard](https://github.com/metabrainz/picard) - Official MusicBrainz tagger
- [powershell](https://github.com/PowerShell/PowerShell) - windows shell
- [prettier](https://prettier.io/) - code formatter
- [python](https://python.org/) - python interpreter
- [qalculate](https://qalculate.github.io/) - Multi-purpose desktop calculator
- [qBittorrent](https://www.qbittorrent.org) - torrent client
- [redlib](https://github.com/redlib-org/redlib) - front-end for reddit
- [ripgrep](https://github.com/BurntSushi/ripgrep) - grep alternative
- [ruff](https://docs.astral.sh/ruff/) - python linter and formatter
- [sqlite3](https://www.sqlite.org/) - SQL database
- [ssh](https://www.openssh.com/portable.html) :star2: - secure shell
- [starship](https://starship.rs/) :star2: - shell prompt
- [streamrip](https://github.com/nathom/streamrip) - A scriptable stream downloader for Qobuz, Tidal, Deezer and SoundCloud
- [stylua](https://github.com/JohnnyMorganz/StyLua) - code formatter for Lua
- [swayidle](https://github.com/swaywm/swayidle) - Idle management daemon for Wayland
- [swayimg](https://github.com/artemsen/swayimg) - image viewer
- [swaylock](https://github.com/swaywm/swaylock) - Screen locker for Wayland
- [systemd](https://www.github.com/systemd/systemd) - system and service manager
- [taplo](https://taplo.tamasfe.dev/) - lsp for toml
- [termux](https://termux.dev/) :star2: - terminal emulator
- [tmux](https://tmux.github.io/) - terminal multiplexer
- [tombi](https://tombi-toml.github.io/tombi/) - TOML Formatter / Linter / Language Server
- [tree-sitter](https://github.com/tree-sitter/tree-sitter) - Incremental parsing library
- [vesktop](https://aur.archlinux.org/packages/vesktop) - A standalone Electron-based Discord app with Vencord & improved Linux support
- [vim](https://www.vim.org) - text editor
- [waybar](https://github.com/Alexays/Waybar) - status bar
- [xdg-desktop-portal-termfilechooser](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser) - xdg-desktop-portal backend for terminal file manager
- [xdg-desktop-portal](https://flatpak.github.io/xdg-desktop-portal/) - for desktop stuff
- [yay](https://github.com/Jguer/yay) - aur helper
- [yazi](https://yazi-rs.github.io/) :star2: - terminal file manager
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) - video downloader
- [zathura](https://pwmt.org/projects/zathura/) - document viewer
- [zoxide](https://github.com/ajeetdsouza/zoxide) - A smarter cd command for your terminal

a more complete list of packages can be found in [setup/arch.pkglist](setup/arch.pkglist)

# setup commands

termux :star2:

```sh
yes | termux-setup-storage
curl -#LOq -- codeberg.org/AminurAlam/dotfiles/raw/branch/main/setup/termux.sh
```

arch :star2:

```sh
curl -#LOq -- codeberg.org/AminurAlam/dotfiles/raw/branch/main/setup/arch.sh
```

ubuntu

```sh
curl -#LOq -- codeberg.org/AminurAlam/dotfiles/raw/branch/main/setup/ubuntu.sh
```

windows

```ps1
irm "https://codeberg.org/AminurAlam/dotfiles/raw/branch/main/setup/windows.ps1" -OutFile windows.ps1
```

# mirrors

[codeberg](https://codeberg.org/AminurAlam/dotfiles) :star2:

```sh
git clone https://codeberg.org/AminurAlam/dotfiles.git
```

[github](https://github.com/AminurAlam/dotfiles)

```sh
git clone https://github.com/AminurAlam/dotfiles.git
```
