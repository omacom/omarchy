#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home" PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_THEME_HEADLESS=1
state="$HOME/.local/state/omarchy/current"
stock="$ROOT/default/cursors/sets"
user="$HOME/.config/omarchy/cursors"
mkdir -p "$state/theme" "$tmp/bin"
cp "$ROOT/themes/tokyo-night/colors.toml" "$state/theme"
printf '#!/bin/bash\necho "$*" >>"$HOME/systemctl-calls"\ncat "$HOME/session" 2>/dev/null\n' >"$tmp/bin/systemctl"
chmod +x "$tmp/bin/systemctl"

omarchy-theme-set-cursors
[[ $(omarchy-cursors current) == "Adwaita" && ! -e $state/cursors.theme ]] || fail "no pick leaves the desktop alone"
omarchy-cursors set Kite
first=$(<"$state/cursors.theme")
icons="$HOME/.local/share/icons"
ln "$icons/$first/cursors/default" "$tmp/first"
cp "$ROOT/themes/rose-pine/colors.toml" "$state/theme"
omarchy-theme-set-cursors
second=$(<"$state/cursors.theme")
[[ $first != "$second" && $(omarchy-cursors current --id) == "kite" ]] || fail "recolor changes the app-facing name only"
! cmp -s "$tmp/first" "$icons/$second/cursors/left_ptr" || fail "palette changes the pixels"
cp "$ROOT/themes/tokyo-night/colors.toml" "$state/theme"
omarchy-theme-set-cursors
[[ $tmp/first -ef $icons/$(<"$state/cursors.theme")/cursors/default ]] || fail "returning to a palette reuses its render"
pass "a cursor choice survives recoloring and returning to a cached theme"

# The account setup seeds the default for a new account only.
seed_theme() {
  HOME="$1" XDG_DATA_HOME="$1/.local/share" XDG_CONFIG_HOME="$1/.config" OMARCHY_SETUP_CONTEXT=provision-owner bash -eE "$ROOT/install/user/theme.sh" >"$tmp/seed.log" 2>&1
}
seed_theme "$tmp/new" || fail "the account setup finishes for a new account" "$(<"$tmp/seed.log")"
new="$tmp/new/.local/state/omarchy/current"
[[ $(<"$new/cursors.name") == "kite" && -s $tmp/new/.local/share/icons/$(<"$new/cursors.theme")/cursors/default ]] || fail "a new account starts on Kite" "$(<"$tmp/seed.log")"
cp -a "$tmp/new" "$tmp/old"
rm "$tmp/old/.local/state/omarchy/current/"cursors.{name,theme}
seed_theme "$tmp/old" || fail "the account setup finishes for an existing account" "$(<"$tmp/seed.log")"
[[ ! -e $tmp/old/.local/state/omarchy/current/cursors.name ]] || fail "the account setup leaves an existing account to the migration"
pass "Kite is drawn for a new account only"

# Compare the actual opaque pixels at 1x. A high-contrast palette alone
# misses outlines lost to antialiasing at the smallest size.
PYTHONPATH="$ROOT/default/cursors" /usr/bin/python -B - <<'PY'
from render import ALIASES, ICONS, STOCK, luminance, palette, render
import os, struct
from pathlib import Path

