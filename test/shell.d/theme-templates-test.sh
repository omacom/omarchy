#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
next="$home/.local/state/omarchy/current/next-theme"
themed="$home/.config/omarchy/themed"
mkdir -p "$next" "$themed"

cat >"$next/colors.toml" <<'EOF'
accent = "#ff0000"
foreground = "#e0e0e0"
background = "#000000"
red = "#ff0000"
blue = "#0000ff"
hyprland_active_border = "0xffa8b0c0 rgb(10,20,300,0.5) accent -12.5deg"
EOF

cat >"$themed/probe.txt.tpl" <<'EOF'
plain={{ accent }} {{ accent_strip }} {{ accent_rgb }}
round={{ mix background accent 30% }} {{ mix background accent 0.3 }} {{ mix background accent 12.5% }} {{ mix background accent 150 }}
variants={{ mix_strip background accent 30% }} {{ mix_rgb red blue 50% }}
spacing={{  mix   background   accent   30%  }} {{accent}}
untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {{{ accent }}}
hypr={{ hypr_gradient hyprland_active_border accent }} {{ hypr_gradient missing_border rgba(00000000) }} {{ hypr_gradient missing_border }}
start={{ gradient_start hyprland_active_border accent }} {{ gradient_start missing_border 0xff112233 }}
shell={{ shell_gradient hyprland_active_border accent }}
EOF

# A user template shadows the built-in of the same name, a file the theme ships
# is never overwritten, and an empty template still leaves its file behind.
printf 'user {{ accent }}\n' >"$themed/kitty.conf.tpl"
printf 'shipped\n' >"$next/foot.ini"
: >"$themed/empty.txt.tpl"
printf 'no newline {{ accent }}' >"$themed/tail.txt.tpl"
# Function arguments may be separated by any whitespace, tabs included.
printf '{{ mix\tbackground accent 30%% }} {{\tmix_rgb red\tblue 50%%\t}} {{ gradient_start\thyprland_active_border accent }}\n' >"$themed/tabs.txt.tpl"

HOME="$home" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"

# Expected values were produced by the sed-based renderer this replaced, so
# every theme keeps rendering byte for byte the same.
expected=$(cat <<'EOF'
plain=#ff0000 ff0000 255,0,0
round=#4d0000 #4d0000 #200000 #ff0000
variants=4d0000 128,0,128
spacing=#4d0000 {{accent}}
untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {#ff0000}
hypr={ colors = { "0xffa8b0c0", "rgb(10,20,300,0.5)", "#ff0000" }, angle = -12.5 } "rgba(00000000)" "missing_border"
start=#a8b0c0 #112233
shell=0xffa8b0c0 rgb(10,20,300,0.5) #ff0000 -12.5deg
EOF
)

[[ $(<"$next/probe.txt") == "$expected" ]] ||
  fail "theme templates render values, mixes and gradients as before: $(diff <(printf '%s\n' "$expected") "$next/probe.txt")"
pass "theme templates render values, mixes and gradients as before"

[[ $(<"$next/tabs.txt") == "#4d0000 128,0,128 #a8b0c0" ]] || fail "theme templates resolve function tokens separated by tabs"
pass "theme templates resolve function tokens separated by tabs"

[[ $(<"$next/kitty.conf") == "user #ff0000" ]] || fail "a user template shadows the built-in of the same name"
[[ $(<"$next/foot.ini") == "shipped" ]] || fail "a file the theme ships is not overwritten"
[[ -f $next/empty.txt && ! -s $next/empty.txt ]] || fail "an empty template still produces its file"
[[ $(od -An -c "$next/tail.txt" | tr -d ' \n') == *"#ff0000" ]] || fail "a template without a final newline renders without one"
pass "theme templates keep user, theme and file-ending precedence"

for tpl in "$ROOT"/default/themed/*.tpl; do
  name=${tpl##*/}
  name=${name%.tpl}
  [[ -f $next/$name ]] || fail "every built-in template renders ($name)"
done
pass "theme templates render every built-in template"

[[ ! -e $next/icons ]] || fail "theme templates leave app icons to the retints after the switch"
pass "theme templates leave app icons to the retints after the switch"

icon_role() {
  local colors="$1" role="$2"
  { "$ROOT/bin/omarchy-theme-color" --file "$colors" --all; "$ROOT/bin/omarchy-theme-color" --file "$colors" --raw | sed 's/^/raw_/'; } | "$ROOT/bin/omarchy-theme-icon-palette" | awk -F '\t' -v role="$role" '$1 == role { print $2 }'
}

