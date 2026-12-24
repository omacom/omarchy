#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for file in "$ROOT"/overhauls/*/overhaul.json; do
  slug=$(basename "$(dirname "$file")")
  piece() { jq -r ".$1" "$file"; }
  [[ $(piece name | tr '[:upper:] ' '[:lower:]-') == "$slug" ]] || fail "$slug is set by the name it is listed under"
  [[ -f $ROOT/themes/$(piece theme)/colors.toml ]] || fail "$slug names a theme there is"
  [[ -d $ROOT/icons/$(piece icons) ]] || fail "$slug names an icon set there is"
  [[ -d $ROOT/default/cursors/sets/$(piece cursors) ]] || fail "$slug names a cursor set there is"
  [[ -d $ROOT/default/screensavers/$(piece screensaver) ]] || fail "$slug names a screensaver there is"
  [[ -n $(piece greeting.title) && $(piece greeting.title) != "null" ]] || fail "$slug has something to say for itself"
  [[ -f $ROOT/overhauls/$slug/Login.qml ]] || fail "$slug draws the login screen"
  grep -q "omarchy-overhaul-set-login $slug[,]" "$ROOT/etc/sudoers.d/omarchy-overhaul-login" || fail "$slug may dress the login screen"
  while read -r icon; do
    [[ -f $ROOT/icons/$(piece icons)/overhaul-$icon.svg || -f $ROOT/icons/$(piece icons)/overhaul-$icon.svg.tpl ]] || fail "$slug has a picture for its $icon icon"
    grep -q "^    $icon: " "$ROOT/shell/plugins/desktop-icons/DesktopIcons.qml" || fail "the desktop knows what $slug's $icon icon opens"
  done < <(jq -r '.desktop.icons[] | .id? // .' "$file")
  while read -r widget; do
    grep -rqs "\"id\": \"$widget\"" "$ROOT"/shell/plugins --include=*manifest.json || fail "$slug has only bar widgets there are" "$widget"
  done < <(jq -r '.bar.layout[][].id' "$file")
done
pass "every overhaul names pieces there are"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home" XDG_STATE_HOME="$tmp/home/.local/state" XDG_CONFIG_HOME="$tmp/home/.config" XDG_DATA_HOME="$tmp/home/.local/share" XDG_RUNTIME_DIR="$tmp" OMARCHY_PATH="$ROOT"
export PATH="$tmp/bin:$ROOT/bin:$PATH"
state="$HOME/.local/state/omarchy/current"
mkdir -p "$tmp/bin" "$state" "$HOME/.config/omarchy"

# What each piece does is tested where it is made. Here they only remember what was picked.
for name in omarchy-icons-set omarchy-hyprland-workspace-layout-default omarchy-theme-bg-set omarchy-restart-hyprctl omarchy-shell omarchy-notification-send sudo fc-cache; do
  printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/$name"
done
cat >"$tmp/bin/omarchy-theme-set" <<'SH'
#!/bin/bash
echo "$1" >"$HOME/.local/state/omarchy/current/theme.name"
SH
cat >"$tmp/bin/omarchy-icons-set" <<'SH'
#!/bin/bash
echo "$1" >"$HOME/icons"
SH
cat >"$tmp/bin/omarchy-icons-current" <<'SH'
#!/bin/bash
cat "$HOME/icons"
SH
cat >"$tmp/bin/omarchy-cursors" <<'SH'
#!/bin/bash
if [[ $1 == "set" ]]; then echo "$2" >"$HOME/cursors"; else cat "$HOME/cursors"; fi
SH
chmod +x "$tmp"/bin/*

echo gruvbox >"$state/theme.name"
echo arcade >"$HOME/icons"
echo kite >"$HOME/cursors"
echo '{"version":1,"idle":{"lock":600},"bar":{"position":"left","layout":{"left":[{"id":"omarchy.menu"}],"center":[],"right":[]}},"dock":{"visibility":"always","pinned":["foot"]}}' >"$HOME/.config/omarchy/shell.json"

desktop() { cat "$HOME/icons" "$HOME/cursors"; omarchy-screensaver-current; jq -S . "$HOME/.config/omarchy/shell.json"; }
omarchy-overhaul set "Omarchy 95" 2>/dev/null
before=$(jq -S '.shell' "$HOME/.local/state/omarchy/overhaul/before.json")
omarchy-overhaul off 2>/dev/null
start=$(desktop)

omarchy-overhaul set "Omarchy 95" 2>/dev/null
[[ $(omarchy-overhaul current) == "Omarchy 95" && $(<"$HOME/icons") == "omarchy-95" && $(omarchy-screensaver-current) == "pipes" ]] || fail "an overhaul sets its pieces"
[[ $(jq -r '.bar.position, .dock.pinned[0], .idle.lock' "$HOME/.config/omarchy/shell.json" | xargs) == "bottom foot 600" ]] || fail "an overhaul lays out the bar and leaves pinned apps and the rest of shell.json alone"
omarchy-overhaul set omiga-workbench 2>/dev/null
[[ $(jq -S '.shell' "$HOME/.local/state/omarchy/overhaul/before.json") == "$before" ]] || fail "a second overhaul keeps the desktop from before the first"
omarchy-overhaul off 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "gruvbox" && -z $(omarchy-overhaul current) ]] || fail "leaving brings back what was there"
[[ ! -e $HOME/.local/share/fonts/omarchy-overhaul ]] || fail "leaving takes the overhaul's fonts away"
pass "leaving an overhaul brings back the desktop from before the first one"

omarchy-overhaul set omac-os-x 2>/dev/null
echo nord >"$state/theme.name"
omarchy-overhaul off --keep-theme 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "nord" ]] || fail "another theme leaves the overhaul and stays"
! omarchy-overhaul set ../themes 2>/dev/null || fail "only a name of an overhaul is taken"
pass "picking another theme leaves the overhaul"
