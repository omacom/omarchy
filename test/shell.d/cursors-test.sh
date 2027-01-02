#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home" PATH="$tmp/bin:$PATH" OMARCHY_THEME_HEADLESS=1
state="$HOME/.local/state/omarchy/current"
stock="$ROOT/default/cursors/sets"
user="$HOME/.config/omarchy/cursors"
mkdir -p "$state/theme" "$tmp/bin"
cp "$ROOT/themes/tokyo-night/colors.toml" "$state/theme"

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

# A theme's own cursors stand in for the pick, which stays.
cp -r "$stock/arcade" "$state/theme/cursors"
omarchy-theme-set-cursors
themed=$(<"$state/cursors.theme")
[[ $themed != "$first" && $(omarchy-cursors current --id) == "kite" ]] || fail "a theme shows its own cursors"
omarchy-cursors set monolith
[[ $(<"$state/cursors.theme") == "$themed" && $(omarchy-cursors current --id) == "monolith" ]] || fail "a set picked under such a theme is kept for others"
echo broken >"$state/theme/cursors/cursors.toml"
omarchy-theme-set-cursors 2>/dev/null
monolith=$(<"$state/cursors.theme")
rm -r "$state/theme/cursors"
omarchy-theme-set-cursors
[[ $monolith != "$themed" && $(<"$state/cursors.theme") == "$monolith" ]] || fail "the picked cursors stand in for broken ones, and are back with the next theme"
omarchy-cursors set Kite
pass "a theme can bring its own cursors"

# One that names a set shows that, and one that isn't installed leaves the pick.
omarchy-cursors set arcade; arcade=$(<"$state/cursors.theme"); omarchy-cursors set Kite
mkdir -p "$state/theme/unpacked"; echo Arcade >"$state/theme/unpacked/cursors"
omarchy-theme-set-cursors
[[ $(<"$state/cursors.theme") == "$arcade" && $(omarchy-cursors current --id) == "kite" ]] || fail "a theme shows the set it names"
echo Nowhere >"$state/theme/unpacked/cursors"
omarchy-theme-set-cursors 2>/dev/null
[[ $(<"$state/cursors.theme") == "$first" ]] || fail "the pick stands in for a set that isn't installed"
rm -r "$state/theme/unpacked"
omarchy-theme-set-cursors
pass "a theme can name a cursor set"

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
mkdir -p "$user"
cp -r "$stock/kite" "$user/_ink"
omarchy-cursors set _ink
[[ $(omarchy-cursors current --id) == "_ink" ]] || fail "a listed underscore set can be selected"
omarchy-cursors remove "$(omarchy-cursors current)"
[[ ! -e $user/_ink ]] || fail "the displayed cursor label can be removed"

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
cp "$tmp/bin/omarchy-menu-select" "$tmp/chooser"
echo 'exit 2' >>"$tmp/bin/omarchy-menu-select"
! omarchy-cursors remove || fail "an unsuccessful chooser cannot confirm removal"
[[ -d $user/test ]] || fail "failed chooser output leaves the cursor set alone"
cp "$tmp/chooser" "$tmp/bin/omarchy-menu-select"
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

rm "$tmp/bin/hyprctl"
: >"$HOME/calls"
! PATH="$tmp/bin" OMARCHY_THEME_HEADLESS=0 HYPRLAND_INSTANCE_SIGNATURE=stub DBUS_SESSION_BUS_ADDRESS=stub DISPLAY= \
  "$ROOT/bin/omarchy-cursors" set Adwaita || fail "a missing live client is reported"
grep -q 'cursor-theme Adwaita' "$HOME/calls" || fail "remaining clients still receive the cursor"