for theme in Path(os.environ["ROOT"]).glob("themes/*/colors.toml"):
  colors = palette(theme.parent)
  light, dark = sorted((luminance(colors["body"]), luminance(colors["edge"])), reverse=True)
  assert (light+.05)/(dark+.05) >= 7, theme
  a, b = sorted((luminance(colors["accent"]), luminance(colors["edge"])))
  assert (b+.05)/(a+.05) >= 4.5, theme
  for folder in STOCK.iterdir():
    cursors = ICONS / render(folder, colors) / "cursors"
    for shape in ALIASES:
      data = (cursors/shape).read_bytes()
      magic, _, _, count = struct.unpack_from("<4sIII", data)
      assert magic == b"Xcur"
      sizes = set()
      for kind, size, offset in struct.iter_unpack("<III", data[16:16+12*count]):
        w, h, x, y, delay = struct.unpack_from("<5I", data, offset+16)
        assert kind == 0xfffd0002 and w == h == size and x < w and y < h
        sizes.add(size)
        if size == 24:
          pixels = data[offset+36:offset+36+4*w*h]
          for role in ("body", "edge"):
            color = bytes.fromhex(colors[role][1:])[::-1] + b"\xff"
            assert color in pixels, (theme, folder, shape, role)
      assert {24,32,48,64,96} <= sizes
      if shape in ("wait", "progress"):
        assert count > len(sizes) and delay > 0
PY
pass "every shipped shape stays outlined at 24 px across shipped palettes and includes HiDPI sizes"

# Snapshot a real local fixture, including a shape absent from the source.
repo="$tmp/omarchy-test-cursors"
git init -q "$repo"
cp "$stock/kite/default.svg.tpl" "$repo/"
echo 'default = [3, 2]' >"$repo/cursors.toml"
fixture() {
  git -C "$repo" add .
  git -C "$repo" -c user.name=Fixture -c user.email=fixture@example.org commit -qm fixture
}
fixture
omarchy-cursors install "$repo"
[[ $(omarchy-cursors current) == "Test" && -s $icons/$(<"$state/cursors.theme")/cursors/xterm ]] || fail "incomplete set has visible legacy aliases"
! omarchy-cursors install "$repo" || fail "install preserves existing sets"
! omarchy-cursors remove "../cursors" || fail "remove refuses paths"
! omarchy-cursors set "../test" || fail "set refuses paths"
echo '<svg' >"$user/test/default.svg.tpl"
! omarchy-theme-set-cursors || fail "malformed selected SVG is rejected"
[[ $(<"$state/cursors.theme") == "Adwaita" ]] || fail "invalid data restores Adwaita"
printf '#!/bin/bash\n[[ $2 == "Test" ]] && echo "$2"\n' >"$tmp/bin/omarchy-menu-select"
chmod +x "$tmp/bin/omarchy-menu-select"
omarchy-cursors remove
[[ $(omarchy-cursors current) == "Kite" && ! -e $user/test ]] || fail "remove goes back to the default set"
mkdir "$user/pixel" "$user/pixel-"
printf '#!/bin/bash\necho "Pixel "\n' >"$tmp/bin/omarchy-menu-select"
omarchy-cursors remove
[[ -d $user/pixel && ! -e $user/pixel- ]] || fail "remove deletes the set that was picked"
rmdir "$user/pixel"
! omarchy-cursors remove || fail "remove has nothing to offer without extra sets"
ln -s /etc/passwd "$repo/link"
fixture
! omarchy-cursors install "$repo" || fail "reject repository symlinks"
[[ ! -e $user/test ]] || fail "failed install leaves no set"
pass "git installation, fallback and removal never follow untrusted paths"

mkdir "$user/bad"
cp "$repo/cursors.toml" "$user/bad"
for payload in '<script/>' '<image href="file:///tmp/test"/>' '<path fill="url(http://example.org)" d="M1 1H20V20Z"/>' '<path fill="none" d="M0 0"/>'; do
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">%s</svg>\n' "$payload" >"$user/bad/default.svg.tpl"
  ! omarchy-cursors set bad || fail "unsafe or invisible cursor accepted"
done
sed 's/0 0 24 24/0 0 99999 99999/' "$repo/default.svg.tpl" >"$user/bad/default.svg.tpl"
! omarchy-cursors set bad || fail "oversized canvas"
cp "$repo/default.svg.tpl" "$user/bad/"
echo 'default = [24, 1]' >"$user/bad/cursors.toml"
! omarchy-cursors set bad || fail "hotspot outside the canvas"
pass "unsafe SVG, empty frames and bad hotspots are refused"

