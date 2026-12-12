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

printf 'accent = "nope"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$state/theme/colors.toml"
set_icons
[[ ! -e $state/icons/omawrite.svg && ! -L $apps/omawrite.svg ]] || fail "a theme that can't draw app icons brings the packaged ones back"
[[ $(<"$state/icons/gliff.svg") == "drawn" ]] || fail "an icon that needs no colors stays under a theme that can't draw the rest"
pass "a theme that can't draw app icons brings the packaged ones back"

if timeout 2s "$ROOT/bin/omarchy-theme-color" --file >/dev/null 2>&1; then
  fail "omarchy-theme-color rejects --file without a value"
else
  status=$?
  (( status != 124 )) || fail "omarchy-theme-color hangs when --file has no value"
fi
pass "omarchy-theme-color fails cleanly when --file lacks a value"

# Materials. Each case renders a Kanagawa-dark theme into a home of its own.
mhome="$test_tmp/material"
mnext="$mhome/.local/state/omarchy/current/next-theme"

material_theme() {
  rm -rf "$mhome"
  mkdir -p "$mnext" "$mhome/.config/omarchy/materials"
  printf 'background = "#1f1f28"\nforeground = "#dcd7ba"\naccent = "#7e9cd8"\n%s\n' "$1" >"$mnext/colors.toml"
}

render_material() {
  HOME="$mhome" XDG_STATE_HOME="$mhome/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-set-templates" 2>"$test_tmp/material.err"
}