# Magenta is Tokyo Night's violet but Gruvbox's pink, which the icons pass over
# for its amber; Kanagawa's accent is its foreground, so its blue stands in.
[[ $(icon_role "$ROOT/themes/tokyo-night/colors.toml" icon_mark) == "#bb9af7" ]] || fail "app icons take a theme's violet for their highlight"
[[ $(icon_role "$ROOT/themes/gruvbox/colors.toml" icon_mark) == "#d8a657" ]] || fail "app icons skip a pink magenta for the theme's amber"
[[ $(icon_role "$ROOT/themes/kanagawa/colors.toml" icon_main) == "#7e9cd8" ]] || fail "app icons replace an accent that matches the paper with blue"
[[ $(icon_role "$ROOT/themes/rose-pine/colors.toml" icon_paper) == "#faf4ed" ]] || fail "app icons draw paper from a light theme's background"
pass "app icon colors fit each theme's palette"

printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nicon_mark = "#123456"\nred = "rgba(247,118,142,1)"\n' >"$test_tmp/chosen.toml"
[[ $(icon_role "$test_tmp/chosen.toml" icon_mark) == "#123456" ]] || fail "a theme chooses its own app icon color"
[[ $(icon_role "$test_tmp/chosen.toml" icon_red) == "#f7768e" ]] || fail "app icons read a color written as rgba()"
printf 'accent = "0xff7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$test_tmp/argb.toml"
[[ $(icon_role "$test_tmp/argb.toml" icon_main) == "#7aa2f7" ]] || fail "app icons read a color written as 0xAARRGGBB"
printf 'accent = "nope"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$test_tmp/unreadable.toml"
[[ -z $("$ROOT/bin/omarchy-theme-color" --file "$test_tmp/unreadable.toml" --all | "$ROOT/bin/omarchy-theme-icon-palette") ]] || fail "app icons are skipped when the accent can't be read as a color"

# A theme that sets only its accent, background and foreground still gets
# paper, text and a highlight that stand apart.
printf 'accent = "#e06c75"\nbackground = "#1e2127"\nforeground = "#abb2bf"\n' >"$test_tmp/bare.toml"
[[ $(icon_role "$test_tmp/bare.toml" icon_ink) != "$(icon_role "$test_tmp/bare.toml" icon_paper)" ]] || fail "a bare theme's app icons get text that shows on their paper"
[[ $(icon_role "$test_tmp/bare.toml" icon_mark) != "#abb2bf" ]] || fail "a bare theme's app icons get a highlight with a hue"
[[ $(icon_role "$test_tmp/bare.toml" icon_red) != "#abb2bf" ]] || fail "a bare theme's app icons get a red"
printf 'accent = "#e06c75"\nbackground = "#1e2127"\nforeground = "#abb2bf"\nred = "#abb2bf"\n' >"$test_tmp/grey.toml"
[[ $(icon_role "$test_tmp/grey.toml" icon_red) == "#abb2bf" ]] || fail "a theme that names its red grey keeps it"
printf 'accent = "#e06c75"\ncolor0 = "#1e2127"\ncolor7 = "#abb2bf"\n' >"$test_tmp/ansi.toml"
[[ $(icon_role "$test_tmp/ansi.toml" icon_mark) == "$(icon_role "$test_tmp/bare.toml" icon_mark)" ]] || fail "a theme naming only its neutral ANSI slots gets the same highlight as a bare one"
pass "app icon colors honor the theme and skip palettes they cannot draw"