# Installed themes are offered as they are, and only under plain names.
for name in Plain-Theme "Odd'Name" Broken; do
  mkdir -p "$icons/$name/cursors"
  cp /usr/share/icons/Adwaita/cursors/default "$icons/$name/cursors/"
done
echo Xcur >"$icons/Broken/cursors/default"
printf '#!/bin/bash\n' >"$tmp/bin/omarchy-menu-images"
chmod +x "$tmp/bin/omarchy-menu-images"
listed=$(omarchy-cursors list)
[[ $listed == *"Plain Theme"* && $listed != *Odd* ]] || fail "only plain installed theme names are listed"
! omarchy-cursors set "Odd'Name" || fail "unsafe installed theme name refused"
omarchy-cursors set "Plain Theme"
cp "$ROOT/themes/rose-pine/colors.toml" "$state/theme"
omarchy-theme-set-cursors
[[ $(<"$state/cursors.theme") == "Plain-Theme" && $(omarchy-cursors current) == "Plain Theme" ]] || fail "installed theme is used by name across theme switches"
omarchy-cursors switcher 2>"$tmp/switcher.err"
[[ -s $HOME/.cache/omarchy/cursors-selector/Plain-Theme.png && ! -e $HOME/.cache/omarchy/cursors-selector/Broken.png ]] || fail "installed themes get previews and a corrupt one is skipped"
rm -r "$icons/Plain-Theme" "$icons/Broken"
! omarchy-theme-set-cursors || fail "an uninstalled theme is reported"
[[ $(<"$state/cursors.theme") == "Adwaita" ]] || fail "an uninstalled theme falls back to Adwaita"
pass "installed cursor themes are listed, previewed, kept and dropped safely"

# Launch from a process that inherited yesterday's name.
for cmd in hyprctl gsettings dbus-update-activation-environment flatpak xrdb systemd-run; do
  printf '#!/bin/bash\necho "${0##*/} $* $XCURSOR_THEME" >>"$HOME/calls"\nif [[ $0 == */xrdb ]]; then cat >>"$HOME/calls"; fi\n' >"$tmp/bin/$cmd"
done
chmod +x "$tmp/bin/"*
OMARCHY_THEME_HEADLESS=0 HYPRLAND_INSTANCE_SIGNATURE=stub DBUS_SESSION_BUS_ADDRESS=stub DISPLAY=:stub XCURSOR_SIZE=32 omarchy-cursors set Arcade
theme=$(<"$state/cursors.theme")
XCURSOR_THEME=old omarchy-launch-app -- true
for route in "hyprctl setcursor $theme 32" "gsettings set org.gnome.desktop.interface cursor-theme $theme" "Xcursor.theme: $theme" "flatpak override --user --env=XCURSOR_THEME=$theme" "dbus-update-activation-environment --systemd"; do
  grep -Fq "$route" "$HOME/calls" || fail "$route"
done
grep -q "^systemd-run .* $theme$" "$HOME/calls" || fail "launcher refreshes inherited theme"
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/hyprctl"
: >"$HOME/calls"
! OMARCHY_THEME_HEADLESS=0 HYPRLAND_INSTANCE_SIGNATURE=stub DBUS_SESSION_BUS_ADDRESS=stub omarchy-cursors set Kite || fail "a failed live update is reported"
grep -q "cursor-theme $(<"$state/cursors.theme")" "$HOME/calls" || fail "one failing client doesn't stop the rest"
pass "live settings and newly launched apps get the rendered cursor"

for cmd in hyprctl omarchy-notification-send; do
  printf '#!/bin/bash\necho "${0##*/} $* $XCURSOR_SIZE" >>"$HOME/calls"\n' >"$tmp/bin/$cmd"
