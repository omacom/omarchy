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

# A partial shell.<section>.toml replaces the keys it names and keeps the
# section's others, with or without the section's header.
merge_home="$test_tmp/merge-home"
merge_next="$merge_home/.local/state/omarchy/current/next-theme"
mkdir -p "$merge_next"
printf 'background = "#1a1b26"\nforeground = "#a9b1d6"\naccent = "#7aa2f7"\n' >"$merge_next/colors.toml"
printf '[hyprland]\nactive-border = "#ffffff"\n' >"$merge_next/shell.hyprland.toml"
printf 'text = "#ffffff"\n' >"$merge_next/shell.lock.toml"
printf 'text = "#ffffff"\n[bar]\nbackground = "#000000"\n' >"$merge_next/shell.tooltip.toml"
printf 'text = "#ffffff"\n' >"$merge_next/shell.image-picker.toml"
HOME="$merge_home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"

shell_section() {
  awk -v section="[$1]" '$0 == section { on = 1; next } /^\[/ { on = 0 } on && /^[a-z]/ { sub(/ +=/, " ="); print }' "$merge_next/shell.toml"
}

[[ $(shell_section hyprland) == $'active-border-foreground = "#a9b1d6"\nactive-border = "#ffffff"' ]] ||
  fail "a partial shell section replaces the keys it names and keeps the others" "$(shell_section hyprland)"
[[ $(shell_section lock | grep -c '^text =') == 1 && $(shell_section lock | grep -c .) == 11 ]] ||
  fail "a partial shell section replaces the keys it names and keeps the others" "$(shell_section lock)"
[[ $(shell_section tooltip | grep -c '^background =') == 1 && $(shell_section tooltip | grep '^text =') == 'text = "#ffffff"' ]] ||
  fail "a partial shell section keeps the keys only another section's header names" "$(shell_section tooltip)"
[[ $(shell_section image-picker | grep '^text =') == 'text = "#ffffff"' && $(shell_section image-picker | grep -c .) == 5 ]] ||
  fail "a partial shell section merges into the last section" "$(shell_section image-picker)"
pass "a partial shell section replaces the keys it names and keeps the others"

# The look keys of [hyprland] and the preset of [motion] are the one way a
# theme cloned from a stranger's repo shapes its windows. look renders a
# palette with the given shell.hyprland.toml, shell.motion.toml and
# shell.bar.toml and prints what follows the template's own lines in
# hyprland.lua.
look_home="$test_tmp/look-home"
look_next="$look_home/.local/state/omarchy/current/next-theme"
template_lines=$(wc -l <"$ROOT/default/themed/hyprland.lua.tpl")

look() {
  rm -rf "$look_next"
  mkdir -p "$look_next"
  printf 'background = "#1a1b26"\nforeground = "#a9b1d6"\naccent = "#7aa2f7"\n' >"$look_next/colors.toml"
  [[ -z $1 ]] || printf '%s\n' "$1" >"$look_next/shell.hyprland.toml"
  [[ -z $2 ]] || printf '%s\n' "$2" >"$look_next/shell.motion.toml"
  [[ -z ${3:-} ]] || printf '%s\n' "$3" >"$look_next/shell.bar.toml"
  HOME="$look_home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"
  tail -n +"$((template_lines + 1))" "$look_next/hyprland.lua"
}

[[ -z $(look "" "") ]] || fail "a theme without look keys gets the hyprland.lua it got before" "$(look "" "")"
pass "a theme without look keys gets the hyprland.lua it got before"

