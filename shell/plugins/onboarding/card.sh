#!/bin/bash
# The closing card's facts and its pictures.
#
#   card.sh read                  prints what goes on the card, as JSON
#   card.sh save FILE WxH NAME    moves the picture FILE to Pictures as NAME,
#                                 never over another, and prints where it is
#   card.sh copy FILE WxH         puts the picture on the clipboard
# WxH is the size it should be: drawn on a scaled screen, it can be a pixel over.
#
# Everything on the card is this machine's own, and what can't be read is left
# out. The network is never read.
set -uo pipefail

current="$HOME/.local/state/omarchy/current"

# The full name: the account's, or else git's, where Omarchy puts the one it
# asks for. The username when there is neither.
name() {
  local n
  n=$(getent passwd "$UID" | cut -d: -f5 | cut -d, -f1)
  [[ -n ${n//[[:space:]]/} ]] || n=$(git config --global user.name 2>/dev/null)
  [[ -n ${n//[[:space:]]/} ]] || n=$(id -un)
  echo "$n"
}

# When this system first started, in seconds: systemd writes the machine's id
# then, and the file stays. Else when its first package went in, else 0. The
# card writes the day out as the user's region does.
since() {
  local at
  at=$(stat -c %W /etc/machine-id 2>/dev/null)
  [[ $at =~ ^[1-9][0-9]*$ ]] || at=$(date -d "$(head -n1 /var/log/pacman.log 2>/dev/null | sed -n 's/^\[\([^]]*\)\].*/\1/p')" +%s 2>/dev/null)
  # A clock that was never set.
  if [[ $at =~ ^[0-9]+$ ]] && (( at > 1500000000 )); then
    echo "$at"
  else
    echo 0
  fi
}

# The computer as Omarchy's About screen shows it: fastfetch's own line, whole.
# The case and product only tell a laptop's icon from a desktop's.
machine() {
  local model
  model=$(fastfetch --config none --logo none --pipe -s host 2>/dev/null | head -n1)
  jq -n --arg model "${model#*: }" --arg product "$(dmi product_name)" --arg chassis "$(dmi chassis_type)" '$ARGS.named'
}
dmi() { tr -d '\0' <"/sys/class/dmi/id/$1" 2>/dev/null; }

# Omarchy's themes name their colours (red, green...), and some of a user's own
# number them as a terminal does. Either way the card gets them by number.
colors() {
  sed -nE 's/^(accent|background|color[1-6]|red|green|yellow|blue|magenta|cyan)[[:space:]]*=[[:space:]]*"(#[0-9a-fA-F]{6})".*/\1\t\2/p' "${1:-$current/theme/colors.toml}" 2>/dev/null |
    jq -Rn '[inputs | split("\t") | {(.[0]): .[1]}] | add // {}
      | . as $c | reduce (["red", "green", "yellow", "blue", "magenta", "cyan"] | to_entries[]) as $n ({};
          ($c["color\($n.key + 1)"] // $c[$n.value]) as $hex | if $hex then .["color\($n.key + 1)"] = $hex else . end)
      + ($c | with_entries(select(.key == "accent" or .key == "background")))'
}

fit() {
  [[ $(magick identify -format '%wx%h' "$1" 2>/dev/null) == "$2" ]] || magick "$1" -crop "$2+0+0" +repage "$1" 2>/dev/null
  return 0
}

case ${1:-} in
  read)
    jq -cn --arg name "$(name)" --argjson since "$(since)" --arg theme "$(omarchy-theme-current 2>/dev/null)" \
      --argjson machine "$(machine)" --argjson colors "$(colors)" '$ARGS.named'
    ;;
  save)
    [[ -s ${2:-} && -n ${4:-} && $4 != */* ]] || exit 1
    fit "$2" "$3"
    dir=$(xdg-user-dir PICTURES 2>/dev/null)
    # Without a Pictures of its own, it names the home folder.
    [[ -n $dir && ${dir%/} != "${HOME%/}" ]] || dir="$HOME/Pictures"
    mkdir -p "$dir" || exit 1
    base=${4%.png} to="$dir/$4" n=1
    # -n never overwrites, and leaves FILE where it is when there is one.
    while true; do
      [[ -e $to ]] || mv -n -- "$2" "$to" || exit 1
      [[ -e $2 ]] || break
      n=$((n + 1))
      (( n < 1000 )) || exit 1
      to="$dir/$base-$n.png"
    done
    echo "$to"
    ;;
  copy)
    [[ -s ${2:-} && -n ${3:-} ]] || exit 1
    fit "$2" "$3"
    # wl-copy stays behind to serve the picture: nothing of ours is left open.
    wl-copy --type image/png <"$2" >/dev/null 2>&1 || exit 1
    rm -f -- "$2"
    ;;
  *)
    echo "usage: card.sh read | save FILE WxH NAME | copy FILE WxH" >&2
    exit 1
    ;;
esac