done
chmod +x "$tmp/bin/"*
live() {
  : >"$HOME/calls"
  OMARCHY_THEME_HEADLESS=0 HYPRLAND_INSTANCE_SIGNATURE=stub DBUS_SESSION_BUS_ADDRESS=stub DISPLAY=:stub XCURSOR_SIZE=24 "$@"
}
called() {
  grep -Fq -- "$1" "$HOME/calls" || fail "$2" "$(<"$HOME/calls")"
}
drawn() {
  PYTHONPATH="$ROOT/default/cursors" /usr/bin/python -B - "$icons/$(<"$state/cursors.theme")/cursors/${1:-default}" <<'PY'
import sys
from pathlib import Path
from render import picture, table
with Path(sys.argv[1]).open("rb") as f:
  print(*(f"{size}:{w}x{h}+{x}+{y}@{delay}" for size, offset in table(f) for w, h, x, y, delay, _ in [picture(f, offset)]))
PY
}
omarchy-cursors set Kite
[[ $(XCURSOR_SIZE= omarchy-cursors size) == 24 ]] || fail "the size starts at 24"
live omarchy-cursors size 40
theme=$(<"$state/cursors.theme")
[[ $(omarchy-cursors size) == 40 && $(omarchy-cursors current) == "Kite" ]] || fail "a size is saved and keeps the pick"
[[ $(drawn) == *"40:40x40"*"80:80x80"* ]] || fail "a set is drawn at the size picked and for a 2x screen" "$(drawn)"
called "hyprctl setcursor $theme 40" "Hyprland gets the size"
called "hl.env('XCURSOR_SIZE', '40')" "apps Hyprland starts get the size"
called "gsettings set org.gnome.desktop.interface cursor-size 40" "GTK gets the size"
called "--env=XCURSOR_SIZE=40" "Flatpak gets the size"
printf '#!/bin/bash\necho "launched $XCURSOR_SIZE $HYPRCURSOR_SIZE" >>"$HOME/calls"\n' >"$tmp/bin/systemd-run"
XCURSOR_SIZE=24 HYPRCURSOR_SIZE=24 omarchy-launch-app -- true
called "launched 40 40" "newly launched apps get the size"
live omarchy-theme-set-cursors
called "hyprctl setcursor $theme 40" "a theme switch keeps the saved size"
rm "$repo/link"
fixture
omarchy-cursors install "$repo" 2>/dev/null
[[ $(drawn) == *"40:40x40"*"80:80x80"* ]] || fail "a newly installed set is drawn at the saved size" "$(drawn)"
omarchy-cursors remove test
live omarchy-cursors size 24
live omarchy-theme-set-cursors
[[ $(XCURSOR_SIZE=64 omarchy-cursors size) == 24 ]] || fail "24 is remembered like any other size"
pass "a cursor size is drawn, saved and given to everything that shows a cursor"

for size in 11 129 048 32.5 large -32 '32")' "4 0"; do
  ! live omarchy-cursors size "$size" 2>/dev/null || fail "size '$size' is refused"
  [[ $(omarchy-cursors size) == 24 && ! -s $HOME/calls ]] || fail "a refused size changes nothing"
done
echo '99"); os.exit() --' >"$state/cursors.size"
[[ $(XCURSOR_SIZE=32 omarchy-cursors size) == 32 ]] || fail "a damaged saved size is ignored"
printf '#!/bin/bash\necho 9000\n' >"$tmp/bin/omarchy-menu-input"
chmod +x "$tmp/bin/omarchy-menu-input"
! live omarchy-cursors size custom 2>/dev/null || fail "a typed size is checked"
called "omarchy-notification-send" "a refused typed size is explained"
omarchy-cursors size 40
printf '#!/bin/bash\necho default\n' >"$tmp/bin/omarchy-menu-input"
! live omarchy-cursors size custom 2>/dev/null || fail "only a number can be typed"
[[ $(omarchy-cursors size) == 40 ]] || fail "a refused typed size changes nothing"
printf '#!/bin/bash\necho 56\n' >"$tmp/bin/omarchy-menu-input"
live omarchy-cursors size custom
[[ $(omarchy-cursors size) == 56 ]] || fail "a typed size is used"
for set in Arcade Kite; do
  omarchy-cursors set "$set"
  omarchy-cursors size 12
  [[ $(drawn) == "12:12x12"*"24:24x24"* ]] || fail "$set is drawn at the smallest size" "$(drawn)"