look_keys=$(cat <<'EOF'
rounding = 999
rounding-power = 3.5
border-size = 1 # thin
gaps-in = 4
gaps-out = "12"
dim-inactive = true
dim-strength = 0.2
shadow-range = 32
shadow-power = 3
shadow-sharp = false
shadow-lift = 8
shadow-alpha = 0.5
light-angle = 45
EOF
)
expected=$(cat <<'EOF'

hl.config({
  general = {
    border_size = 1,
    gaps_in = 4,
    gaps_out = 12,
  },
  decoration = {
    rounding = 32,
    rounding_power = 3.5,
    dim_inactive = true,
    dim_strength = 0.2,
    shadow = {
      enabled = true,
      range = 32,
      render_power = 3,
      sharp = false,
      offset = { -6, 6 },
      color = "rgba(00000080)",
    },
  },
})

hl.curve("theme", { type = "bezier", points = { { 0.34, 1.36 }, { 0.64, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 4.2, bezier = "theme" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.4, bezier = "theme", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.4, bezier = "linear", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 4.2, bezier = "theme" })
EOF
)
[[ $(look "$look_keys" 'preset = "spring"') == "$expected" ]] ||
  fail "look keys and a motion preset reach hyprland.lua checked and clamped" "$(look "$look_keys" 'preset = "spring"')"
pass "look keys and a motion preset reach hyprland.lua checked and clamped"

# Each value is held to its key's range, top and bottom. The light falls from
# above at 90 degrees and from the upper left when no angle is given.
look_keys=$(cat <<'EOF'
rounding = -3
rounding-power = 99
border-size = 99
gaps-in = 99
gaps-out = 999
dim-inactive = false
dim-strength = 0.9
shadow-range = 999
shadow-power = 9
shadow-sharp = true
shadow-lift = 99
shadow-alpha = 7
light-angle = 90
EOF
)
expected=$(cat <<'EOF'

hl.config({
  general = {
    border_size = 8,
    gaps_in = 32,
    gaps_out = 64,
  },
  decoration = {
    rounding = 0,
    rounding_power = 10,
    dim_inactive = false,
    dim_strength = 0.5,
    shadow = {
      enabled = true,
      range = 80,
      render_power = 4,
      sharp = true,
      offset = { 0, 32 },
      color = "rgba(000000ff)",
    },
  },
})

hl.curve("theme", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 3.6, bezier = "theme" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.8, bezier = "theme", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.6, bezier = "linear", style = "popin 90%" })
hl.animation({ leaf = "border", enabled = true, speed = 3.6, bezier = "theme" })
EOF
)
[[ $(look "$look_keys" 'preset = glide') == "$expected" ]] ||
  fail "look keys past their range are held to it" "$(look "$look_keys" 'preset = glide')"

look_keys=$(cat <<'EOF'
rounding-power = 1
dim-strength = -1
shadow-range = 5
shadow-power = 0
shadow-lift = 10
shadow-alpha = -2
EOF
)
expected=$(cat <<'EOF'

hl.config({
  decoration = {
    rounding_power = 2,
    dim_strength = 0,
    shadow = {
      enabled = true,
      range = 5,
      render_power = 1,
      offset = { 7, 7 },
      color = "rgba(00000000)",
    },
  },
})

hl.curve("theme", { type = "bezier", points = { { 0.12, 0.95 }, { 0.2, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 1.8, bezier = "theme" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2, bezier = "theme", style = "popin 94%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 0.9, bezier = "linear", style = "popin 94%" })
hl.animation({ leaf = "border", enabled = true, speed = 1.8, bezier = "theme" })
EOF
)
[[ $(look "$look_keys" "preset = 'snap'") == "$expected" ]] ||
  fail "look keys past their range are held to it" "$(look "$look_keys" "preset = 'snap'")"
pass "look keys past their range are held to it"

# shadow-range = 0 turns the shadow off, and its other keys then say nothing.
expected=$(cat <<'EOF'

hl.config({
  decoration = {
    shadow = {
      enabled = false,
      range = 0,
    },
  },
})
EOF
)
look_keys=$'shadow-range = 0\nshadow-power = 2\nshadow-sharp = true\nshadow-lift = 8\nshadow-alpha = 0.5'
[[ $(look "$look_keys" "") == "$expected" ]] || fail "shadow-range = 0 turns the shadow off" "$(look "$look_keys" "")"
pass "shadow-range = 0 turns the shadow off"

# A value never reaches Lua as written: one that is not the number, boolean or
# preset name its key takes is left out, a whole number where Hyprland takes
# only those. So is a shadow key without shadow-range, and a look key under
# another section.
look_keys=$(cat <<'EOF'
rounding = 4.5
rounding-power = "os.exit()"
border-size = 2.0
gaps-in = 1e3
gaps-out = 0x10
dim-inactive = yes
dim-strength = os.exit()
shadow-range = 12.5
shadow-alpha = 0.5
EOF
)
[[ -z $(look "$look_keys" 'preset = "bounce"') ]] ||
  fail "look keys with values of the wrong kind are left out" "$(look "$look_keys" 'preset = "bounce"')"
expected=$(cat <<'EOF'

hl.config({
  decoration = {
    shadow = {
      enabled = true,
      range = 20,
    },
  },
})
EOF
)
look_keys=$'shadow-range = 20\nshadow-power = 2.5\nshadow-sharp = 1\nshadow-lift = 4.5\nshadow-alpha = os.exit()\nlight-angle = 90'
[[ $(look "$look_keys" "") == "$expected" ]] ||
  fail "look keys with values of the wrong kind are left out" "$(look "$look_keys" "")"
[[ -z $(look "" "" $'rounding = 12\npreset = "spring"') ]] ||
  fail "look keys count only under [hyprland] and [motion]" "$(look "" "" $'rounding = 12\npreset = "spring"')"
pass "look keys with values of the wrong kind are left out"

# A hyprland.lua the theme ships is the theme's own, with or without a
# colors.toml beside it.
printf '%s\n' '-- custom hyprland' >"$look_next/hyprland.lua"
printf 'rounding = 16\n' >"$look_next/shell.hyprland.toml"
HOME="$look_home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"
[[ $(<"$look_next/hyprland.lua") == "-- custom hyprland" ]] || fail "look keys leave a hyprland.lua the theme ships alone"
rm "$look_next/colors.toml"
HOME="$look_home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates" ||
  fail "look keys leave a hyprland.lua the theme ships alone" "a theme without colors.toml fails to stage"
[[ $(<"$look_next/hyprland.lua") == "-- custom hyprland" ]] || fail "look keys leave a hyprland.lua the theme ships alone"
pass "look keys leave a hyprland.lua the theme ships alone"