# App icons are an icon set, drawn in the current theme's colors after the
# switch into a dir the links point at. The set is picked apart from the theme,
# which supplies colors and no icons. A user's set of the same name lies over
# the built-in one; a user's own icon stays; and a theme that can't draw them
# takes the icons and their links away again.
state="$home/.local/state/omarchy/current"
apps="$home/.local/share/icons/hicolor/scalable/apps"
sets="$home/.config/omarchy/icons"
mkdir -p "$state" "$apps"
mv "$next" "$state/theme"
mkdir -p "$state/theme/icons"
printf 'shipped\n' >"$state/theme/icons/hype.svg"
printf 'spoof\n' >"$state/theme/icons/custom-app.svg"
printf 'mine\n' >"$apps/omacut.svg"
mkdir -p "$sets/papercraft"
printf '<svg>{{ icon_main }}</svg>\n' >"$sets/papercraft/plain.svg.tpl"
printf 'drawn\n' >"$sets/papercraft/gliff.svg"
ln -s "$test_tmp/gone/omacalc.svg" "$apps/omacalc.svg"
mkdir -p "$test_tmp/stubs"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/stubs/omarchy-notification-send"
chmod +x "$test_tmp/stubs/omarchy-notification-send"
icons() { HOME="$home" XDG_DATA_HOME="$home/.local/share" OMARCHY_PATH="$ROOT" PATH="$test_tmp/stubs:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-$1" "${@:2}"; }
set_icons() { icons theme-set-icons; }
set_icons
for tpl in "$ROOT"/icons/papercraft/*.tpl; do
  name=${tpl##*/}
  name=${name%.tpl}
  [[ -f $state/icons/$name ]] || fail "every app icon template renders ($name)"
  [[ $(<"$state/icons/$name") != *"{{"* ]] || fail "every app icon template resolves all its colors ($name)"
done
[[ $(<"$state/icons/hype.svg") != "shipped" && ! -e $apps/custom-app.svg ]] || fail "a theme supplies the icons' colors and no icons of its own"
[[ $(<"$state/icons/plain.svg") == "<svg>#"* && -L $apps/plain.svg ]] || fail "a user's icon template lies over the built-in set's"
[[ $(<"$state/icons/gliff.svg") == "drawn" ]] || fail "a user's finished icon replaces the built-in set's template"
[[ $(readlink "$apps/omawrite.svg") == "$state/icons/omawrite.svg" ]] || fail "app icons link over the packaged ones"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "app icons leave an icon the user put there"
[[ $(readlink "$apps/omacalc.svg") == "$state/icons/omacalc.svg" ]] || fail "app icons replace a dangling link at their name"
[[ -s $state/icons.revision ]] || fail "app icons tell the shell they changed"
pass "the icon set renders after the switch and links into the user's icon theme"

# A set of the user's own may draw any app, in the theme's colors or as it is,
# and draws only what it holds. Switching sets takes the last one's icons away.
mkdir -p "$sets/mine"
printf '<svg>{{ icon_mark }}</svg>\n' >"$sets/mine/custom-app.svg.tpl"
printf 'fixed\n' >"$sets/mine/mpv.svg"
[[ $(icons icons-current) == "Papercraft" ]] || fail "the default icon set is in use until another is picked"
for listed in Papercraft Mine Original; do
  icons icons-list | grep -Fxq "$listed" || fail "icon sets list the built-in ones, the user's and Original ($listed)"
done
icons icons-set Mine
[[ $(icons icons-current) == "Mine" && $(icons icons-current --id) == "mine" ]] || fail "an icon set is picked by the name it is listed under"
[[ $(<"$apps/custom-app.svg") == "<svg>#"* && $(<"$apps/mpv.svg") == "fixed" ]] || fail "a user's icon set draws any app, themed or as it is"
[[ ! -e $state/icons/omawrite.svg && ! -L $apps/omawrite.svg ]] || fail "switching icon sets takes the last set's icons away"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "switching icon sets leaves an icon the user put there"
pass "an icon set is picked apart from the theme and draws any app"

# A set cloned from a git repo holds whatever its author pushed, so its
# symlinks are left out; a set the user wrote themselves keeps its own.
printf 'elsewhere\n' >"$test_tmp/elsewhere.svg"
ln -s "$test_tmp/elsewhere.svg" "$sets/mine/imv.svg"
set_icons
[[ $(<"$apps/imv.svg") == "elsewhere" ]] || fail "a user's own icon set may link to its icons"
mkdir "$sets/mine/.git"
set_icons
[[ ! -e $apps/imv.svg && $(<"$apps/mpv.svg") == "fixed" ]] || fail "a cloned icon set's symlinks are left out"
rmdir "$sets/mine/.git"
pass "a cloned icon set contributes only its own icon files"

# Original is the set with nothing in it, so every app shows its own icon.
icons icons-set Original
[[ -z $(ls "$state/icons") && ! -e $apps/custom-app.svg && ! -e $apps/mpv.svg ]] || fail "the Original icon set brings every app's own icon back"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "the Original icon set leaves an icon the user put there"
! icons icons-set "No Such Set" >/dev/null 2>&1 || fail "an icon set that isn't there is refused"
! icons icons-set "../themes" >/dev/null 2>&1 || fail "an icon set name can't climb out of the sets dir"
[[ $(icons icons-current --id) == "original" ]] || fail "a refused icon set leaves the current one in use"
pass "the Original icon set shows every app's own icon"

