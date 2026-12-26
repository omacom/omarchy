#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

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
export OMARCHY_PACKAGED_SKINS_PATH="$tmp/packaged" PATH="$tmp/bin:$ROOT/bin:$PATH"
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

# Two that came in packages.
for slug in box-95 bench; do
  packaged="$tmp/packaged/$slug"
  mkdir -p "$packaged"/{themes,icons,cursors,screensavers}/"$slug"
  touch "$packaged"/{preview.png,Login.qml,themes/"$slug"/colors.toml,screensavers/"$slug"/Screensaver.qml,cursors/"$slug"/default.svg.tpl}
done
pieces() { jq -c --arg name "$1" '{theme: $name, icons: $name, cursors: $name, screensaver: $name} + .'; }
pieces box-95 <<<'{"name":"Box 95","bar":{"position":"bottom","layout":{"left":[{"id":"omarchy.window-list"}]}},"dock":{"visibility":"off"}}' >"$tmp/packaged/box-95/skin.json"
pieces bench <<<'{"name":"Bench","bar":{"position":"top"}}' >"$tmp/packaged/bench/skin.json"

echo gruvbox >"$state/theme.name"
echo arcade >"$HOME/icons"
echo kite >"$HOME/cursors"
echo '{"version":1,"idle":{"lock":600},"bar":{"position":"left","layout":{"left":[{"id":"omarchy.menu"}],"center":[],"right":[]}},"dock":{"visibility":"always","pinned":["foot"]}}' >"$HOME/.config/omarchy/shell.json"

layouts="$XDG_STATE_HOME/omarchy/workspace-layouts"
mkdir -p "$layouts"
echo 'o.workspace_mode({ workspace = "3", mode = "scrolling" })' >"$layouts/3.lua"
printf '#!/bin/bash\nrm -f "%s"/*.lua; echo "$1" >"%s/default.lua"; echo busy >"%s/5.lua"\n' "$layouts" "$layouts" "$layouts" >"$tmp/bin/omarchy-hyprland-workspace-layout-default"

[[ $(omarchy-skin list | xargs) == "Omarchy Bench Box 95" && $(OMARCHY_PACKAGED_SKINS_PATH=$tmp/none omarchy-skin list 2>&1) == "Omarchy" ]] || fail "the skins there are packages for are listed"

