#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for file in "$ROOT"/makeovers/*/makeover.json; do
  slug=$(basename "$(dirname "$file")")
  piece() { jq -r ".$1" "$file"; }
  [[ $(piece name | tr '[:upper:] ' '[:lower:]-') == "$slug" ]] || fail "$slug is set by the name it is listed under"
  [[ -f $ROOT/themes/$(piece theme)/colors.toml ]] || fail "$slug names a theme there is"
  [[ -d $ROOT/icons/$(piece icons) ]] || fail "$slug names an icon set there is"
  [[ -d $ROOT/default/cursors/sets/$(piece cursors) ]] || fail "$slug names a cursor set there is"
  [[ -d $ROOT/default/screensavers/$(piece screensaver) ]] || fail "$slug names a screensaver there is"
  [[ -n $(piece greeting.title) && $(piece greeting.title) != "null" ]] || fail "$slug has something to say for itself"
  [[ -f $ROOT/makeovers/$slug/Login.qml ]] || fail "$slug draws the login screen"
  grep -q "omarchy-makeover-set-login $slug[,]" "$ROOT/etc/sudoers.d/omarchy-makeover-login" || fail "$slug may dress the login screen"
  while read -r icon; do
    [[ -f $ROOT/icons/$(piece icons)/makeover-$icon.svg || -f $ROOT/icons/$(piece icons)/makeover-$icon.svg.tpl ]] || fail "$slug has a picture for its $icon icon"
    grep -q "^    $icon: " "$ROOT/shell/plugins/desktop-icons/DesktopIcons.qml" || fail "the desktop knows what $slug's $icon icon opens"
  done < <(jq -r '.desktop.icons[] | .id? // .' "$file")
  while read -r widget; do
    grep -rqs "\"id\": \"$widget\"" "$ROOT"/shell/plugins --include=*manifest.json || fail "$slug has only bar widgets there are" "$widget"
  done < <(jq -r '.bar.layout[][].id' "$file")
done
pass "every makeover names pieces there are"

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

layouts="$XDG_STATE_HOME/omarchy/workspace-layouts"
mkdir -p "$layouts"
echo 'o.workspace_mode({ workspace = "3", mode = "scrolling" })' >"$layouts/3.lua"
printf '#!/bin/bash\nrm -f "%s"/*.lua; echo "$1" >"%s/default.lua"\n' "$layouts" "$layouts" >"$tmp/bin/omarchy-hyprland-workspace-layout-default"

desktop() { cat "$HOME/icons" "$HOME/cursors"; tail -n +1 "$layouts"/*; omarchy-screensaver-current; jq -S . "$HOME/.config/omarchy/shell.json"; }
omarchy-makeover set "Omarchy 95" 2>/dev/null
[[ ! -e $layouts/3.lua ]] || fail "the stub drops workspace layouts, as a new default does"
before=$(jq -S '.shell' "$HOME/.local/state/omarchy/makeover/before.json")
omarchy-makeover off 2>/dev/null
[[ $(<"$layouts/3.lua") == *'"3", mode = "scrolling"'* && ! -e $layouts/default.lua ]] || fail "leaving brings back the layouts of single workspaces"
start=$(desktop)

omarchy-makeover set "Omarchy 95" 2>/dev/null
[[ $(omarchy-makeover current) == "Omarchy 95" && $(<"$HOME/icons") == "omarchy-95" && $(omarchy-screensaver-current) == "pipes" ]] || fail "a makeover sets its pieces"
[[ $(jq -r '.bar.position, .dock.pinned[0], .idle.lock' "$HOME/.config/omarchy/shell.json" | xargs) == "bottom foot 600" ]] || fail "a makeover lays out the bar and leaves pinned apps and the rest of shell.json alone"
omarchy-makeover set omiga-workbench 2>/dev/null
[[ $(jq -S '.shell' "$HOME/.local/state/omarchy/makeover/before.json") == "$before" ]] || fail "a second makeover keeps the desktop from before the first"
omarchy-makeover off 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "gruvbox" && -z $(omarchy-makeover current) ]] || fail "leaving brings back what was there"
[[ ! -e $HOME/.local/share/fonts/omarchy-makeover ]] || fail "leaving takes the makeover's fonts away"
pass "leaving a makeover brings back the desktop from before the first one"

# What cannot come back yet is kept, to be tried again.
omarchy-makeover set "Omarchy 95" 2>/dev/null
mv "$tmp/bin/omarchy-icons-set" "$tmp/icons-set"
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/omarchy-icons-set"
chmod +x "$tmp/bin/omarchy-icons-set"
! omarchy-makeover off 2>/dev/null || fail "leaving says when something did not come back"
mv "$tmp/icons-set" "$tmp/bin/omarchy-icons-set"
[[ $(omarchy-makeover current) == "Omarchy 95" ]] || fail "a makeover that could not be left is still in use"
echo a-makeover-since-removed >"$state/makeover"
omarchy-makeover off 2>/dev/null
[[ $(desktop) == "$start" && -z $(omarchy-makeover current) ]] || fail "leaving can be tried again, and needs nothing of the makeover itself"

omarchy-makeover set "Omarchy 95" 2>/dev/null
echo nord >"$state/theme.name"
mv "$tmp/bin/omarchy-icons-set" "$tmp/icons-set"
cp "$tmp/bin/omarchy-restart-hyprctl" "$tmp/bin/omarchy-icons-set"
echo 'exit 1' >"$tmp/bin/omarchy-icons-set"
! omarchy-makeover off --keep-theme 2>/dev/null || fail "leaving for another theme says when something did not come back"
mv "$tmp/icons-set" "$tmp/bin/omarchy-icons-set"
omarchy-makeover set omiga-workbench 2>/dev/null
omarchy-makeover off 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "nord" ]] || fail "trying again keeps the theme that was picked, even after another makeover"
echo gruvbox >"$state/theme.name"
pass "leaving a makeover keeps what was there until all of it is back"

omarchy-makeover set omac-os-x 2>/dev/null
cp "$HOME/.config/omarchy/shell.json" "$tmp/shell.json"
jq '.dock.pinned += ["omacalc"]' "$tmp/shell.json" >"$HOME/.config/omarchy/shell.json"
jq '.theme = "long-gone" | .icons = "long-gone"' "$HOME/.local/state/omarchy/makeover/before.json" >"$tmp/before.json"
cp "$tmp/before.json" "$HOME/.local/state/omarchy/makeover/before.json"
omarchy-makeover off 2>/dev/null || fail "a theme and icons removed since do not keep a makeover in use"
[[ -z $(omarchy-makeover current) && $(<"$HOME/icons") == "original" ]] || fail "the original icons stand in for ones removed since"
[[ $(jq -r '.dock | "\(.visibility) \(.pinned | join(","))"' "$HOME/.config/omarchy/shell.json") == "always foot,omacalc" ]] || fail "apps pinned while a makeover is on stay pinned"
echo arcade >"$HOME/icons"
jq '.dock.pinned = ["foot"]' "$HOME/.config/omarchy/shell.json" >"$tmp/shell.json"
cp "$tmp/shell.json" "$HOME/.config/omarchy/shell.json"
pass "leaving a makeover keeps pinned apps, and does without what was removed since"

omarchy-makeover set omac-os-x 2>/dev/null
echo nord >"$state/theme.name"
omarchy-makeover off --keep-theme 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "nord" ]] || fail "another theme leaves the makeover and stays"
! omarchy-makeover set ../themes 2>/dev/null || fail "only a name of a makeover is taken"
pass "picking another theme leaves the makeover"