# Local-model fallback links are replaced by a set that draws the vendor and
# restored when switching to Original.
mkdir -p "$home/.local/state/omarchy/agent-local/icons"
printf '<svg>fallback-qwen</svg>\n' >"$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg"
ln -sfn "$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg" "$apps/omarchy-models-qwen.svg"
icons icons-set Papercraft
[[ $(readlink "$apps/omarchy-models-qwen.svg") == "$state/icons/omarchy-models-qwen.svg" ]] || fail "the active icon set replaces a local-model fallback link"
icons icons-set Original
[[ $(readlink "$apps/omarchy-models-qwen.svg") == "$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg" ]] || fail "switching to Original restores a local-model fallback link"
rm -rf "$home/.local/state/omarchy/agent-local" "$apps/omarchy-models-qwen.svg"
pass "icon switches swap local-model icons between the active set and fallback"

# Every set Omarchy ships draws its own icons with all of their colors resolved.
for set in "$ROOT"/icons/*/; do
  set=${set%/}
  icons icons-set "${set##*/}"
  for tpl in "$set"/*.tpl; do
    # Original holds a preview and no icons.
    [[ -e $tpl ]] || continue
    name=${tpl##*/}
    name=${name%.tpl}
    [[ -f $state/icons/$name && $(<"$state/icons/$name") != *"{{"* ]] || fail "the ${set##*/} icon set resolves all its colors ($name)"
  done
done
pass "every built-in icon set draws its icons with all their colors resolved"

# A draw that waits its turn draws the set that is current when its turn
# comes, so an older pick never lands after a newer one.
icons icons-set Papercraft
exec 8>"$state/.icons.lock"
flock 8
set_icons 8>&- &
waiting=$!
sleep 0.3
printf 'arcade\n' >"$state/icons.name"
exec 8>&-
wait "$waiting"
[[ $(<"$state/icons/folio.svg") == *crispEdges* ]] || fail "a waiting draw reads the icon set once it holds the lock"
pass "a draw that waited its turn draws the icon set that is current"

# Only a set cloned from a git repo is pulled on update: not one the user wrote
# or a working copy linked in.
mkdir -p "$sets/cloned/.git" "$test_tmp/working/.git"
ln -s "$test_tmp/working" "$sets/linked"
[[ $(icons icons-extras) == "$sets/cloned" ]] || fail "only cloned icon sets are listed as extras"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$test_tmp/git-calls" >"$test_tmp/stubs/git"
chmod +x "$test_tmp/stubs/git"
icons icons-update >/dev/null
[[ $(<"$test_tmp/git-calls") == "-C $sets/cloned pull" ]] || fail "updating icon sets pulls the cloned ones only"
rm -r "$sets/cloned" "$sets/linked" "$test_tmp/stubs/git"
pass "updating icon sets pulls only the ones cloned from git"

# Removing the set in use falls back to the default one.
icons icons-set Mine
icons icons-remove Mine >/dev/null
[[ ! -d $sets/mine && $(icons icons-current --id) == "papercraft" && -L $apps/omawrite.svg && ! -e $apps/custom-app.svg ]] || fail "removing the icon set in use falls back to the default"
! icons icons-remove "../themes" >/dev/null 2>&1 || fail "removing an icon set can't climb out of the sets dir"
pass "removing the icon set in use falls back to the default"

