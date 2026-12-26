#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for file in "$ROOT"/skins/*/skin.json; do
  dir=$(dirname "$file")
  slug=$(basename "$dir")
  piece() { jq -r ".$1" "$file"; }
  [[ $(piece name | tr '[:upper:] ' '[:lower:]-') == "$slug" ]] || fail "$slug is set by the name it is listed under"
  [[ -f $dir/themes/$(piece theme)/colors.toml ]] || fail "$slug names a theme there is"
  [[ -d $dir/icons/$(piece icons) ]] || fail "$slug names an icon set there is"
  [[ -d $dir/cursors/$(piece cursors) ]] || fail "$slug names a cursor set there is"
  [[ -f $dir/screensavers/$(piece screensaver)/Screensaver.qml ]] || fail "$slug names a screensaver there is"
  [[ $(piece workspaces) =~ ^(dwindle|floating|scrolling)$ ]] || fail "$slug lays workspaces out a way there is"
  [[ -n $(piece greeting.title) && $(piece greeting.title) != "null" ]] || fail "$slug has something to say for itself"
  [[ -f $dir/preview.png ]] || fail "$slug has a picture to be picked by"
  [[ -f $ROOT/skins/$slug/Login.qml ]] || fail "$slug draws the login screen"
  grep -q "omarchy-skin-set-login $slug[,]" "$ROOT/etc/sudoers.d/omarchy-skin-login" || fail "$slug may dress the login screen"
  for font in "$dir"/fonts/*.tt[cf]; do
    [[ ! -f $font ]] || grep -qE "^(icon-)?file *= \"${font##*/}\"" "$dir"/themes/*/shell.toml || fail "$slug names its font's file, or a running shell never sees it" "$font"
  done
  while read -r icon; do
    [[ -f $dir/icons/$(piece icons)/skin-$icon.svg || -f $dir/icons/$(piece icons)/skin-$icon.svg.tpl ]] || fail "$slug has a picture for its $icon icon"
    grep -q "^    $icon: " "$ROOT/shell/plugins/desktop-icons/DesktopIcons.qml" || fail "the desktop knows what $slug's $icon icon opens"
  done < <(jq -r '.desktop.icons[] | .id? // .' "$file")
  while read -r widget; do
    grep -rqs "\"id\": \"$widget\"" "$ROOT"/shell/plugins --include=*manifest.json || fail "$slug has only bar widgets there are" "$widget"
  done < <(jq -r '.bar.layout[][].id' "$file")
done
pass "every skin holds the pieces it names"

login_skin="$ROOT/bin/omarchy-skin-set-login"
status=0
"$login_skin" -p >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "the login helper starts in privileged Bash and rejects an invalid skin"
status=0
/usr/bin/bash "$login_skin" -p >/dev/null 2>&1 || status=$?
(( status == 126 )) || fail "the login helper refuses ordinary Bash even with -p as an argument"
pass "the login helper requires privileged Bash at startup"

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
[[ $1 != "long-gone" ]] && echo "$1" >"$HOME/.local/state/omarchy/current/theme.name"
SH
cat >"$tmp/bin/omarchy-icons-set" <<'SH'
#!/bin/bash
[[ $1 != "long-gone" ]] && echo "$1" >"$HOME/icons"
SH
cat >"$tmp/bin/omarchy-icons-current" <<'SH'
#!/bin/bash
cat "$HOME/icons"
SH
cat >"$tmp/bin/omarchy-cursors" <<'SH'
#!/bin/bash
if [[ $1 == "set" ]]; then echo "$2" >"$HOME/cursors"; elif [[ $1 == "list" ]]; then "$OMARCHY_PATH/bin/omarchy-cursors" list; else cat "$HOME/cursors"; fi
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
omarchy-skin set "Omarchy 95" 2>/dev/null
[[ ! -e $layouts/3.lua ]] || fail "the stub drops workspace layouts, as a new default does"
before=$(jq -S '.shell' "$HOME/.local/state/omarchy/skin/before.json")
omarchy-skin set Omarchy 2>/dev/null
[[ $(<"$layouts/3.lua") == *'"3", mode = "scrolling"'* && ! -e $layouts/default.lua ]] || fail "leaving brings back the layouts of single workspaces"
start=$(desktop)

omarchy-skin set "Omarchy 95" 2>/dev/null
[[ $(omarchy-skin current) == "Omarchy 95" && $(<"$HOME/icons") == "omarchy-95" && $(omarchy-screensaver-current) == "pipes" ]] || fail "a skin sets its pieces"
[[ $(jq -r '.bar.position, .dock.pinned[0], .idle.lock' "$HOME/.config/omarchy/shell.json" | xargs) == "bottom foot 600" ]] || fail "a skin lays out the bar and leaves pinned apps and the rest of shell.json alone"
omarchy-skin set "omiga workbench" 2>/dev/null
[[ $(jq -S '.shell' "$HOME/.local/state/omarchy/skin/before.json") == "$before" ]] || fail "a second skin keeps the desktop from before the first"
omarchy-skin set Omarchy 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "gruvbox" && $(omarchy-skin current) == "Omarchy" ]] || fail "leaving brings back what was there"
[[ ! -e $HOME/.local/share/fonts/omarchy-skin ]] || fail "leaving takes the skin's fonts away"
pass "leaving a skin brings back the desktop from before the first one"

omarchy-skin set "Omarchy 95" 2>/dev/null
echo "$tmp/a-skin-since-removed" >"$state/skin"
omarchy-skin set Omarchy 2>/dev/null
[[ $(desktop) == "$start" && $(omarchy-skin current) == "Omarchy" ]] || fail "leaving needs nothing of the skin itself"

omarchy-skin set omac-os-x 2>/dev/null
cp "$HOME/.config/omarchy/shell.json" "$tmp/shell.json"
jq '.dock.pinned += ["omacalc"]' "$tmp/shell.json" >"$HOME/.config/omarchy/shell.json"
jq '.theme = "long-gone" | .icons = "long-gone"' "$HOME/.local/state/omarchy/skin/before.json" >"$tmp/before.json"
cp "$tmp/before.json" "$HOME/.local/state/omarchy/skin/before.json"
omarchy-skin set Omarchy 2>/dev/null || fail "a theme and icons removed since do not keep a skin in use"
[[ $(omarchy-skin current) == "Omarchy" && $(<"$HOME/icons") == "original" && $(<"$state/theme.name") == "tokyo-night" ]] || fail "Omarchy's own theme and icons stand in for ones removed since"
[[ $(jq -r '.dock | "\(.visibility) \(.pinned | join(","))"' "$HOME/.config/omarchy/shell.json") == "always foot,omacalc" ]] || fail "apps pinned while a skin is on stay pinned"
echo arcade >"$HOME/icons"
jq '.dock.pinned = ["foot"]' "$HOME/.config/omarchy/shell.json" >"$tmp/shell.json"
cp "$tmp/shell.json" "$HOME/.config/omarchy/shell.json"
pass "leaving a skin keeps pinned apps, and does without what was removed since"

! omarchy-skin set ../themes 2>/dev/null || fail "only a name of a skin is taken"

# One that holds everything itself, shared as a git repository.
repo="$tmp/omarchy-tiny-skin"
mkdir -p "$repo"/{themes/{beige,charcoal},icons/bits,cursors/hand,screensavers/drift,fonts}
echo '{"name":"Tiny Computer 2.0","theme":"charcoal"}' >"$repo/skin.json"
touch "$repo"/themes/{beige,charcoal}/colors.toml "$repo"/{icons/bits/foot.svg,cursors/hand/default.svg.tpl,screensavers/drift/Screensaver.qml,fonts/tiny.otf,preview.png}
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com
git -C "$repo" init -q && git -C "$repo" add . && git -C "$repo" commit -qm one

offered() { { omarchy-theme-list --folders; omarchy-icons-list; "$ROOT/bin/omarchy-cursors" list; omarchy-screensaver-list; } | xargs; }
everything=$(offered)
[[ $everything == *nord* && $everything == *Papercraft* && $everything == *Kite* && $everything == *medusa* && $everything != *omarchy-95* && $everything != *pipes* ]] ||
  fail "without a skin, Omarchy's own pieces are offered and no skin's" "$everything"

! omarchy-skin install "$repo" </dev/null >/dev/null 2>&1 || fail "a skin's code is not installed unasked"
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/sudo"
! omarchy-skin install "$repo" --yes >/dev/null 2>&1 && [[ ! -e $HOME/.config/omarchy/skins/tiny-computer-2-0 ]] || fail "a skin is not installed without the password"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/sudo"
omarchy-skin install "$repo" --yes >/dev/null 2>&1 || fail "a skin installs from a git repository"
[[ $(omarchy-skin current) == "Tiny Computer 2.0" && $(omarchy-skin list) == *"Tiny Computer 2.0"* ]] || fail "an installed skin is listed and in use"
[[ "$(<"$state/theme.name") $(<"$HOME/icons") $(<"$HOME/cursors") $(omarchy-screensaver-current)" == "charcoal bits hand drift" ]] ||
  fail "a skin starts with the pieces it names, or its first"
[[ $(jq -r '.bar.position' "$HOME/.config/omarchy/shell.json") == "left" ]] || fail "a skin without a bar of its own keeps the user's"
[[ $(offered) == "beige charcoal Bits Hand drift" ]] || fail "only a skin's own pieces are offered while it is on" "$(offered)"
[[ $(omarchy-theme-dir beige) == "$HOME/.config/omarchy/skins/tiny-computer-2-0/themes/beige" && -e $HOME/.local/share/fonts/omarchy-skin/tiny.otf ]] || fail "a skin's themes and fonts are its own"
! omarchy-theme-install "$repo" >/dev/null 2>&1 || fail "nothing is installed among pieces a skin hides"
mkdir -p "$HOME/.config/omarchy/themes/charcoal"
[[ -z $(omarchy-theme-list --user) ]] || fail "the picker offers no personal theme for deletion under a skin"
! omarchy-theme-remove charcoal >/dev/null 2>&1 && [[ -d $HOME/.config/omarchy/themes/charcoal ]] || fail "removing a skin theme would delete the user's namesake"
! omarchy-skin install "$repo" --yes >/dev/null 2>&1 || fail "an installed skin is not written over"

mkdir "$repo/themes/avocado"
touch "$repo/themes/avocado/colors.toml"
git -C "$repo" add . && git -C "$repo" commit -qm two
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/sudo"
! omarchy-skin update >/dev/null 2>&1 && [[ $(omarchy-theme-list --folders | xargs) == "beige charcoal" ]] || fail "a skin is not updated without the password"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/sudo"
omarchy-skin update >/dev/null 2>&1 || fail "an installed skin updates"
[[ $(omarchy-theme-list --folders | xargs) == "avocado beige charcoal" ]] || fail "an update brings what is new"

skin="$HOME/.config/omarchy/skins/tiny-computer-2-0"
ln -sfn "$tmp/a-picture-since-renamed" "$state/background"
printf '#!/bin/bash\ntouch "$HOME/next-background"\n' >"$tmp/bin/omarchy-theme-bg-next"
chmod +x "$tmp/bin/omarchy-theme-bg-next"
omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1
[[ -e $HOME/next-background ]] || fail "a wallpaper an update took away is replaced"
omarchy-skin set Omarchy >/dev/null 2>&1
[[ $(omarchy-theme-list --user) == "charcoal" ]] && omarchy-theme-remove charcoal >/dev/null || fail "leaving the skin makes the personal theme removable again"
echo '{"name":"Tiny Computer 2.0","theme":"plaid"}' >"$skin/skin.json"
! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 && [[ $(desktop) == "$start" && $(omarchy-skin current) == "Omarchy" ]] || fail "a skin that names a theme it lacks changes nothing"
for part in icons cursors screensaver workspaces; do
  jq -n --arg part "$part" '{name:"Tiny Computer 2.0", ($part):"missing"}' >"$skin/skin.json"
  ! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 && [[ ! -e $state/skin && ! -e $HOME/.local/state/omarchy/skin/before.json ]] || fail "invalid $part must be refused before the switch"
done
mkdir "$skin/themes/long-gone"
echo '{"name":"Tiny Computer 2.0","theme":"long-gone"}' >"$skin/skin.json"
! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 || fail "a failed theme switch must fail the skin switch"
omarchy-skin set Omarchy >/dev/null 2>&1

omarchy-skin remove "Tiny Computer 2.0" >/dev/null 2>&1
[[ $(desktop) == "$start" && $(offered) == "$everything" && -z $(ls -A "$HOME/.config/omarchy/skins") ]] || fail "removing a skin leaves it, and nothing of it behind"
! omarchy-skin remove omarchy-95 >/dev/null 2>&1 || fail "a skin Omarchy ships is not removed"
pass "a self-contained skin installs from git, hides everything but its own pieces, updates and goes"
