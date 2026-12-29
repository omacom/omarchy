#!/bin/bash
# Adds or removes the Hyprland binds onboarding needs:
#   binds.sh on|off          the tutorial cards' buttons
#   binds.sh watch on|off    a second bind on the keybindings key
#
# The corner card never takes the keyboard, so Super shortcuts reach
# Hyprland; a key on the card itself would never arrive. So each button's key
# is a bind that calls the overlay's `key` function, which only acts while
# that button is on screen. They live only while a tutorial step is up, and a
# config reload drops them, so the overlay sets them again on `configreloaded`.
#
# `on` prints the actions it bound, one per line, followed by a tab and the
# key's label where it isn't the usual one. A combo the user has bound to
# something else is left alone, and its action isn't printed.
#
# The watch bind tells the overlay that the keybindings list's key (Super + K)
# was pressed: the list is the menu's own layer and starts no process, so
# nothing else tells it from the menu. It is non-consuming, so Omarchy's bind
# still opens the list, and it is removed by its handle, which leaves
# Omarchy's bind on the same keys alone.
exec </dev/null

PLUGIN=omarchy.onboarding
PREFIX="Onboarding: "

binds=$(hyprctl binds -j 2>/dev/null)

# "SUPER + SHIFT" for a modmask.
mods_of() {
  local mask=$1 out=()
  ((mask & 64)) && out+=(SUPER)
  ((mask & 4)) && out+=(CTRL)
  ((mask & 8)) && out+=(ALT)
  ((mask & 1)) && out+=(SHIFT)
  local IFS=+
  echo "${out[*]}" | sed 's/+/ + /g'
}

if [[ ${1:-} == "watch" ]]; then
  remove='if onboarding_watch then for _, b in ipairs(onboarding_watch) do pcall(function() b:remove() end) end end; onboarding_watch = nil'
  case ${2:-} in
    off)
      hyprctl eval "$remove" >/dev/null
      exit 0
      ;;
    on) ;;
    *)
      echo "usage: binds.sh watch on|off" >&2
      exit 2
      ;;
  esac
  # Wherever the list is bound now (bind descriptions aren't translated), or
  # Super + K when that can't be read.
  mapfile -t combos < <(jq -r '.[] | select(.description == "Keybindings" and .submap == "")
    | "\(.modmask) \(if .key != "" then .key else "code:\(.keycode)" end)"' <<<"$binds" 2>/dev/null)
  ((${#combos[@]})) || combos=("64 K")
  lua=$remove'; onboarding_watch = {}'
  for combo in "${combos[@]}"; do
    read -r mask key <<<"$combo"
    mods=$(mods_of "$mask")
    lua+="; table.insert(onboarding_watch, hl.bind(\"${mods:+$mods + }$key\", hl.dsp.exec_cmd(\"omarchy-shell -q shell call $PLUGIN pressed keybindings\"), { non_consuming = true }))"
  done
  hyprctl eval "$lua" >/dev/null
  exit 0
fi

# Hyprland matches a key name against what the key types without Shift, so a
# bind on / never fires on the layouts that type / with Shift, nor one on . on
# the French-derived ones. Omarchy binds the key in that place instead
# (default/hypr/keyboard.lua), and so do these: the card then shows what that
# key types.
SLASH_LAYOUTS=" at az ba be cd ch cz de dk dz ee es fi fo fr hr hu it latam me ml no pt rs se si sk sn tg tr "
PERIOD_LAYOUTS=" be cd dz fr ml sn tg "

option() {
  local raw
  raw=$(hyprctl -j getoption "input:$1" 2>/dev/null | jq -r '.str // empty' 2>/dev/null)
  raw=${raw%%,*}
  [[ $raw =~ ^[A-Za-z0-9_-]*$ ]] && echo "$raw"
}
layout=$(option kb_layout)
variant=$(option kb_variant)
by_position=true
[[ $variant =~ dvorak|bepo|colemak|neo|workman ]] && by_position=false

# What the key at a keycode types, for the card: "-" for minus, and so on.
typed_by() {
  local name=$1 sym
  sym=$(xkbcli compile-keymap --layout "$layout" ${variant:+--variant "$variant"} 2>/dev/null \
    | sed -n "s/.*key <$name>[^[]*\[ *\([^], ]*\).*/\1/p" | head -n1)
  case $sym in
    minus) echo "-" ;; period) echo "." ;; comma) echo "," ;; colon) echo ":" ;;
    semicolon) echo ";" ;; slash) echo "/" ;; equal) echo "=" ;; exclam) echo "!" ;;
    plus) echo "+" ;; apostrophe) echo "'" ;; eacute) echo "é" ;; egrave) echo "è" ;;
    ccedilla) echo "ç" ;; odiaeresis) echo "ö" ;; udiaeresis) echo "ü" ;; adiaeresis) echo "ä" ;;
    "") ;;
    *) echo "$sym" ;;
  esac
}