# The icon switcher is the theme switcher's picker over one preview per set: a
# set's own preview.png, the user's ahead of the built-in set of its name, and
# for a set that came without one a sheet of its icons drawn in the theme. It
# opens on the set in use.
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"%s"\nls "${@: -1}" >"%s"\necho arcade\n' "$test_tmp/picker-args" "$test_tmp/picker-previews" >"$test_tmp/stubs/omarchy-menu-images"
chmod +x "$test_tmp/stubs/omarchy-menu-images"
mkdir -p "$sets/papercraft" "$sets/drawn"
printf 'mine\n' >"$sets/papercraft/preview.png"
printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><rect width="8" height="8" fill="{{ icon_main }}"/></svg>\n' >"$sets/drawn/mpv.svg.tpl"
icons icons-set Papercraft
picked=$(XDG_CACHE_HOME="$test_tmp/cache" icons icons-switcher)
previews="$test_tmp/cache/omarchy/icons-selector/previews"
[[ $picked == "arcade" ]] || fail "the icon switcher prints the set that was picked"
[[ $(readlink "$previews/arcade.png") == "$ROOT/icons/arcade/preview.png" && $(readlink "$previews/original.png") == "$ROOT/icons/original/preview.png" ]] || fail "the icon switcher shows each built-in set's preview"
[[ $(<"$previews/papercraft.png") == "mine" ]] || fail "a user's preview goes ahead of the built-in set's"
grep -Fxq -- "$previews/papercraft.png" "$test_tmp/picker-args" && grep -Fxq -- "--print-name" "$test_tmp/picker-args" || fail "the icon switcher opens the picker on the set in use"
if command -v rsvg-convert >/dev/null && command -v magick >/dev/null; then
  switcher() { XDG_CACHE_HOME="$test_tmp/cache" icons icons-switcher >/dev/null; }
  drawn=$(readlink -f "$previews/drawn.png")
  [[ $(file -b --mime-type "$drawn") == "image/png" ]] || fail "a set without a preview gets one drawn from its icons"

  # The drawn preview is kept while nothing it was made from changes, and drawn
  # again when an icon is edited in place or the theme's colors change under
  # the same name.
  cp "$drawn" "$test_tmp/drawn-first.png"
  touch -d '2001-01-01' "$drawn"
  switcher
  [[ $(stat -c '%Y' "$drawn") == "$(date -d '2001-01-01' +%s)" ]] || fail "a drawn preview is kept while its set and theme are as they were"
  # Writing over an icon leaves its directory's time as it was.
  set_time=$(stat -c '%Y' "$sets/drawn")
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><circle cx="4" cy="4" r="4" fill="{{ icon_main }}"/></svg>\n' >"$sets/drawn/mpv.svg.tpl"
  [[ $(stat -c '%Y' "$sets/drawn") == "$set_time" ]] || fail "the test edits an icon in place"
  switcher
  ! cmp -s "$drawn" "$test_tmp/drawn-first.png" || fail "a drawn preview is drawn again when an icon is edited in place"
  cp "$drawn" "$test_tmp/drawn-second.png"
  sed -i 's/^accent = .*/accent = "#00ff00"/' "$state/theme/colors.toml"
  switcher
  ! cmp -s "$drawn" "$test_tmp/drawn-second.png" || fail "a drawn preview is drawn again when the theme's colors change"
  sed -i 's/^accent = .*/accent = "#ff0000"/' "$state/theme/colors.toml"

  # A set the user wrote may link to its icons, as it may when it is drawn.
  mkdir -p "$sets/linked-icons"
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><rect width="8" height="8" fill="#123456"/></svg>\n' >"$test_tmp/linked-target.svg"
  ln -s "$test_tmp/linked-target.svg" "$sets/linked-icons/mpv.svg"
  switcher
  [[ $(file -b --mime-type "$(readlink -f "$previews/linked-icons.png")") == "image/png" ]] || fail "a set of linked icons still gets a preview and shows in the picker"
  rm -r "$sets/linked-icons"
  pass "the icon switcher draws a preview for a set that came without one"
else
  skip "no rsvg-convert or magick; skipping the drawn icon set preview"
fi
rm -r "$sets/drawn" "$sets/papercraft/preview.png"
pass "the icon switcher shows one preview per set and opens on the set in use"

# A set picked while another is being removed is kept. The stand-in for
# omarchy-icons-current answers with the set being removed and, as a second
# command would at that moment, picks Arcade under the lock: at once if the lock
# is free, or as soon as it is. A removal that holds the lock from its check to
# its clear makes that pick wait, so it lands after the clear and stands.
mkdir -p "$sets/going" "$test_tmp/racing"
printf 'going\n' >"$state/icons.name"
cat >"$test_tmp/racing/omarchy-icons-current" <<SH
#!/bin/bash
# Only the removal's own question is answered this way; the draw after it asks
# the real command.
[[ ! -e $test_tmp/racing/asked ]] || exec "$ROOT/bin/omarchy-icons-current" "\$@"
touch "$test_tmp/racing/asked"
if flock -n 9; then
  printf 'arcade\\n' >"$state/icons.name"
else
  ( exec 7>&-; flock 9; printf 'arcade\\n' >"$state/icons.name" ) >/dev/null 2>&1 &