done
mkdir "$user/thin"
echo 'default = [4, 4]' >"$user/thin/cursors.toml"
echo '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path fill="none" stroke="{{ body }}" stroke-width="2" d="M4 4 L4 20"/></svg>' >"$user/thin/default.svg.tpl"
omarchy-cursors size 12
omarchy-cursors set Thin || fail "thin artwork that works at the usual sizes works at a small size"
omarchy-cursors set Kite
rm -r "$user/thin"
pass "only sizes from 12 to 128 are accepted"

omarchy-cursors size 40
live omarchy-cursors size default
[[ ! -e $state/cursors.size ]] || fail "Default forgets the size picked"
called "hyprctl reload" "Default reads the person's own size again"
called "omarchy-cursors refresh" "Hyprland applies its own size"
printf 'XCURSOR_SIZE=32\nHYPRCURSOR_SIZE=32\n' >"$HOME/session"
[[ $(XCURSOR_SIZE=40 omarchy-cursors size) == 32 ]] || fail "a leftover size in an old terminal is ignored"
live omarchy-cursors refresh
called "hyprctl setcursor $(<"$state/cursors.theme") 32" "Default applies the person's own size"
[[ -e $state/cursors.active-size ]] || fail "Default tells launchers that their size is old"
echo 32 48 >"$state/cursors.active-size"
: >"$HOME/systemctl-calls"
XCURSOR_SIZE=40 HYPRCURSOR_SIZE=40 omarchy-launch-app -- true
called "launched 32 48" "newly launched apps get the person's own sizes"
[[ ! -s $HOME/systemctl-calls ]] || fail "a launch after Default reads files only"
omarchy-cursors size 40
[[ ! -e $state/cursors.active-size ]] || fail "a picked size replaces the restored one"
omarchy-cursors size default
[[ -e $state/cursors.active-size ]] || fail "Default outside the session tells launchers that their size is old"
rm "$state/cursors.active-size"
: >"$HOME/systemctl-calls"
XCURSOR_SIZE=50 HYPRCURSOR_SIZE=60 omarchy-launch-app -- true
called "launched 50 60" "a launch keeps the caller's size when none is picked"
[[ ! -s $HOME/systemctl-calls ]] || fail "a launch without a picked size reads files only"
rm "$HOME/session"
omarchy-cursors size 40
echo bad >"$state/cursors.name"
! live omarchy-cursors size default 2>/dev/null || fail "Default needs a cursor it can use"
[[ $(omarchy-cursors size) == 40 && ! -s $HOME/calls ]] || fail "a failed Default changes nothing"
echo kite >"$state/cursors.name"
omarchy-cursors size 12
pass "Default goes back to the person's own size"