# action, Hyprland keys, modmask, key name as `hyprctl binds -j` reports it,
# keycode (0 for a named key), label when it isn't the usual one
BINDS=(
  "skip|CTRL + SLASH|4|SLASH|0|"
  "primary|CTRL + RETURN|4|RETURN|0|"
  "doit|CTRL + PERIOD|4|PERIOD|0|"
  "pause|CTRL + ESCAPE|4|ESCAPE|0|"
  "back|CTRL + COMMA|4|COMMA|0|"
)
if [[ $by_position == "true" && $SLASH_LAYOUTS == *" $layout "* ]]; then
  BINDS[0]="skip|CTRL + code:61|4||61|$(typed_by AB10)"
fi
if [[ $by_position == "true" && $PERIOD_LAYOUTS == *" $layout "* ]]; then
  BINDS[2]="doit|CTRL + code:60|4||60|$(typed_by AB09)"
fi

# What's on a combo now: nothing, ours, or something else. A bind by name and
# one by keycode are different combos to Hyprland, so both are looked at.
bound_to() {
  jq -r --argjson m "$1" --arg k "$2" --argjson c "$3" --arg p "$PREFIX" \
    '[.[] | select(.modmask == $m and .submap == "" and (.non_consuming | not)
        and (($k != "" and (.key | ascii_upcase) == $k) or ($c != 0 and .keycode == $c)))]
     | if length == 0 then "nothing"
       elif any(.description | startswith($p)) then "ours"
       else "other" end' <<<"$binds"
}

case ${1:-} in
  on | off) ;;
  *)
    echo "usage: binds.sh on|off | watch on|off" >&2
    exit 2
    ;;
esac

# An earlier run may have bound the other form of a key (the layout changed).
if [[ $1 == "off" ]]; then
  for keys in "CTRL + SLASH|SLASH|0" "CTRL + code:61||61" "CTRL + PERIOD|PERIOD|0" "CTRL + code:60||60"; do
    IFS='|' read -r combo key code <<<"$keys"
    [[ $(bound_to 4 "$key" "$code") == "ours" ]] && hyprctl eval "hl.unbind(\"$combo\")" >/dev/null
  done
fi

for entry in "${BINDS[@]}"; do
  IFS='|' read -r action keys modmask key code label <<<"$entry"
  state=$(bound_to "$modmask" "$key" "$code")
  if [[ $1 == "off" ]]; then
    [[ $state == "ours" ]] && hyprctl eval "hl.unbind(\"$keys\")" >/dev/null
    continue
  fi
  case $state in
    other) continue ;;
    ours) hyprctl eval "hl.unbind(\"$keys\")" >/dev/null ;;
  esac
  hyprctl eval "hl.bind(\"$keys\", hl.dsp.exec_cmd(\"omarchy-shell shell call $PLUGIN key $action\"), { description = \"$PREFIX$action\" })" >/dev/null
  echo "$action${label:+$'\t'$label}"
done
exit 0