fi 9>"$state/.icons.lock"
echo going
SH
chmod +x "$test_tmp/racing/omarchy-icons-current"
HOME="$home" XDG_DATA_HOME="$home/.local/share" OMARCHY_PATH="$ROOT" PATH="$test_tmp/racing:$test_tmp/stubs:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-icons-remove" Going >/dev/null
for _ in {1..40}; do
  [[ $(cat "$state/icons.name" 2>/dev/null) == "arcade" ]] && break
  sleep 0.05
done
[[ $(cat "$state/icons.name" 2>/dev/null) == "arcade" ]] || fail "a set picked while another is removed is kept"
[[ ! -d $sets/going ]] || fail "the icon set is still removed when another is picked meanwhile"
icons icons-set Papercraft
pass "removing an icon set never wipes one picked at the same moment"

# An app the set leaves out is drawn from its own icon in the theme's colors,
# only while icons-auto is on, never over the set's own drawing, and not under
# the Original set.
appdata="$test_tmp/appdata"
logo_dir="$home/.local/share/icons/hicolor/64x64/apps"
mkdir -p "$appdata/applications" "$logo_dir"
magick -size 64x64 xc:none -fill '#3060f0' -draw 'circle 32,32 32,4' -fill white -draw 'circle 32,32 32,20' "$logo_dir/omarchy-test-logo.png"
printf '[Desktop Entry]\nName=Logo\nIcon=omarchy-test-logo\n' >"$appdata/applications/logo.desktop"
printf '[Desktop Entry]\nName=Write\nIcon=omawrite\n' >"$appdata/applications/write.desktop"
printf '<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64"><rect x="8" y="8" width="48" height="48" fill="#e03030"/></svg>\n' >"$apps/omarchy-test-own.svg"
own=$(<"$apps/omarchy-test-own.svg")
printf '[Desktop Entry]\nName=Own\nIcon=omarchy-test-own\n' >"$appdata/applications/own.desktop"
auto() { XDG_DATA_DIRS="$appdata" icons "$@"; }
logo="$state/icons/omarchy-test-logo.svg"
auto icons-auto
[[ ! -e $logo ]] || fail "apps keep their own icons until icons-auto is on"
auto toggle icons-auto on
auto icons-auto
[[ -f $logo && $(<"$logo") != *"{{"* && $(readlink "$apps/omarchy-test-logo.svg") == "$logo" ]] || fail "an app the set leaves out is drawn in the theme's colors and linked"
# The logo's ring covers more than its middle, so it is its body, in the main
# gradient, and the middle, a lone detail inside it, takes the detail color.
main=$(icon_role "$state/theme/colors.toml" icon_main)
main_end=$(icon_role "$state/theme/colors.toml" icon_main_end)
detail=$(icon_role "$state/theme/colors.toml" icon_detail)
rsvg-convert -w 512 -h 512 "$logo" -o "$test_tmp/logo.png"
pixel() { magick "$test_tmp/logo.png" -format "#%[hex:p{$1,$2}]" info: | cut -c1-7 | tr 'A-F' 'a-f'; }
# within a few levels of the gradient between two colors
on_ramp() {
  awk -v c="$1" -v a="$2" -v b="$3" 'function h(s, i) { return index("0123456789abcdef", tolower(substr(s, i, 1))) - 1 }
    function ch(s, i) { return 16 * h(s, i) + h(s, i + 1) }
    BEGIN { for (i = 2; i <= 6; i += 2) { lo = ch(a, i) < ch(b, i) ? ch(a, i) : ch(b, i); hi = ch(a, i) + ch(b, i) - lo
      if (ch(c, i) < lo - 6 || ch(c, i) > hi + 6) exit 1 } }'
}
on_ramp "$(pixel 256 94)" "$main" "$main_end" && [[ $(pixel 256 256) == "${detail,,}" ]] ||
  fail "a logo's largest tone takes the main gradient and a lone detail inside it the detail color"
[[ ! -e $home/.local/state/omarchy/icons-auto/omawrite.svg.tpl ]] || fail "an app the set draws keeps the set's drawing"

