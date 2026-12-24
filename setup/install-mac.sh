#!/bin/bash
# Noorjahan for qBittorrent - macOS installer
# Installs the Inter font for the current user (no admin needed), copies the four
# themes into qBittorrent's folder and, if qBittorrent is closed, can switch one on.
# Nothing is deleted. qBittorrent.ini is backed up before it is changed.
#
# Run it from Terminal:  bash install-mac.sh
# NJ_TEST_ROOT=<folder> stands in for the home folder, NJ_TEST_ANSWER for the reply.
# Written for the bash 3.2 and BSD tools that ship with macOS.

set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
test_root="${NJ_TEST_ROOT:-}"
home="${test_root:-$HOME}"
font_dir="$home/Library/Fonts"
theme_dir="$home/Library/Application Support/qBittorrent/themes"
ini="$home/.config/qBittorrent/qBittorrent.ini"   # Qt keeps .ini settings here on macOS too

say()  { printf '  %s\n' "$*"; }
fail() { printf '  [x] %s\n\n' "$*" >&2; exit 1; }

[ -n "$test_root" ] || [ "$(uname)" = Darwin ] || fail "This installer is for macOS. On Windows, run \"Install Noorjahan.cmd\"."

echo
say "Noorjahan for qBittorrent"
say "-------------------------"
echo

# the version comes from the theme files next to this script
ver=""
for f in "$here/Noorjahan Light Mac-"*.qbtheme; do
    [ -f "$f" ] || continue
    ver="${f##*Mac-}"; ver="${ver%.qbtheme}"
done
[ -n "$ver" ] || fail "The Mac theme files are missing next to install-mac.sh. Unzip the whole download first."
theme_file() { printf 'Noorjahan %s Mac-%s.qbtheme' "$1" "$ver"; }
for v in "Light" "Dark" "Light Compact" "Dark Compact"; do
    [ -f "$here/$(theme_file "$v")" ] || fail "$(theme_file "$v") is missing. Unzip the whole download first."
done

# 1. Inter font ---------------------------------------------------------------
# (ls fails when either folder has no match, which pipefail would report as "not installed")
if [ -f "$font_dir/Inter.ttf" ] || { [ -z "$test_root" ] && { ls "$font_dir"/Inter*.[ot]t[fc] /Library/Fonts/Inter*.[ot]t[fc] 2>/dev/null || true; } | grep -vi "display\|tight" >/dev/null; }; then
    say "[ok] Inter is already installed."
elif [ -f "$here/fonts/Inter.ttf" ]; then
    mkdir -p "$font_dir"
    cp "$here/fonts/Inter.ttf" "$here/fonts/Inter-Italic.ttf" "$font_dir/"
    say "[ok] Installed the Inter font (for this user)."
else
    say "[--] Inter isn't in this download; the theme will use the macOS system font."
fi

# 2. Themes -------------------------------------------------------------------
mkdir -p "$theme_dir"
for v in "Light" "Dark" "Light Compact" "Dark Compact"; do
    cp "$here/$(theme_file "$v")" "$theme_dir/"
done
say "[ok] Copied Noorjahan $ver (Light, Dark and their Compact versions) to"
say "     $theme_dir"
echo

# 3. Switch it on (only when qBittorrent is closed: it rewrites its settings on exit)
manual() {
    say "  Preferences > Behavior: tick \"Use custom UI Theme\" and choose a file from"
    say "  $theme_dir"
    say "  (in the file dialog, press Cmd+Shift+G and paste that path)."
    say "  Set Style to Fusion and Color scheme to match, then restart qBittorrent."
}

# set_ini <file> <section> <key> <value>: replace the key, or add it (and its section)
set_ini() {
    NJ_SEC="[$2]" NJ_KEY="$3=" NJ_VAL="$4" awk '
        BEGIN { sec = ENVIRON["NJ_SEC"]; key = ENVIRON["NJ_KEY"]; line = key ENVIRON["NJ_VAL"] }
        { sub(/\r$/, "") }
        /^\[.*\]$/ {
            if (inside && !done) { print line; done = 1 }
            inside = ($0 == sec); if (inside) seen = 1
            print; next
        }
        inside && index($0, key) == 1 { if (!done) { print line; done = 1 }; next }
        inside && $0 == "" && !done { print line; done = 1 }
        { print }
        END {
            if (inside && !done) print line
            if (!seen) { if (NR) print ""; print sec; print line }
        }' "$1" > "$1.noorjahan-new" && cat "$1.noorjahan-new" > "$1"
    rm -f "$1.noorjahan-new"
}

if [ -z "$test_root" ] && pgrep -xi qbittorrent >/dev/null 2>&1; then
    say "qBittorrent is open, so its settings were left alone. Quit it and run this"
    say "again, or finish by hand:"
    manual
elif [ ! -f "$ini" ]; then
    say "qBittorrent has no settings file yet. Open and quit it once, then run this"
    say "again, or finish by hand:"
    manual
else
    if [ -n "${NJ_TEST_ANSWER:-}" ]; then ans="$NJ_TEST_ANSWER"
    else
        printf '  Turn it on now? [L] Light  [D] Dark  [LC] Light Compact  [DC] Dark Compact  [N] No: '
        read -r ans || ans=""
    fi
    case "$ans" in
        [lL][cC]*) pick="Light Compact" ;;
        [dD][cC]*) pick="Dark Compact" ;;
        [lL]*)     pick="Light" ;;
        [dD]*)     pick="Dark" ;;
        *)         pick="" ;;
    esac
    if [ -n "$pick" ]; then
        bak="$ini.before-noorjahan-$(date +%Y%m%d-%H%M%S).bak"
        cp -p "$ini" "$bak"
        set_ini "$ini" Preferences 'General\UseCustomUITheme' true
        # quoted, so a comma or semicolon in the path can't split the value
        set_ini "$ini" Preferences 'General\CustomUIThemePath' "\"$theme_dir/$(theme_file "$pick")\""
        set_ini "$ini" Appearance Style Fusion
        # the title bar is drawn by macOS and follows this, not the theme
        set_ini "$ini" Appearance ColorScheme "${pick%% *}"
        say "[ok] Noorjahan $pick is on. Your old settings are saved as"
        say "     $bak"
        say "Open qBittorrent to see it."
    else
        say "Settings left alone. To switch it on later:"
        manual
    fi
fi
echo