desktop() { cat "$HOME/icons" "$HOME/cursors"; tail -n +1 "$layouts"/*; omarchy-screensaver-current; jq -S . "$HOME/.config/omarchy/shell.json"; }
omarchy-skin set "Box 95" 2>/dev/null
[[ ! -e $layouts/3.lua ]] || fail "the stub drops workspace layouts, as a new default does"
[[ ! -e $layouts/5.lua ]] || fail "windows already open take the skin's layout too"
before=$(jq -S '.shell' "$HOME/.local/state/omarchy/skin/before.json")
omarchy-skin set Omarchy 2>/dev/null
[[ $(<"$layouts/3.lua") == *'"3", mode = "scrolling"'* && ! -e $layouts/default.lua ]] || fail "leaving brings back the layouts of single workspaces"
start=$(desktop)

omarchy-skin set "Box 95" 2>/dev/null
[[ $(omarchy-skin current) == "Box 95" && $(<"$HOME/icons") == "box-95" && $(omarchy-screensaver-current) == "box-95" ]] || fail "a skin sets its pieces"
[[ $(jq -r '.bar.position, .dock.pinned[0], .idle.lock' "$HOME/.config/omarchy/shell.json" | xargs) == "bottom foot 600" ]] || fail "a skin lays out the bar and leaves pinned apps and the rest of shell.json alone"
omarchy-skin set "bench" 2>/dev/null
[[ $(jq -S '.shell' "$HOME/.local/state/omarchy/skin/before.json") == "$before" ]] || fail "a second skin keeps the desktop from before the first"
omarchy-skin set Omarchy 2>/dev/null
[[ $(desktop) == "$start" && $(<"$state/theme.name") == "gruvbox" && $(omarchy-skin current) == "Omarchy" ]] || fail "leaving brings back what was there"
[[ ! -e $HOME/.local/share/fonts/omarchy-skin ]] || fail "leaving takes the skin's fonts away"
pass "leaving a skin brings back the desktop from before the first one"

omarchy-skin set "Box 95" 2>/dev/null
echo "$tmp/a-skin-since-removed" >"$state/skin"
omarchy-skin set Omarchy 2>/dev/null
[[ $(desktop) == "$start" && $(omarchy-skin current) == "Omarchy" ]] || fail "leaving needs nothing of the skin itself"

omarchy-skin set bench 2>/dev/null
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
tiny='{"name":"Tiny Computer 2.0","theme":"charcoal","icons":"bits","cursors":"hand","screensaver":"drift"}'
echo "$tiny" >"$repo/skin.json"
touch "$repo"/themes/{beige,charcoal}/colors.toml "$repo"/{icons/bits/foot.svg,cursors/hand/default.svg.tpl,screensavers/drift/Screensaver.qml,fonts/tiny.otf,preview.png,Login.qml}
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com
git -C "$repo" init -q && git -C "$repo" add . && git -C "$repo" commit -qm one

offered() { { omarchy-theme-list --folders; omarchy-icons-list; "$ROOT/bin/omarchy-cursors" list; omarchy-screensaver-list; } | xargs; }
everything=$(offered)
[[ $everything == *nord* && $everything == *Papercraft* && $everything == *Kite* && $everything == *medusa* && $everything != *box-95* ]] ||
  fail "without a skin, Omarchy's own pieces are offered and no skin's" "$everything"

! omarchy-skin install "$repo" </dev/null >/dev/null 2>&1 || fail "a skin's code is not installed unasked"
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/sudo"
! omarchy-skin install "$repo" --yes >/dev/null 2>&1 && [[ ! -e $HOME/.config/omarchy/skins/tiny-computer-2-0 ]] || fail "a skin is not installed without the password"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/sudo"
omarchy-skin install "$repo" --yes >/dev/null 2>&1 || fail "a skin installs from a git repository"
[[ $(omarchy-skin current) == "Tiny Computer 2.0" && $(omarchy-skin list) == *"Tiny Computer 2.0"* ]] || fail "an installed skin is listed and in use"
[[ "$(<"$state/theme.name") $(<"$HOME/icons") $(<"$HOME/cursors") $(omarchy-screensaver-current)" == "charcoal bits hand drift" ]] ||
  fail "a skin starts with the pieces it names"
[[ $(jq -r '.bar.position' "$HOME/.config/omarchy/shell.json") == "left" ]] || fail "a skin without a bar of its own keeps the user's"
[[ $(offered) == "beige charcoal Bits Hand drift" ]] || fail "only a skin's own pieces are offered while it is on" "$(offered)"
[[ $(readlink -f "$(omarchy-theme-dir beige)") == "$HOME/.config/omarchy/skins/tiny-computer-2-0/themes/beige" && -e $HOME/.local/share/fonts/omarchy-skin/tiny.otf ]] || fail "a skin's themes and fonts are its own"
! omarchy-theme-install "$repo" >/dev/null 2>&1 || fail "nothing is installed among pieces a skin hides"
mkdir -p "$HOME/.config/omarchy/icons/bits"
! omarchy-icons-remove bits >/dev/null 2>&1 && [[ -d $HOME/.config/omarchy/icons/bits ]] || fail "the user's own are not removed while a skin hides them"
rmdir "$HOME/.config/omarchy/icons/bits"
! omarchy-skin install "$repo" --yes >/dev/null 2>&1 || fail "an installed skin is not written over"

mkdir "$repo/themes/avocado"
touch "$repo/themes/avocado/colors.toml"
git -C "$repo" add . && git -C "$repo" commit -qm two
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/sudo"
! omarchy-skin update >/dev/null 2>&1 && [[ $(omarchy-theme-list --folders | xargs) == "beige charcoal" ]] || fail "a skin is not updated without the password"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/sudo"
omarchy-skin update >/dev/null 2>&1 || fail "an installed skin updates"
[[ $(omarchy-theme-list --folders | xargs) == "avocado beige charcoal" ]] || fail "an update brings what is new"
git -C "$repo" mv screensavers/drift screensavers/drifting && git -C "$repo" commit -qm three
! omarchy-skin update >/dev/null 2>&1 && [[ $(omarchy-screensaver-current) == "drift" && -d $HOME/.config/omarchy/skins/tiny-computer-2-0/screensavers/drift ]] || fail "an update that lacks a piece is undone"
git -C "$repo" reset -q --hard HEAD~

skin="$HOME/.config/omarchy/skins/tiny-computer-2-0"
ln -sfn "$tmp/a-picture-since-renamed" "$state/background"
printf '#!/bin/bash\ntouch "$HOME/next-background"\n' >"$tmp/bin/omarchy-theme-bg-next"
chmod +x "$tmp/bin/omarchy-theme-bg-next"
omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1
[[ -e $HOME/next-background ]] || fail "a wallpaper an update took away is replaced"
omarchy-skin set Omarchy >/dev/null 2>&1
[[ $(offered) == "$everything" ]] || fail "leaving a skin brings every other piece back" "$(offered)"
for part in theme icons cursors screensaver workspaces; do
  jq --arg part "$part" '.[$part] = "missing"' <<<"$tiny" >"$skin/skin.json"
  ! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 && [[ ! -e $state/skin && ! -e $HOME/.local/state/omarchy/skin/before.json ]] || fail "invalid $part must be refused before the switch"
done
echo "$tiny" >"$skin/skin.json"
mv "$skin/Login.qml" "$tmp/Login.qml"
! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 && [[ ! -e $state/skin ]] || fail "a skin without a login screen is refused"
mv "$tmp/Login.qml" "$skin/Login.qml"
mkdir "$skin/themes/long-gone"
touch "$skin/themes/long-gone/colors.toml"
jq '.theme = "long-gone"' <<<"$tiny" >"$skin/skin.json"
! omarchy-skin set "Tiny Computer 2.0" >/dev/null 2>&1 || fail "a failed theme switch must fail the skin switch"
omarchy-skin set Omarchy >/dev/null 2>&1

omarchy-skin remove "Tiny Computer 2.0" >/dev/null 2>&1
[[ $(desktop) == "$start" && $(offered) == "$everything" && -z $(ls -A "$HOME/.config/omarchy/skins") ]] || fail "removing a skin leaves it, and nothing of it behind"
omarchy-skin set bench >/dev/null 2>&1
mv "$tmp/packaged/bench" "$tmp/bench"
[[ $(offered) == "$everything" ]] || fail "a skin whose package went hides nothing" "$(offered)"
omarchy-skin set Omarchy >/dev/null 2>&1
! omarchy-skin remove box-95 >/dev/null 2>&1 || fail "a skin Omarchy ships is not removed"
pass "a self-contained skin installs from git, hides everything but its own pieces, updates and goes"