# An app that names its icon by its file is drawn under a name made from the
# path, the one the shell looks for.
cp "$logo" "$test_tmp/own-icon.svg"
printf '[Desktop Entry]\nName=File Icon\nIcon=%s\n' "$test_tmp/own-icon.svg" >"$appdata/applications/file-icon.desktop"
auto icons-auto
path_name() { printf 'omarchy-path%s-%s\n' "$(sed -E 's/[^A-Za-z0-9]+/-/g; s/-$//' <<<"$1")" "$(printf '%s' "$1" | md5sum | cut -c1-8)"; }
path_icon=$(path_name "$test_tmp/own-icon.svg")
[[ $(<"$state/icons/$path_icon.svg") == *"Drawn by omarchy-theme-icon-auto"* && -L $apps/$path_icon.svg ]] || fail "an app whose icon is a file is drawn in the theme's colors under a name from its path"
# Two paths that differ only in punctuation are two drawings.
cp "$logo" "$test_tmp/own_icon.svg"
printf '[Desktop Entry]\nName=File Icon Too\nIcon=%s\n' "$test_tmp/own_icon.svg" >"$appdata/applications/file-icon-too.desktop"
auto icons-auto
other_icon=$(path_name "$test_tmp/own_icon.svg")
[[ $other_icon != "$path_icon" && -f $state/icons/$other_icon.svg && -f $state/icons/$path_icon.svg ]] || fail "icon files whose paths differ only in punctuation get a drawing each"
rm "$appdata/applications/file-icon.desktop" "$appdata/applications/file-icon-too.desktop"
auto icons-auto
[[ ! -e $state/icons/$path_icon.svg ]] || fail "the drawing of an app's icon file goes with the app"

# A web app whose SVG icon omarchy-webapp-install kept in a sized dir.
web_dir="$home/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$web_dir"
cp "$logo" "$web_dir/omarchy-test-web.svg"
printf '[Desktop Entry]\nName=Web\nIcon=omarchy-test-web\n' >"$appdata/applications/web.desktop"
auto icons-auto
[[ $(<"$state/icons/omarchy-test-web.svg") == *"Drawn by omarchy-theme-icon-auto"* ]] || fail "an SVG icon in a sized dir is drawn too"
rm "$appdata/applications/web.desktop" "$web_dir/omarchy-test-web.svg"
auto icons-auto

# An option given without its value is a usage error, not a hang.
for option in --source --drop --max-colors; do
  status=0
  timeout 5 "$ROOT/bin/omarchy-theme-icon-auto" "$option" >/dev/null 2>&1 || status=$?
  (( status == 1 )) || fail "omarchy-theme-icon-auto $option without a value exits with a usage error"
done

# A desktop entry installed as a link to the app's own, as LibreOffice's are.
printf '[Desktop Entry]\nName=Linked\nIcon=%s\n' "$test_tmp/own-icon.svg" >"$test_tmp/linked.desktop"
ln -s "$test_tmp/linked.desktop" "$appdata/applications/linked.desktop"
auto icons-auto
[[ -e $state/icons/$path_icon.svg ]] || fail "an app whose desktop entry is a link is drawn too"
rm "$appdata/applications/linked.desktop"
auto icons-auto
[[ $(readlink "$apps/omarchy-test-own.svg") == "$state/icons/omarchy-test-own.svg" ]] || fail "an app that installed its only icon in the user's dir is drawn too"
# A theme whose colors can't be read draws nothing; the app whose only icon
# was moved aside shows that icon meanwhile, and its drawing once it can.
mv "$state/theme/colors.toml" "$test_tmp/colors.toml.keep"
: >"$state/theme/colors.toml"
set_icons
[[ $(<"$apps/omarchy-test-own.svg") == "$own" ]] || fail "an app's moved-aside icon shows while its drawing can't be drawn"
mv -f "$test_tmp/colors.toml.keep" "$state/theme/colors.toml"
set_icons
[[ $(readlink "$apps/omarchy-test-own.svg") == "$state/icons/omarchy-test-own.svg" ]] || fail "an app's drawing comes back once the theme can be read"
auto icons-set Original
[[ ! -e $logo && ! -L $apps/omarchy-test-logo.svg ]] || fail "the Original set shows the app's own icon"
auto icons-set Papercraft
[[ -f $logo ]] || fail "switching back to a set draws the app again"
printf '[Desktop Entry]\nName=Plain\nIcon=plain\n' >"$appdata/applications/plain.desktop"
auto toggle icons-auto-all on
auto icons-auto
[[ -f $home/.local/state/omarchy/icons-auto/omawrite.svg.tpl && $(<"$state/icons/omawrite.svg") == *"Drawn by omarchy-theme-icon-auto"* ]] || fail "with icons-auto-all on, the set's own drawing of an installed app is drawn the same way"
[[ ! -e $home/.local/state/omarchy/icons-auto/plain.svg.tpl && $(<"$state/icons/plain.svg") != *"Drawn by omarchy-theme-icon-auto"* ]] || fail "with icons-auto-all on, a drawing of the user's own stays"
# An app the set draws that ships a logo of its own is drawn from that logo.
cp "$logo_dir/omarchy-test-logo.png" "$logo_dir/omawrite.png"
auto icons-auto
[[ $(<"$home/.local/state/omarchy/icons-auto/omawrite.from") != *"/icons/papercraft/"* ]] || fail "with icons-auto-all on, an app's own logo is drawn before the set's drawing of it"
rm "$logo_dir/omawrite.png"
auto toggle icons-auto-all off
auto icons-auto
[[ ! -e $home/.local/state/omarchy/icons-auto/omawrite.svg.tpl && $(<"$state/icons/omawrite.svg") != *"Drawn by omarchy-theme-icon-auto"* ]] || fail "turning icons-auto-all off brings the set's drawing back"
auto toggle icons-auto off
set_icons
[[ ! -e $logo && ! -L $apps/omarchy-test-logo.svg ]] || fail "turning icons-auto off brings the app's own icon back"
[[ ! -L $apps/omarchy-test-own.svg && $(<"$apps/omarchy-test-own.svg") == "$own" ]] || fail "turning icons-auto off puts back the icon an app installed in the user's dir"
pass "icons-auto draws the apps the icon set leaves out in the theme's colors"