# Runs the theme's material.lua as Hyprland would and prints each option it
# sets as path=value, and each animation's speed.
material_options() {
  luac -p "$mnext/material.lua" || fail "a material renders valid Lua"
  ROOT="$ROOT" SOFTWARE="${SOFTWARE:-false}" lua - "$mnext/material.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path
o = { software_rendering_defaults = function() return os.getenv("SOFTWARE") == "true" end }
local lines = {}
local function flatten(path, value)
  if type(value) ~= "table" then
    lines[#lines + 1] = path .. "=" .. tostring(value)
  elseif #value > 0 then
    lines[#lines + 1] = path .. "=" .. table.concat(value, ",")
  else
    for key, inner in pairs(value) do
      flatten(path == "" and key or path .. "." .. key, inner)
    end
  end
end
hl = {
  config = function(config) flatten("", config) end,
  curve = function() end,
  animation = function(animation) lines[#lines + 1] = "animation." .. animation.leaf .. "=" .. animation.speed end,
}
dofile(arg[1])
table.sort(lines)
print(table.concat(lines, "\n"))
LUA
}

expect_options() {
  local options="$1" option
  shift
  for option in "$@"; do
    grep -Fxq -- "$option" <<<"$options" || fail "$option" "$options"
  done
}

terminals=(foot.ini ghostty.conf kitty.conf alacritty.toml)

material_theme ""
render_material
[[ ! -e $mnext/material.lua ]] || fail "a theme without a material gets no material.lua"
for file in hyprland.lua "${terminals[@]}"; do
  cp "$mnext/$file" "$test_tmp/plain.$file"
done

# An opaque material leaves every terminal as a plain theme has it.
material_theme 'material = "paper"'
render_material
for file in hyprland.lua "${terminals[@]}"; do
  cmp -s "$test_tmp/plain.$file" "$mnext/$file" || fail "an opaque material leaves $file as a plain theme has it"
done

# A see-through one only adds its surface lines after them.
material_theme 'material = "frosted"'
render_material
cmp -s "$test_tmp/plain.hyprland.lua" "$mnext/hyprland.lua" || fail "a material leaves hyprland.lua as a plain theme has it"
declare -A surface=(
  [foot.ini]=$'alpha=0.50'
  [ghostty.conf]=$'background-opacity = 0.50\ngtk-custom-css = '"$ROOT/default/gtk/glass.css"
  [kitty.conf]=$'background_opacity 0.50'
  [alacritty.toml]=$'\n[window]\nopacity = 0.50'
)
for file in "${terminals[@]}"; do
  size=$(stat -c %s "$test_tmp/plain.$file")
  cmp -s -n "$size" "$test_tmp/plain.$file" "$mnext/$file" || fail "a see-through material keeps $file as a plain theme has it"
  [[ $(tail -c +$((size + 1)) "$mnext/$file") == "${surface[$file]}" ]] || fail "a see-through material adds only its surface to $file" "$(tail -c +$((size + 1)) "$mnext/$file")"
done
pass "a theme without a material, or with an opaque one, keeps Hyprland and the terminals as they were"

declare -A built_in=(
  [metal]="general.border_size=1 general.gaps_in=3 decoration.rounding=2 decoration.shadow.sharp=true decoration.shadow.offset=1,1 decoration.shadow.color=rgba(000000a6) decoration.dim_inactive=true decoration.dim_strength=0.14 animation.windows=1.8"
  [paper]="general.gaps_out=12 decoration.shadow.range=6 decoration.shadow.render_power=4 decoration.shadow.offset=5,5 decoration.shadow.color=rgba(00000059) animation.windows=3.6"
  [porcelain]="decoration.rounding=16 decoration.rounding_power=3.5 decoration.shadow.range=36 decoration.shadow.sharp=false decoration.shadow.offset=7,7 animation.windows=4.2"
  [frosted]="decoration.blur.enabled=true decoration.blur.variant=kawase decoration.blur.size=10 decoration.blur.passes=4 decoration.blur.vibrancy=0.55 decoration.blur.vibrancy_darkness=0.25"
  [etched]="decoration.blur.variant=frost decoration.blur.glass.size=18 decoration.blur.glass.refraction=20 decoration.blur.glass.roughness=1.0 decoration.rounding_power=2.8"
  [liquid-glass]="general.border_size=0 decoration.rounding=24 decoration.blur.variant=acrylic decoration.blur.acrylic.bulb=38 decoration.blur.acrylic.refraction=40 decoration.blur.acrylic.aberration=0.22 decoration.blur.acrylic.clarity=0.36 decoration.blur.acrylic.tint=rgba(1f1f288c) decoration.shadow.offset=7,7"
)
for name in "$ROOT"/default/materials/*.toml; do
  name=${name##*/}
  name=${name%.toml}
  [[ -n ${built_in[$name]:-} ]] || fail "every built-in material is tested ($name)"
  material_theme "material = \"$name\""
  render_material
  [[ ! -s $test_tmp/material.err ]] || fail "the built-in $name is read without a warning" "$(<"$test_tmp/material.err")"
  read -ra wanted <<<"${built_in[$name]}"
  expect_options "$(material_options)" "${wanted[@]}"
done
(( ${#built_in[@]} == 6 )) || fail "Omarchy ships six materials"
pass "every built-in material renders valid Lua with its own options"

material_theme 'material = "liquid-glass"'
render_material
! SOFTWARE=true material_options | grep -q '^decoration\.blur' || fail "a material leaves blur off when the session renders on the CPU"
pass "a material leaves blur off when the session renders on the CPU"

material_theme 'material = "obsidian"'
cat >"$mhome/.config/omarchy/materials/obsidian.toml" <<'EOF'
# A user's own material.
border_size = 2
rounding = 6
shadow_range = 20
shadow_lift = 4
shadow_alpha = 0.5
blur_variant = "frost"
glass_size = 30
surface_alpha = 0.8
motion = "snap"
EOF
render_material
expect_options "$(material_options)" general.border_size=2 decoration.rounding=6 decoration.shadow.offset=3,3 decoration.blur.variant=frost decoration.blur.glass.size=30 animation.windows=1.8
grep -Fxq 'alpha=0.8' "$mnext/foot.ini" || fail "a user's material reaches the terminals"
pass "a user's own material in ~/.config/omarchy/materials works"

# A user's material of a built-in's name replaces it, and may start from it.
material_theme 'material = "paper"'
printf 'base = "paper"\nshadow_lift = 0\n' >"$mhome/.config/omarchy/materials/paper.toml"
render_material
expect_options "$(material_options)" decoration.shadow.offset=0,0 decoration.shadow.range=6
pass "a user's material may replace a built-in and start from it"

material_theme ""
printf 'base = "liquid-glass"\nrounding = 30\nacrylic_tint_alpha = 0.2\n' >"$mnext/material.toml"
render_material
expect_options "$(material_options)" decoration.rounding=30 general.border_size=0 decoration.blur.variant=acrylic "decoration.blur.acrylic.tint=rgba(1f1f2833)"
pass "a theme's own material.toml starts from a built-in and changes some keys"

material_theme $'material = "liquid-glass"\nlight_angle = "315"\nacrylic_clarity = "0.50"'
render_material
expect_options "$(material_options)" decoration.shadow.offset=-7,-7 decoration.blur.acrylic.clarity=0.5 decoration.rounding=24
pass "material keys in colors.toml override the material"

material_theme $'material = "liquid-glass"\nacrylic_aberration = "0.99"\nlight_angle = "0) os.exit(3) --"\nblur_variant = "lava"\nrounding = "999"\nshadow_sharp = "yes"'
render_material
! grep -q 'os.exit\|lava\|yes' "$mnext/material.lua" || fail "a material value of the wrong shape never reaches Lua"
expect_options "$(material_options)" decoration.blur.acrylic.aberration=0.25 decoration.shadow.offset=7,7 decoration.blur.variant=acrylic decoration.rounding=100 decoration.shadow.sharp=false
grep -q 'skipping material light_angle' "$test_tmp/material.err" || fail "a skipped material value is reported"
pass "material values are clamped into range, and any other shape is skipped"

for name in "../../etc/passwd" "Paper" "paper.toml"; do
  material_theme "material = \"$name\""
  render_material
  [[ ! -e $mnext/material.lua ]] || fail "a material name that is not a plain name is refused ($name)"
done
material_theme ""
printf 'base = "../materials/paper"\n' >"$mnext/material.toml"
render_material
[[ ! -e $mnext/material.lua ]] || fail "a base that is not a plain name is refused"
pass "a material name that is not a plain name is refused"

# Glassy loads the GTK blur into Ghostty too, so a see-through material that
# already did leaves Ghostty with one.
material_theme 'material = "frosted"'
mkdir -p "$mhome/.local/state/omarchy/toggles/hypr"
touch "$mhome/.local/state/omarchy/toggles/hypr/window-glassy.lua"
render_material
(( $(grep -c 'gtk/glass.css' "$mnext/ghostty.conf") == 1 )) || fail "Glassy and a material load Ghostty's blur once"
pass "Glassy and a material load Ghostty's blur once"