if command -v lua >/dev/null; then
  login_env() {
    (cd "$ROOT" && lua - <<'LUA'
package.path = "./?.lua;" .. package.path
local env = {}
local reloaded = {}
hl = setmetatable({ env = function(name, value) env[name] = value end, on = function(event, run) if event == (os.getenv("EVENT") or "config.reloaded") then table.insert(reloaded, run) end end, exec_cmd = function(command) os.execute("export XCURSOR_SIZE=" .. env.XCURSOR_SIZE .. " HYPRCURSOR_SIZE=" .. env.HYPRCURSOR_SIZE .. "; " .. command) end }, { __index = function() return function() end end })
package.preload["default.hypr.nvidia"] = function() end
require("default.hypr.envs")
if os.getenv("OWN_SIZE") then
  hl.env("XCURSOR_SIZE", os.getenv("OWN_SIZE"))
  hl.env("HYPRCURSOR_SIZE", os.getenv("OWN_HYPR_SIZE") or os.getenv("OWN_SIZE"))
end
for _, run in ipairs(reloaded) do run() end
print(env.XCURSOR_SIZE, env.HYPRCURSOR_SIZE)
LUA
    )
  }
  [[ $(login_env) == $'12\t12' ]] || fail "login restores the size" "$(login_env)"
  [[ $(OWN_SIZE=32 login_env) == $'12\t12' ]] || fail "a picked size wins over the person's own"
  for damaged in '99"); os.exit() --' 11 200 ""; do
    echo "$damaged" >"$state/cursors.size"
    [[ $(login_env) == $'24\t24' ]] || fail "login ignores a damaged size" "$(login_env)"
    [[ $(OWN_SIZE=32 login_env) == $'32\t32' ]] || fail "the person's own size counts when none is picked"
  done
  OWN_SIZE=32 login_env >/dev/null
  [[ ! -e $state/cursors.active-size ]] || fail "a reload alone leaves the caller's size to launchers"
  touch "$state/cursors.active-size"
  OWN_SIZE=32 OWN_HYPR_SIZE=48 login_env >/dev/null
  [[ $(<"$state/cursors.active-size") == "32 48" ]] || fail "a reload after Default gives launchers the person's own sizes"
  EVENT=hyprland.start login_env >/dev/null
  [[ ! -e $state/cursors.active-size ]] || fail "a new login forgets the restored size"
  pass "login restores a valid size only"
else
  skip "lua is not installed"
fi

PYTHONPATH="$ROOT/default/cursors" /usr/bin/python -B - "$icons/Small/cursors" <<'PY'
import struct, sys
from pathlib import Path
folder = Path(sys.argv[1])
folder.mkdir(parents=True)
def cursor(images):
  head, body = struct.pack("<4sIII", b"Xcur", 16, 0x10000, len(images)), b""
  for size, x, y, delay, pixel in images:
    head += struct.pack("<III", 0xfffd0002, size, 16+12*len(images)+len(body))
    body += struct.pack("<9I", 36, 0xfffd0002, size, 1, size, size, x, y, delay) + pixel*size*size
  return head + body
red, blue = b"\0\0\xff\xff", b"\xff\0\0\xff"
(folder/"left_ptr").write_bytes(cursor([(32, 8, 4, 0, red), (48, 13, 5, 0, blue)]))
(folder/"wait").write_bytes(cursor([(32, 16, 16, 50, red), (32, 16, 16, 70, blue)]))
(folder/"arrow").symlink_to("left_ptr")
(folder/"notes.txt").write_text("not a cursor")
PY
before=$(cd "$icons/Small" && find . -type f -exec sha256sum {} + | sort)
omarchy-cursors size 24
omarchy-cursors set Small
omarchy-cursors size 64
[[ $(drawn left_ptr) == "32:32x32+8+4@0 48:48x48+13+5@0 64:64x64+16+8@0 128:128x128+32+16@0" ]] || fail "a scaled copy has the theme's own sizes, the size picked, its double and moved hotspots" "$(drawn left_ptr)"
[[ $(drawn wait) == "32:32x32+16+16@50 32:32x32+16+16@70 64:64x64+32+32@50 64:64x64+32+32@70 128:"*"@50 128:"*"@70" ]] || fail "a scaled copy keeps its animation" "$(drawn wait)"
copy="$icons/$(<"$state/cursors.theme")"
[[ -L $copy/cursors/arrow && ! -e $copy/cursors/notes.txt ]] || fail "a scaled copy keeps aliases and only cursors"
[[ $(omarchy-cursors current) == "Small" && $(omarchy-cursors list | grep -c Small) == 1 ]] || fail "a scaled copy stays out of the list"
[[ $(cd "$icons/Small" && find . -type f -exec sha256sum {} + | sort) == "$before" ]] || fail "the original theme is not changed"
touch -d @1 "$copy/cursors/left_ptr"
omarchy-theme-set-cursors
[[ $(stat -c %Y "$copy/cursors/left_ptr") == 1 ]] || fail "a scaled copy is reused"
for size in 40 41 42; do
  omarchy-cursors size "$size"