printf 'accent = "nope"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$state/theme/colors.toml"
set_icons
[[ ! -e $state/icons/omawrite.svg && ! -L $apps/omawrite.svg ]] || fail "a theme that can't draw app icons brings the packaged ones back"
[[ $(<"$state/icons/gliff.svg") == "drawn" ]] || fail "an icon that needs no colors stays under a theme that can't draw the rest"
pass "a theme that can't draw app icons brings the packaged ones back"

# Explicitly empty palette keys fall back instead of resolving to empty strings.
empty_home="$test_tmp/empty-home"
empty_next="$empty_home/.local/state/omarchy/current/next-theme"
empty_themed="$empty_home/.config/omarchy/themed"
mkdir -p "$empty_next" "$empty_themed"
cat >"$empty_next/colors.toml" <<'EOF'
background = "#111111"
foreground = "#eeeeee"
accent = ""
blue = "#336699"
hyprland_active_border = ""
EOF
cat >"$empty_themed/empty-fallback.txt.tpl" <<'EOF'
hypr={{ hypr_gradient hyprland_active_border blue }}
shell={{ shell_gradient hyprland_active_border blue }}
start={{ gradient_start hyprland_active_border blue }}
literal={{ gradient_start hyprland_active_border 0xff112233 }}
EOF
HOME="$empty_home" XDG_STATE_HOME="$empty_home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-templates" 2>"$test_tmp/empty.err"
[[ ! -s $test_tmp/empty.err ]] ||
  fail "empty theme colors render without errors" "$(cat "$test_tmp/empty.err")"
expected_empty=$(cat <<'EOF'
hypr="#336699"
shell=#336699
start=#336699
literal=#112233
EOF
)
[[ $(<"$empty_next/empty-fallback.txt") == "$expected_empty" ]] ||
  fail "empty theme colors use their gradient fallbacks: $(diff <(printf '%s\n' "$expected_empty") "$empty_next/empty-fallback.txt")"
pass "empty theme colors fall back cleanly in gradient helpers"

# An empty fallback alias keeps the literal name, as a missing fallback does.
printf 'background = "#111111"\nforeground = "#eeeeee"\n' >"$empty_next/colors.toml"
printf '{{ gradient_start missing_border accent }}\n' >"$empty_themed/empty-alias.txt.tpl"
HOME="$empty_home" XDG_STATE_HOME="$empty_home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-templates" 2>"$test_tmp/empty-alias.err"
[[ ! -s $test_tmp/empty-alias.err ]] || fail "an empty fallback alias renders without errors" "$(cat "$test_tmp/empty-alias.err")"
[[ $(<"$empty_next/empty-alias.txt") == "accent" ]] || fail "an empty fallback alias keeps its literal name"
pass "an empty fallback alias keeps its literal name"

if timeout 2s "$ROOT/bin/omarchy-theme-color" --file >/dev/null 2>&1; then
  fail "omarchy-theme-color rejects --file without a value"
else
  status=$?
  (( status != 124 )) || fail "omarchy-theme-color hangs when --file has no value"
fi
pass "omarchy-theme-color fails cleanly when --file lacks a value"