done
[[ $(find "$icons" -maxdepth 2 -name .omarchy-scaled | wc -l) == 2 && -d $icons/$(<"$state/cursors.theme") ]] || fail "only the current and previous scaled copies are kept"
grep -qx "Inherits=Small,Adwaita" "$icons/$(<"$state/cursors.theme")/index.theme" || fail "a scaled copy takes missing shapes from its original"
OMARCHY_THEME_HEADLESS=1 omarchy-cursors size default
[[ $(<"$state/cursors.theme") == "Small" ]] || fail "Default outside the session leaves no scaled copy for the next login"
mv "$icons/Small" "$tmp/Small"
omarchy-cursors size 42 || fail "a size can be picked after the cursor theme is uninstalled"
[[ $(omarchy-cursors size) == 42 && $(<"$state/cursors.name") == "Small" && $(drawn) == *" 42:"* ]] || fail "an uninstalled theme falls back to Adwaita and keeps the pick"
mv "$tmp/Small" "$icons/Small"
omarchy-cursors set Adwaita
[[ $(drawn) == *" 42:"*" 84:"* ]] || fail "Adwaita is scaled too" "$(drawn)"
omarchy-cursors size 24
[[ $(<"$state/cursors.theme") == "Adwaita" ]] || fail "a theme that has the size is used as it is"
cp "$icons/Small/cursors/left_ptr" "$icons/Small/cursors/broken"
truncate -s 200 "$icons/Small/cursors/broken"
live omarchy-cursors set Small 2>/dev/null
live omarchy-cursors size 48 2>/dev/null
[[ $(<"$state/cursors.theme") == "Small" && $(omarchy-cursors size) == 48 ]] || fail "a theme that can't be scaled is used as it is"
called "omarchy-notification-send" "a theme that can't be scaled is explained"
/usr/bin/python - "$icons/Small/cursors/broken" <<'PY'
import struct, sys
w = 1024
with open(sys.argv[1], "wb") as f:
  f.write(struct.pack("<4sIII", b"Xcur", 16, 0x10000, 4096) + struct.pack("<III", 0xfffd0002, 32, 16+12*4096)*4096)
  f.write(struct.pack("<9I", 36, 0xfffd0002, 32, 1, w, w, 0, 0, 0) + bytes(4*w*w))
PY
(ulimit -v 2000000 && omarchy-cursors size 47 2>"$tmp/huge.err")
[[ $(<"$state/cursors.theme") == "Small" ]] && grep -q "can't be scaled: Oversized" "$tmp/huge.err" || fail "a cursor that repeats a huge picture is refused" "$(<"$tmp/huge.err")"
[[ -z $(find "$icons" -maxdepth 1 -name 'tmp*') ]] || fail "a failed copy leaves nothing behind"
pass "installed themes are scaled to the size picked without changing them"

rm "$state"/cursors.{name,theme}
live omarchy-cursors size 32
[[ ! -e $state/cursors.name && ! -e $state/cursors.theme ]] || fail "a size alone picks no cursor"
called "cursor-size 32" "a size alone still applies"
live omarchy-theme-set-cursors
called "cursor-size 32" "login applies a size alone"
! grep -q "XCURSOR_THEME\|cursor-theme\|Xcursor.theme" "$HOME/calls" || fail "a size alone leaves the cursor theme alone" "$(<"$HOME/calls")"
live omarchy-cursors size default
live omarchy-cursors refresh
[[ ! -e $state/cursors.size && ! -e $state/cursors.theme ]] || fail "Default alone picks no cursor"
called "cursor-size 24" "Default alone still applies"
pass "a size works without a cursor picked in Omarchy"
