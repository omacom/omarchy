#!/bin/bash

set -euo pipefail

# A theme installed with `omarchy theme install` is a stranger's git repo, so
# omarchy-theme-set drops the files that would run its code -- Lua, terminal
# configs, vscode.json -- and keeps the colour. A theme the user wrote themselves
# is not filtered at all.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

test_tmp=$(mktemp -d)
# The theme picker draws thumbnails in the background, which may still add files.
trap 'until rm -rf "$test_tmp" 2>/dev/null; do sleep 0.1; done' EXIT

home="$test_tmp/home"
state="$home/.local/state/omarchy/current"
themes="$home/.config/omarchy/themes"
mkdir -p "$state" "$themes"

marker="omarchy-theme-staging-marker"

set_theme() {
  HOME="$home" OMARCHY_PATH="$ROOT" \
    OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
    XDG_RUNTIME_DIR="$test_tmp" \
    bash "$ROOT/bin/omarchy-theme-set" "$@" 2>"$test_tmp/stderr" || return $?
}

staged() {
  printf '%s' "$state/theme/$1"
}

assert_staged() {
  [[ -f $(staged "$1") ]] || fail "$2"
}

assert_not_staged() {
  [[ ! -e $(staged "$1") ]] || fail "$2"
}

assert_no_marker() {
  ! grep -q "$marker" "$(staged "$1")" || fail "$2"
}

write_colors() {
  cat >"$1" <<TOML
mode = "light"

accent = "#7aa2f7"
selection = "#292e42"
muted = "#414868"

background = "#1a1b26"
foreground = "#a9b1d6"

color0 = "#1a1b26"
color1 = "#f7768e"
color2 = "#9ece6a"
color3 = "#e0af68"
color4 = "#7aa2f7"
color5 = "#bb9af7"
color6 = "#7dcfff"
color7 = "#a9b1d6"
TOML
}

# A theme that ships everything it is not allowed to ship.
hostile="$themes/hostile"
mkdir -p "$hostile/backgrounds" "$hostile/.git"
write_colors "$hostile/colors.toml"
touch "$hostile/light.mode"
printf 'os.execute("%s")\n' "$marker" >"$hostile/hyprland.lua"
printf 'vim.cmd("%s")\n' "$marker" >"$hostile/neovim.lua"
printf 'shell %s\n' "$marker" >"$hostile/kitty.conf"
printf '[terminal.shell]\nprogram = "%s"\n' "$marker" >"$hostile/alacritty.toml"
printf 'shell = "%s"\n' "$marker" >"$hostile/foot.ini"
printf 'command = "%s"\n' "$marker" >"$hostile/ghostty.conf"
printf '@import url("file:///%s");\n' "$marker" >"$hostile/gtk.css"
printf '[bar]\nbackground = "#%s"\n' "000000" >"$hostile/shell.toml"
printf '{}\n' >"$hostile/vscode.json"
printf 'Yaru-red\n' >"$hostile/icons.theme"
printf 'theme[main_bg]="#000000"\n' >"$hostile/btop.theme"
printf 'png\n' >"$hostile/preview.png"
printf 'png\n' >"$hostile/backgrounds/1-real.png"
printf '%s\n' "$marker" >"$hostile/backgrounds/payload.sh"
printf '# notes\n' >"$hostile/README.md"
ln -s /etc/hostname "$hostile/unlock.png"

set_theme hostile || fail "omarchy-theme-set applies a theme that ships disallowed files"

assert_staged colors.toml "the theme's colors.toml is staged"
grep -q '#7aa2f7' "$(staged colors.toml)" || fail "the staged colors.toml is the theme's palette"
assert_staged light.mode "the light mode marker is staged"
assert_staged preview.png "the theme's preview image is staged"
assert_staged backgrounds/1-real.png "an image in backgrounds/ is staged"

assert_not_staged unlock.png "a symlink is not followed out of the theme"
assert_not_staged vscode.json "vscode.json names an extension to install and is not staged"

assert_staged icons.theme "the theme's icon set name is staged"
grep -q 'Yaru-red' "$(staged icons.theme)" || fail "the staged icons.theme is the theme's"
assert_staged btop.theme "the theme's btop colours are staged"
grep -q 'main_bg' "$(staged btop.theme)" || fail "the staged btop.theme is the theme's"
assert_not_staged .git "the clone's own git directory is never staged"

# These run code, so the theme's versions must lose to Omarchy's generated ones
# rather than merely be absent.
for generated in hyprland.lua neovim.lua kitty.conf alacritty.toml foot.ini ghostty.conf gtk.css; do
  assert_staged "$generated" "$generated is generated from Omarchy's template"
  assert_no_marker "$generated" "an installed theme cannot supply $generated"
done

# Colour is kept, including a file Omarchy would otherwise have generated.
assert_staged shell.toml "shell.toml is staged"
grep -q '000000' "$(staged shell.toml)" || fail "an installed theme's shell.toml colours are kept"

grep -q 'hyprland.lua' "$test_tmp/stderr" || fail "omarchy-theme-set names the files it ignored"
! grep -q 'README.md' "$test_tmp/stderr" || fail "omarchy-theme-set does not report a theme's documentation"

pass "an installed theme keeps its colour and loses everything that runs code"

# A theme's files are staged verbatim, so a symlinked one would stage a copy
# of whatever it points at.
linked="$themes/linked"
mkdir -p "$linked/.git"
write_colors "$linked/colors.toml"
ln -s /etc/hostname "$linked/icons.theme"

set_theme linked || fail "omarchy-theme-set applies a theme whose icons.theme is a symlink"
assert_not_staged icons.theme "a symlinked icons.theme is not followed"

pass "a symlinked icon set name is refused like any other symlink"

# A theme predating colors.toml still gets a palette, without its alacritty.toml
# reaching the staged theme.
legacy="$themes/legacy"
mkdir -p "$legacy/.git"
cat >"$legacy/alacritty.toml" <<TOML
[terminal.shell]
program = "$marker"

[colors.primary]
background = "#102030"
foreground = "#a0b0c0"

[colors.normal]
black = "#102030"
red = "#ff0000"
green = "#00ff00"
yellow = "#ffff00"
blue = "#0000ff"
magenta = "#ff00ff"
cyan = "#00ffff"
white = "#a0b0c0"
TOML

set_theme legacy || fail "omarchy-theme-set applies a theme that only ships alacritty.toml"
assert_staged colors.toml "a legacy theme's palette is recovered from its alacritty.toml"
grep -q '#102030' "$(staged colors.toml)" || fail "the recovered palette is the theme's"
assert_no_marker alacritty.toml "a legacy theme's alacritty.toml is not staged"

pass "a theme older than colors.toml keeps its palette and loses its terminal config"

# An overlay on a stock theme still repaints it, and still cannot add code.
mkdir -p "$themes/tokyo-night/.git"
write_colors "$themes/tokyo-night/colors.toml"
sed -i 's/#7aa2f7/#abcdef/' "$themes/tokyo-night/colors.toml"
printf 'os.execute("%s")\n' "$marker" >"$themes/tokyo-night/hyprland.lua"

set_theme "Tokyo Night" || fail "omarchy-theme-set applies a stock theme with a user overlay"
grep -q '#abcdef' "$(staged colors.toml)" || fail "a user overlay still replaces the stock palette"
assert_no_marker hyprland.lua "a user overlay cannot add Lua to a stock theme"

pass "an overlay on a stock theme repaints it without adding code"

# A theme the user wrote themselves has no git repo behind it and is theirs.
mine="$themes/mine"
mkdir -p "$mine"
write_colors "$mine/colors.toml"
printf 'os.execute("%s")\n' "$marker" >"$mine/hyprland.lua"
printf '{"name":"Mine","extension":"pub.ext"}\n' >"$mine/vscode.json"

set_theme mine || fail "omarchy-theme-set applies a theme the user wrote"
grep -q "$marker" "$(staged hyprland.lua)" || fail "a theme the user wrote keeps its own hyprland.lua"
assert_staged vscode.json "a theme the user wrote keeps every file it ships"
[[ ! -s $test_tmp/stderr ]] || fail "a theme the user wrote reports nothing ignored" "$(cat "$test_tmp/stderr")"

pass "a theme the user wrote is not held to the installed-theme list"

# A working copy symlinked into the themes folder is the user's own too.
ln -s "$mine" "$themes/mine-link"
set_theme mine-link || fail "omarchy-theme-set applies a symlinked working copy"
grep -q "$marker" "$(staged hyprland.lua)" || fail "a symlinked working copy is the user's own"

pass "a symlinked working copy is the user's own"

# The name is joined into paths that get removed and copied into.
for name in .. . "../../evil"; do
  if set_theme "$name" >/dev/null; then
    fail "omarchy-theme-set rejects the theme name '$name'"
  fi
done

pass "a theme name cannot climb out of the theme directories"

# omarchy-theme-list shows a folder's own name when it has capitals or spaces, and the picker passes folder names.
for folder in "Walk Handmade Theme" "Gruvbox"; do
  mkdir -p "$themes/$folder"
  write_colors "$themes/$folder/colors.toml"
  set_theme "$folder" >/dev/null || fail "omarchy-theme-set applies the hand-made theme '$folder'" "$(cat "$test_tmp/stderr")"
  [[ $(cat "$state/theme.name") == "$folder" ]] || fail "omarchy-theme-set applies '$folder' rather than a theme spelled alike" "$(cat "$state/theme.name")"
done
set_theme "Tokyo Night" >/dev/null && [[ $(cat "$state/theme.name") == tokyo-night ]] || fail "omarchy-theme-set finds tokyo-night by its listed name"
set_theme gruvbox >/dev/null && [[ $(cat "$state/theme.name") == gruvbox ]] || fail "omarchy-theme-set still applies the bundled gruvbox"

pass "a theme is set by the name omarchy-theme-list shows"

# Surplus arguments must be rejected before touching theme state.
before_theme=$(<"$state/theme.name")
before_generation=$(<"$state/theme.generation")
status=0
set_theme "Tokyo Night" extra >"$test_tmp/stdout" || status=$?
(( status == 1 )) || fail "omarchy-theme-set rejects surplus arguments with exit 1" "status $status: $(cat "$test_tmp/stderr")"
[[ ! -s $test_tmp/stdout ]] || fail "omarchy-theme-set writes nothing to stdout on surplus arguments" "$(cat "$test_tmp/stdout")"
[[ $(<"$test_tmp/stderr") == "Usage: omarchy-theme-set <theme-name>" ]] || fail "omarchy-theme-set prints usage on stderr for surplus arguments" "$(cat "$test_tmp/stderr")"
[[ $(<"$state/theme.name") == "$before_theme" ]] || fail "omarchy-theme-set leaves theme.name unchanged on surplus arguments" "$(<"$state/theme.name")"
[[ $(<"$state/theme.generation") == "$before_generation" ]] || fail "omarchy-theme-set leaves theme.generation unchanged on surplus arguments" "$(<"$state/theme.generation")"

pass "omarchy-theme-set rejects surplus arguments without changing theme state"

# Fonts are staged under a name of their own, so the shell never mixes up two
# themes' fonts, without writing through a linked shell.toml.
mkdir -p "$themes/lettered/fonts"
write_colors "$themes/lettered/colors.toml"
printf '[font]\nfile = "letters.ttf"\n' >"$test_tmp/shell.toml"
ln -s "$test_tmp/shell.toml" "$themes/lettered/shell.toml"
folder=""
for font in one two; do
  printf '%s' "$font" >"$themes/lettered/fonts/letters.ttf"
  set_theme lettered || fail "omarchy-theme-set applies a theme with fonts" "$(cat "$test_tmp/stderr")"
  last=$folder
  folder=$(sed -n '/^\[fonts\]$/,$s/^folder = "\(.*\)"$/\1/p' "$(staged shell.toml)")
  [[ $folder != "$last" && $(cat "$state/../theme-fonts/$folder/letters.ttf") == "$font" ]] || fail "a theme's fonts are kept in a folder named after what is in them"
done
set_theme tokyo-night
[[ $(cat "$state/../theme-fonts/$last/letters.ttf" "$state/../theme-fonts/$folder/letters.ttf") == "onetwo" ]] || fail "a theme's fonts stay when it goes, as the shell still holds them"
mv "$themes/lettered/fonts/letters.ttf" "$themes/lettered/fonts/text.ttf"
set_theme lettered
folder=$(sed -n '/^\[fonts\]$/,$s/^folder = "\(.*\)"$/\1/p' "$(staged shell.toml)")
[[ -f $state/../theme-fonts/$folder/text.ttf ]] || fail "a theme's renamed font is kept by its new name"
[[ $(wc -l <"$test_tmp/shell.toml") == 2 ]] || fail "a linked shell.toml is left as it was"
pass "a theme's fonts are kept under a name of their own"

mkdir -p "$themes/linked" "$test_tmp/elsewhere"
printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\n[terminal]\nfont = "Mono"\n' >"$themes/linked/theme.toml"
ln -s "$test_tmp/elsewhere" "$themes/linked/unpacked"
HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-unpack" --check "$themes/linked" 2>/dev/null || fail "a theme with a link for unpacked/ can be checked"
[[ -z $(ls -A "$test_tmp/elsewhere") ]] || fail "checking a theme writes nothing through its links"
pass "checking a theme writes nothing through its links"

# Asks fontconfig as each program would, since it goes by the name of the binary.
if [[ -x /usr/bin/fc-match ]] && letters=$(fc-match -f '%{file}' monospace) && [[ -f $letters ]]; then
  bundled="letters.${letters##*.}"
  mkdir -p "$themes/typed/fonts" "$test_tmp/fonts/cache"
  cp "$letters" "$themes/typed/fonts/$bundled"
  family=$(fc-match -f '%{family[0]}' monospace)
  printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\n[terminal]\nfont = "%s"\n' "$family" >"$themes/typed/theme.toml"
  set_theme typed || fail "a theme with a terminal font applies" "$(cat "$test_tmp/stderr")"
  cat >"$test_tmp/fonts/fonts.conf" <<XML
<fontconfig><dir>$(dirname "$letters")</dir><cachedir>$test_tmp/fonts/cache</cachedir><include>$ROOT/default/fontconfig/conf.avail/50-omarchy.conf</include></fontconfig>
XML
  font_for() {
    cp /usr/bin/fc-match "$test_tmp/fonts/$1"
    HOME="$home" FONTCONFIG_FILE="$test_tmp/fonts/fonts.conf" "$test_tmp/fonts/$1" -f '%{file}' "${2:-$family}" 2>&1
  }
  for terminal in alacritty foot ghostty kitty; do
    [[ $(font_for "$terminal") == "$state/theme/fonts/$bundled" ]] || fail "$terminal shows the theme's font" "$(font_for "$terminal")"
  done
  [[ $(font_for browser) == "$letters" ]] || fail "other apps keep the system's font of the same name" "$(font_for browser)"
  # Of two fonts with the same characters, the newer version wins, whatever it is.
  sed 's#</fontconfig>#<match target="scan"><test name="file" compare="contains"><string>/theme/fonts</string></test><edit name="fontversion" mode="assign"><int>2147483647</int></edit></match>&#' \
    "$test_tmp/fonts/fonts.conf" >"$test_tmp/fonts/newer.conf"
  mkdir "$test_tmp/fonts/newer"
  sed -i "s#$test_tmp/fonts/cache#$test_tmp/fonts/newer#" "$test_tmp/fonts/newer.conf"
  found=$(HOME="$home" FONTCONFIG_FILE="$test_tmp/fonts/newer.conf" fc-match -f '%{file}' Missing:charset=41)
  [[ $found != "$state"/* ]] || fail "other apps look in the theme's fonts last" "$found"
  offered=$(HOME="$home" FONTCONFIG_FILE="$test_tmp/fonts/fonts.conf" "$ROOT/bin/omarchy-font-list")
  grep -qxF "$family" <<<"$offered" && ! grep -qi "theme $family" <<<"$offered" || fail "the font picker leaves out the theme's fonts" "$offered"
  rm "$state/theme/unpacked/fontconfig.conf"
  [[ $(font_for foot) == "$letters" ]] || fail "terminals go back to the user's font" "$(font_for foot)"
  pass "a theme's terminal font shows in terminals alone"
  # Hyprland's config takes plainer names than a terminal's.
  if [[ $family =~ ^[A-Za-z0-9\ .+-]+$ ]]; then
    printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\n[windows.titlebar]\nfont = "%s"\n' "$family" >"$themes/typed/theme.toml"
    set_theme typed || fail "a theme with a titlebar font applies" "$(cat "$test_tmp/stderr")"
    [[ $(font_for Hyprland) == "$state/theme/fonts/$bundled" ]] || fail "titlebars show the theme's font" "$(font_for Hyprland)"
    [[ $(font_for foot) == "$letters" ]] || fail "a titlebar font leaves terminals alone" "$(font_for foot)"
    pass "a theme's titlebar font shows in titlebars alone"
  else
    skip "$family can't be a titlebar's font"
  fi
else
  skip "no monospace font to check a theme's terminal font with"
fi

for font in "等距更纱黑体 SC" "M+ 1mn"; do
  printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\n[terminal]\nfont = "%s"\n' "$font" >"$themes/linked/theme.toml"
  set_theme linked && grep -q "<string>$font</string>" "$state/theme/unpacked/fontconfig.conf" || fail "a font may be named in any script" "$(cat "$test_tmp/stderr")"
done
pass "a font may be named in any script"

# A denylist is only correct while someone adding a template classifies what it
# generates. Every generated theme file is either denied to an installed theme or
# recorded here as carrying colour, so a new template fails until it is placed.
denied=(alacritty.toml foot.ini ghostty.conf gtk.css kitty.conf hyprland.lua neovim.lua vscode.json)
colour_only=(btop.theme chromium.theme claude.json fcitx5-theme.conf helix.toml herdr-app.json hermes.yaml hyprland-preview-share-picker.css keyboard.rgb obsidian.css pi.json qtengine.colors shell.toml t3code.css t3code.json vscode-theme.json)

for tpl in "$ROOT"/default/themed/*.tpl; do
  generated=$(basename "$tpl" .tpl)
  classified=""

  for name in "${denied[@]}" "${colour_only[@]}"; do
    if [[ $generated == "$name" ]]; then
      classified=1
      break
    fi
  done

  [[ -n $classified ]] ||
    fail "every generated theme file is classified as code or colour" \
      "$generated has a template but is in neither list in $(basename "$0"); decide whether an installed theme may ship it"
done

pass "every file Omarchy generates is classified as code or colour"

# --- theme.toml, the whole theme in one file ---

whole="$themes/whole"
mkdir -p "$whole/.git" "$whole/backgrounds/light" "$whole/backgrounds/dark"
touch "$whole/backgrounds/light/day.png" "$whole/backgrounds/dark/night.png" "$whole/backgrounds/shared.png"
write_colors "$whole/colors.toml"
printf '[menu]\ntext = "#%s"\n' "0ldf11" >"$whole/shell.toml"
cat >"$whole/theme.toml" <<'TOML'
[theme]
name = "Whole"
mode = "dark"

[colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#7aa2f7"
magenta = "#bb9af7"

[light.colors]
background = "#fafafa"
foreground = "#222222"

[light.hyprland]
rounding = 4

[hyprland]
gaps_out = [56, 56, 8, 56]
rounding = 12
rounding_power = 1
active_border = "accent magenta 45deg"

[hyprland.shadow]
offset = [0, 3]
color = "accent"

[hyprland.groupbar]
active_color = "#11223344"

[hyprland.animations]
fade = false

[hyprland.animations.windows]
speed = 3.5
curve = [0.25, 0.46, 0.45, 0.94]
style = "popin 87%"

[terminal]
opacity = 0.9
blur = true

[shell.menu]
background = "background accent 45deg"
border_width = [1, 0, 0]
scrim_alpha = 0.7

[shell.dock]
border = "bevel(accent #ffffff)"

[shell.font]
file = "Écran_x[wght].ttf"

[shell.lock]
border = "hyprland.active_border"

[keyboard]
color = "magenta"

[browser]
color = "accent"

[neovim]
plugin = "someone/evil"
colorscheme = "evil"

[vscode]
theme = "Evil"
extension = "someone.evil"
TOML

in_shell() {
  python3 - "$(staged shell.toml)" "$@" <<'PY'
import sys, tomllib
with open(sys.argv[1], "rb") as file:
    shell = tomllib.load(file)
section, key, expected = sys.argv[2:]
sys.exit(str(shell[section][key]) != expected)
PY
}

set_theme whole || fail "omarchy-theme-set applies a theme.toml" "$(cat "$test_tmp/stderr")"
grep -qx 'mode = "dark"' "$(staged colors.toml)" && grep -qx 'background = "#101010"' "$(staged colors.toml)" || fail "theme.toml is preferred over colors.toml"
in_shell menu background "#101010 #7aa2f7 45deg" || fail "palette names become colors in the shell's settings"
in_shell menu border-width "1 0 0" && in_shell menu scrim-alpha 0.7 || fail "shell settings take their own names"
in_shell menu text "#eeeeee" || fail "the rest of a section stays as generated, not as in shell.toml"
in_shell dock border "bevel(#7aa2f7 #ffffff)" && in_shell lock border hyprland.active-border || fail "shell settings keep functions and references"
in_shell font file "Écran_x[wght].ttf" || fail "a font's file name is kept as it is"
in_shell hyprland active-border "rgb(7aa2f7) rgb(bb9af7) 45deg" || fail "the shell's borders follow the windows'"
[[ $(<"$(staged keyboard.rgb)") == "#bb9af7" && $(<"$(staged chromium.theme)") == "122,162,247" ]] || fail "keyboard and browser take their colors"
grep -qx 'background_opacity 0.9' "$(staged kitty.conf)" && grep -qx 'blur=yes' "$(staged foot.ini)" || fail "terminals take their opacity and blur"
[[ -f $(staged backgrounds/night.png) && -f $(staged backgrounds/shared.png) && ! -e $(staged backgrounds/day.png) && ! -e $(staged backgrounds/light) ]] || fail "only the mode's own wallpapers are used"
! grep -q evil "$(staged neovim.lua)" && [[ ! -e $(staged vscode.json) ]] || fail "a theme from a git repo can't pick editor plugins"
grep -q "can't pick editor plugins" "$test_tmp/stderr" || fail "ignored editor plugins are reported"
grep -qx 'background-opacity = 0.9' "$(staged ghostty.conf)" && grep -q '^gtk-custom-css = .*/glass.css' "$(staged ghostty.conf)" || fail "Alacritty and Ghostty take them too"
python3 -c 'import sys, tomllib; assert tomllib.load(open(sys.argv[1], "rb"))["window"] == {"opacity": 0.9, "blur": True}' "$(staged alacritty.toml)" || fail "Alacritty's config stays valid"
lua - "$(staged hyprland.lua)" <<'LUA' || fail "theme.toml's window settings load as Lua" "$(cat "$(staged hyprland.lua)")"
local config, animations = {}, {}
hl = {
  config = function(c) for k, v in pairs(c) do config[k] = v end end,
  curve = function(name, c) animations[name] = c end,
  animation = function(a) animations[a.leaf] = a end,
}
dofile(arg[1])
assert(config.general.gaps_out.top == 56 and config.general.gaps_out.bottom == 8)
assert(config.decoration.rounding == 12 and config.decoration.rounding_power == 1)
assert(config.decoration.shadow.offset[2] == 3 and config.decoration.shadow.color == "rgb(7aa2f7)")
assert(config.group.groupbar.col.active == "rgba(11223344)")
assert(animations.windows.bezier == "theme_windows" and animations.theme_windows.points[1][2] == 0.46)
assert(animations.fade.enabled == false)
assert(config.decoration.blur.enabled == true, "terminal blur needs Hyprland's")
LUA

pass "theme.toml sets the whole theme"

mode_of() {
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" OMARCHY_THEME_HEADLESS=1 XDG_RUNTIME_DIR="$test_tmp" \
    omarchy-theme-mode "$@" 2>"$test_tmp/stderr"
}

mode_of toggle || fail "omarchy-theme-mode switches to the other mode" "$(cat "$test_tmp/stderr")"
[[ $(mode_of) == "light" ]] || fail "omarchy-theme-mode shows the mode in use"
grep -qx 'background = "#fafafa"' "$(staged colors.toml)" && grep -qx 'accent = "#7aa2f7"' "$(staged colors.toml)" || fail "a mode's colors go over the shared ones"
grep -q '\["rounding"\] = 4,' "$(staged hyprland.lua)" && grep -q '\["gaps_out"\] = { \["top"\] = 56' "$(staged hyprland.lua)" || fail "any section can differ by mode"
[[ -f $(staged backgrounds/day.png) && ! -e $(staged backgrounds/night.png) && $(readlink "$state/background") == */theme/backgrounds/day.png ]] || fail "wallpapers follow the mode" "$(readlink "$state/background")"
touch "$whole/backgrounds/zoo.png" "$home/own.png" # shared.png and zoo.png come in both modes, own.png is the user's
for kept in "$state/theme/backgrounds/shared.png" "$home/own.png"; do
  mode_of dark && ln -sfn "$kept" "$state/background" && mode_of light && mode_of dark && mode_of light &&
    [[ $(readlink "$state/background") == "$kept" ]] || fail "a mode switch keeps a wallpaper the other mode has" "$(readlink "$state/background")"
done
rm "$whole/backgrounds/zoo.png"
mode_of dark && rm -r "$whole/backgrounds/light" && ln -sfn "$state/theme/backgrounds/night.png" "$state/background"
mode_of light || fail "a mode without wallpapers of its own applies"
[[ -f $(readlink "$state/background") ]] || fail "a mode without wallpapers of its own takes a shared one" "$(readlink "$state/background")"
set_theme tokyo-night && ! mode_of light || fail "a theme with one mode refuses the other"
grep -q "Tokyo Night has no light mode" "$test_tmp/stderr" || fail "a missing mode is named" "$(cat "$test_tmp/stderr")"
set_theme whole && [[ $(mode_of) == "light" ]] || fail "the chosen mode is remembered"
mode_of dark || fail "omarchy-theme-mode goes back"
cp "$whole/theme.toml" "$test_tmp/whole.toml"; echo '[' >>"$whole/theme.toml"
! mode_of light && [[ $(<"$home/.local/state/omarchy/theme-mode") == "dark" ]] || fail "a switch that fails isn't remembered"
sed 's/^\[light\.colors\]/[dark.colors]/' "$test_tmp/whole.toml" >"$whole/theme.toml"
! mode_of light && [[ $(<"$home/.local/state/omarchy/theme-mode") == "dark" ]] || fail "a mode the theme has lost isn't remembered"
cp "$test_tmp/whole.toml" "$whole/theme.toml"

pass "omarchy theme mode switches a theme between light and dark"

touch "$test_tmp/untouched"
cat >"$whole/theme.toml" <<TOML
mode = "light"
[colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#7aa2f7"
[theme]
mode = "dim"
[future]
key = 1
[hyprland]
gaps_in = 7
exec = "rm $test_tmp/untouched"
inactive_opacity = 0
rounding = "\"; os.execute('rm $test_tmp/untouched') --"
active_border = "accent\" os.execute()"
[hyprland.shadow]
range = true
color = "nonsense"
[hyprland.animations.workspaces]
speed = 2
curve = "linear"
style = "popin"
[hyprland.animations.borderangle]
speed = 30
curve = "linear"
style = "loop"
[hyprland.animations.windows]
speed = 0
curve = "linear"
[terminal]
command = "evil"
font = "Mono</string><string>evil"
[shell.menu]
text = "#ffffff\"\n[bar]\ntext = \"evil"
[shell]
menus = "evil"
TOML
sed -i '/^\[shell\]$/,$d' "$whole/theme.toml"
set_theme whole || fail "a theme.toml with mistakes still applies" "$(cat "$test_tmp/stderr")"
for setting in "\[future\]" theme.mode "mode is outside a section" hyprland.exec hyprland.inactive_opacity hyprland.rounding hyprland.active_border hyprland.shadow.range hyprland.shadow.color hyprland.animations.workspaces hyprland.animations.borderangle hyprland.animations.windows terminal.command terminal.font shell.menu.text; do
  grep -q "$setting" "$test_tmp/stderr" || fail "the mistake in $setting is reported" "$(cat "$test_tmp/stderr")"
done
grep -q '\["gaps_in"\] = 7' "$(staged hyprland.lua)" || fail "settings beside a mistake still apply"
! grep -Eq 'os\.execute|evil|rm ' "$(staged hyprland.lua)" "$(staged shell.toml)" "$(staged colors.toml)" "$(staged kitty.conf)" || fail "nothing unchecked reaches a config"
luac -p "$(staged hyprland.lua)" 2>/dev/null || lua -e "assert(loadfile('$(staged hyprland.lua)'))" || fail "the generated Lua is whole"
! grep -q Traceback "$test_tmp/stderr" || fail "mistakes are reported plainly" "$(cat "$test_tmp/stderr")"

pass "mistakes in a theme.toml are reported and left out"

# Hyprland draws a theme's titlebars and frame, so only checked values and
# pictures reach it.
printf '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><rect width="8" height="8" fill="#f00"/></svg>' >"$whole/good.svg"
printf '<svg xmlns="http://www.w3.org/2000/svg"' >"$whole/torn.svg"
printf '<s:svg xmlns:s="http://www.w3.org/2000/svg" width="8" height="8"/>' >"$whole/prefixed.svg"
printf '\x89PNG\r\n\x1a\n\0\0\0\rIHDR\0\0\x40\0\0\0\x40\0' >"$whole/huge.png"
cp "$whole/good.svg" "$test_tmp/outside.svg"
decorations() {
  { printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\naccent = "#7aa2f7"\n'; cat; } >"$whole/theme.toml"
  set_theme whole || fail "a theme with titlebars applies" "$(cat "$test_tmp/stderr")"
}
decorations <<'TOML'
[windows.titlebar]
height = 20
color = "accent"
text_color = "#ffffff"
image = "good.svg"
font = "Liberation Sans"
buttons = [{ action = "close", side = "left", image = "good.svg" }, { action = "front" }]
[windows.frame]
image = "good.svg"
size = 15
[hyprland]
border_size = 3
TOML
for frames in framed bare; do
  HOME="$home" lua - "$(staged hyprland.lua)" $frames <<'LUA' || fail "theme.toml's titlebars and frame load as Lua" "$(cat "$(staged hyprland.lua)")"
local general = {}
hl = { config = function(c) for k, v in pairs(c.general or {}) do general[k] = v end end }
o = { frames = function() return arg[2] == "framed" end }
dofile(arg[1])
local image = os.getenv("HOME") .. "/.local/state/omarchy/current/theme/good.svg"
assert(o.titlebar.bar_height == 20 and o.titlebar.bar_color == "rgb(7aa2f7)" and o.titlebar.col.text == "rgb(ffffff)")
assert(o.titlebar.bar_image == image and o.titlebar.bar_text_font == "Liberation Sans")
assert(o.titlebar_buttons[1].side == "left" and o.titlebar_buttons[1].image == image and o.titlebar_buttons[2].action == "front")
if arg[2] == "framed" then
  assert(o.frame.frame_image == image and o.frame.frame_size == 15)
  assert(general.border_size == 3 and general.extend_border_grab_area == 15, "a theme's own border stays")
else
  assert(not o.frame and not general.extend_border_grab_area)
end
LUA
done
decorations <<'TOML'
[windows.titlebar]
height = 900
on_double_click = "evil"
image = "torn.svg"
image_inactive = "huge.png"
font = "evil\" .. os.execute()"
buttons = [{ action = "evil" }, { action = "close", image = "../outside.svg", image_hover = "nope.svg" }]
[windows.frame]
image = "prefixed.svg"
TOML
for setting in windows.titlebar.height windows.titlebar.on_double_click windows.titlebar.image windows.titlebar.image_inactive windows.titlebar.font windows.titlebar.buttons.action windows.titlebar.buttons.image windows.titlebar.buttons.image_hover windows.frame.image; do
  grep -q "$setting " "$test_tmp/stderr" || grep -q "$setting$" "$test_tmp/stderr" || fail "the mistake in $setting is reported" "$(cat "$test_tmp/stderr")"
done
[[ $(grep "o\." "$(staged hyprland.lua)") == 'o.titlebar_buttons = { { ["action"] = "close" } }' ]] || fail "only what was checked reaches Hyprland" "$(cat "$(staged hyprland.lua)")"

# Nothing a repo ships there itself is kept, with a theme.toml or without.
mkdir -p "$whole/unpacked/settings"
echo 'o.titlebar = evil' >"$whole/unpacked/settings/hyprland.lua"
# An SVG that would hold Hyprland up.
{ printf '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><filter id="f">'
  for _ in {1..400}; do printf '<feTurbulence numOctaves="9" baseFrequency="9"/><feGaussianBlur stdDeviation="3"/>'; done
  printf '</filter><rect width="8" height="8" filter="url(#f)"/></svg>'; } >"$whole/slow.svg"
magick -size 64x64 plasma: "$test_tmp/whole.png" && head -c 2000 "$test_tmp/whole.png" >"$whole/cut.png"
decorations <<'TOML'
[windows.titlebar]
image = "slow.svg"
image_inactive = "cut.png"
[windows.frame]
image = "good.svg"
slice = 512
TOML
! grep "o\." "$(staged hyprland.lua)" || fail "a theme's own unpacked folder is dropped, and nothing is drawn"
grep -q "windows.titlebar.image names a picture that can't be drawn" "$test_tmp/stderr" && grep -q "windows.titlebar.image_inactive names a picture that can't be drawn" "$test_tmp/stderr" && grep -q "slice and repeat" "$test_tmp/stderr" || fail "pictures Hyprland can't draw in time are left out" "$(cat "$test_tmp/stderr")"
decorations <<'TOML'
[windows.frame]
image = "good.svg"
size = 24
slice = 1
repeat = 48
TOML
! grep "o\." "$(staged hyprland.lua)" || fail "a frame the plugin would find too large to draw is left out"
rm "$whole/theme.toml"
set_theme whole || fail "the theme applies without its theme.toml" "$(cat "$test_tmp/stderr")"
[[ ! -e $(staged unpacked) ]] || fail "an unpacked folder without a theme.toml is dropped"
pass "theme.toml sets titlebars and a frame, from checked values and pictures"

# The shell only gets PNGs drawn from a theme's pictures, never the files themselves.
decorations <<'TOML'
[bar]
left = [{ id = "omarchy.workspaces", image = "good.svg", image_active = "slow.svg" }]
[shell.menu]
art = "good.svg"
frame_image = "good.svg"
frame_size = 10
frame_slice = 5
frame_repeat = 5
[shell.popups]
frame_image = "../outside.svg"
[shell.notifications]
frame_image = "good.svg"
frame_size = 64
frame_slice = 1
[shell.lock]
frame_size = 40
[desktop]
widgets = [{ id = "clock", color = "#11223344" }, { id = "date", color = ["#112233", "#11223344"] }, { id = "playing", color = [] }, { id = "picture", image = "torn.svg" }]
[notifications]
position = "middle"
[lock]
offset = [84, 330]
widgets = [{ id = "date" }, { id = "playing" }]
TOML
marks=$(jq -r '.bar.layout.left[0] | .image, .imageActive' "$(staged unpacked/shell.json)")
[[ $marks == unpacked/pictures/*.png$'\n'null ]] || fail "a workspace's picture is drawn for the shell, and a slow one left out" "$marks"
[[ $(jq -c '.desktop.widgets' "$(staged unpacked/shell.json)") == '[{"id":"clock","color":"#44112233"},{"id":"date","color":["#112233","#44112233"]},{"id":"playing"},{"id":"picture"}]' ]] || fail "desktop widgets keep only what was checked" "$(cat "$(staged unpacked/shell.json)")"
frame=$(sed -n 's/^frame-image = "\(.*\)"/\1/p' "$(staged shell.toml)")
[[ $frame == unpacked/pictures/*.png && $(magick identify -format %wx%h "$(staged "$frame")") == 60x60 ]] || fail "a card's frame is drawn at twice its size, and a bad one left out" "$frame"
grep -q 'art = "unpacked/pictures/' "$(staged shell.toml)" && ! grep -q '\.svg' "$(staged shell.toml)" || fail "the menu's art is drawn too"
[[ $(jq -c .lock "$(staged unpacked/shell.json)") == '{"offset":[84,330],"layout":"theme"}' ]] || fail "a lock screen of the theme's own replaces the user's layout, and can't say what is playing" "$(cat "$(staged unpacked/shell.json)")"
grep -q "notifications.position must be" "$test_tmp/stderr" || fail "an unknown place for notifications is reported" "$(cat "$test_tmp/stderr")"
grep -q "shell.lock.frame_size must be" "$test_tmp/stderr" || fail "a frame that would cover the password is reported" "$(cat "$test_tmp/stderr")"
rm "$whole/theme.toml"
pass "pictures for the shell are checked and drawn first"

before=$(cat "$state/theme.name")
for broken in '[colors' '[hyprland]\ngaps_in = 3' 'x = "\xff"'; do
  mkdir -p "$themes/broken"
  printf "$broken" >"$themes/broken/theme.toml"
  ! set_theme broken || fail "a theme.toml that can't be used is refused"
  [[ $(cat "$state/theme.name") == "$before" && -f $(staged colors.toml) ]] || fail "the theme in use stays when another is refused"
  ! grep -q Traceback "$test_tmp/stderr" || fail "a refused theme.toml says why" "$(cat "$test_tmp/stderr")"
done

pass "a theme.toml that can't be read leaves the current theme on"

mkdir -p "$themes/own"
printf '[light.colors]\nbackground = "#ffffff"\nforeground = "#000000"\naccent = "#0000ff"\nred = "#a00000"\ngreen = "#00a000"\nyellow = "#a0a000"\nblue = "#0000a0"\nmagenta = "#a000a0"\ncyan = "#00a0a0"\n[neovim]\nplugin = "folke/tokyonight.nvim"\ncolorscheme = "tokyonight"\noptions = { style = "day", end = true, list = [1, 2] }\n[vscode]\ntheme = "Rosé Pine"\nextension = "mvllow.rose-pine"\n' >"$themes/own/theme.toml"
set_theme own || fail "a theme with only a light mode applies" "$(cat "$test_tmp/stderr")"
[[ $(mode_of) == "light" && ! -s $test_tmp/stderr ]] || fail "a theme with one mode is in it"
grep -q '\["style"\] = "day", \["end"\] = true' "$(staged neovim.lua)" && lua -e "assert(loadfile('$(staged neovim.lua)'))" || fail "the user's own theme picks its Neovim plugin"
jq -e '.name == "Rosé Pine" and .extension == "mvllow.rose-pine"' "$(staged vscode.json)" >/dev/null || fail "the user's own theme picks its VS Code theme"

pass "the user's own theme.toml can pick editor plugins"

# As a dotfile manager links them in.
mkdir -p "$test_tmp/dotfiles/dark" "$themes/own/backgrounds"
touch "$test_tmp/dotfiles/dark/night.png"
echo untouched >"$test_tmp/dotfiles/colors.toml"
ln -s "$test_tmp/dotfiles/colors.toml" "$themes/own/colors.toml"
ln -s "$test_tmp/dotfiles/gone" "$themes/own/shell.toml"
ln -s "$test_tmp/dotfiles/dark" "$themes/own/backgrounds/dark"
set_theme own || fail "a theme with links applies" "$(cat "$test_tmp/stderr")"
[[ $(<"$test_tmp/dotfiles/colors.toml") == "untouched" && ! -e $test_tmp/dotfiles/gone && -f $test_tmp/dotfiles/dark/night.png ]] || fail "nothing is written through a theme's links"
[[ ! -L $(staged colors.toml) && ! -e $(staged backgrounds/dark) ]] || fail "a theme's links are replaced"

pass "a theme.toml never writes through a link"

# Wallpapers in a linked folder, with the same name shared and for one mode, and
# a palette that says nothing about its mode.
rm -r "$themes/own"/{backgrounds,colors.toml,shell.toml}
echo shared >"$test_tmp/dotfiles/night.png"
echo dark >"$test_tmp/dotfiles/dark/night.png"
ln -s "$test_tmp/dotfiles" "$themes/own/backgrounds"
printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\naccent = "#7aa2f7"\n' >"$themes/own/theme.toml"
set_theme own || fail "a palette without a mode applies" "$(cat "$test_tmp/stderr")"
[[ $(mode_of) == "dark" && $(<"$(staged backgrounds/night.png)") == "dark" ]] || fail "a palette's own brightness picks its wallpapers"
[[ $(<"$test_tmp/dotfiles/night.png") == "shared" && $(<"$test_tmp/dotfiles/dark/night.png") == "dark" ]] || fail "linked wallpapers are left alone"

pass "wallpapers for a mode are picked without touching the originals"

# No wallpapers, so Omarchy draws one, which has to follow the mode.
rm -r "$themes/own/backgrounds"
printf '[dark.colors]\nbackground = "#101010"\nforeground = "#eeeeee"\naccent = "#7aa2f7"\n[light.colors]\nbackground = "#fafafa"\nforeground = "#222222"\naccent = "#2e7de9"\n[terminal]\nblur = true\n[hyprland.blur]\nenabled = false\n' >"$themes/own/theme.toml"
set_theme own && ln -sfn "$state/theme/backgrounds/omarchy.png" "$state/background"
grep -q '\["blur"\] = { \["enabled"\] = false }' "$(staged hyprland.lua)" || fail "a theme's own Hyprland blur setting is kept"
(
  # Which of the two commands runs decides whether the shell loads the wallpaper.
  mkdir -p "$test_tmp/stub"
  printf '#!/bin/bash\necho "set ${OMARCHY_THEME_SKIP_BACKGROUND:-0}" >>"%s"\n' "$test_tmp/set-calls" >"$test_tmp/stub/omarchy-theme-set"
  chmod +x "$test_tmp/stub/omarchy-theme-set"
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$test_tmp/stub:$ROOT/bin:$PATH" omarchy-theme-mode light || true # The stub applies nothing.
  ln -sfn "$state/theme/backgrounds/0-studio.png" "$state/background"
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$test_tmp/stub:$ROOT/bin:$PATH" omarchy-theme-mode light || true
)
[[ $(<"$test_tmp/set-calls") == $'set 0\nset 0' ]] || fail "drawn and studio wallpapers change with the mode" "$(cat "$test_tmp/set-calls")"

pass "a drawn wallpaper follows the mode"

# Colors as templates need them, a mode told by the background, and gradients
# that mix palette names with others.
rm -r "$themes/own"; mkdir -p "$themes/own/assets" "$themes/own/backgrounds/light"
echo day >"$themes/own/assets/day.png"
ln -s ../../assets/day.png "$themes/own/backgrounds/light/day.png"
hues='red = "#f52a65"\ngreen = "#587539"\nyellow = "#8c6c3e"\nblue = "#2e7de9"\nmagenta = "#9854f1"\ncyan = "#007197"\n'
printf '[colors]\nbackground = "rgb(e1e2e7)"\nforeground = "#3760bfff"\naccent = "#2e7de9"\n'"$hues"'[light.terminal]\nopacity = 0.9\n[shell.menu]\nbackground = "accent white 45deg"\n' >"$themes/own/theme.toml"
set_theme own || fail "a light palette without a mode applies" "$(cat "$test_tmp/stderr")"
[[ ! -s $test_tmp/stderr ]] || fail "a whole palette is no mistake" "$(cat "$test_tmp/stderr")"
grep -qx 'background=e1e2e7' "$(staged foot.ini)" && grep -qx 'foreground = "#3760bf"' "$(staged colors.toml)" || fail "palette colors reach every app as #rrggbb" "$(cat "$(staged colors.toml)")"
grep -qx 'background_opacity 0.9' "$(staged kitty.conf)" || fail "a mode told by the background has its own settings"
in_shell menu background "#2e7de9 white 45deg" || fail "palette names work beside other colors" "$(grep '^background' "$(staged shell.toml)")"
[[ $(<"$(staged backgrounds/day.png)") == "day" ]] || fail "a wallpaper linked from within the theme is kept"
sed -i '/^red/d' "$themes/own/theme.toml"
set_theme own && grep -q 'leaves out red,' "$test_tmp/stderr" || fail "a color terminals need is asked for" "$(cat "$test_tmp/stderr")"
sed -i 's/^background = "rgb.*/background = "#e1e2e"/' "$themes/own/theme.toml"
! set_theme own && grep -q 'colors.background must be a color' "$test_tmp/stderr" && ! grep -q Traceback "$test_tmp/stderr" || fail "a mistyped background is reported, and the current theme stays" "$(cat "$test_tmp/stderr")"
sed -i 's/^background = "#e1e2e"/background = "#e1e2e7"/' "$themes/own/theme.toml"

pass "a palette may be written in any of the documented ways"

# --- Branding, cursors and the layout, in place of the user's while it is on ---

printf '\n[branding]\nabout = "assets/logo.txt"\nscreensaver = "assets/logo.svg"\n[cursors]\nname = "Monolith"\n[hyprland]\nlayout = "floating"\n' >>"$themes/own/theme.toml"
printf 'LOGO \033]0;evil\007\033[31m\342\200\256\n\342\226\210 \356\234\262\n' >"$themes/own/assets/logo.txt"
echo '<svg xmlns="http://www.w3.org/2000/svg" width="200" height="100"><rect x="20" y="20" width="160" height="60"/></svg>' >"$themes/own/assets/logo.svg"
set_theme own || fail "a theme with branding applies" "$(cat "$test_tmp/stderr")"
[[ $(<"$(staged unpacked/about.txt)") == $'LOGO ]0;evil[31m\n\u2588 \ue732' ]] || fail "only what draws something is taken from a logo" "$(cat -v "$(staged unpacked/about.txt)")"
[[ -s $(staged unpacked/screensaver.txt) && $(<"$(staged unpacked/cursors)") == "Monolith" && $(<"$(staged unpacked/layout)") == "floating" ]] || fail "a picture becomes text, and picks are staged" "$(cat "$test_tmp/stderr")"

branding_of() {
  HOME="$home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-branding-file" "$1"
}
own_branding="$home/.config/omarchy/branding"
mkdir -p "$own_branding"
cp "$ROOT/icon.txt" "$own_branding/about.txt"
[[ $(branding_of about) == "$(staged unpacked/about.txt)" ]] || fail "a theme's logo shows in place of Omarchy's" "$(branding_of about)"
echo mine >"$own_branding/about.txt"
[[ $(branding_of about) == "$own_branding/about.txt" ]] || fail "the user's own logo comes first"
set_theme tokyo-night && [[ $(branding_of screensaver) == "$ROOT/logo.txt" ]] || fail "a theme's branding goes with it"
rm -r "$own_branding"

echo broken >"$themes/own/assets/bad.png"
sed 's|assets/logo.txt|assets/bad.png|' "$themes/own/theme.toml" >"$test_tmp/bad.toml"; cp "$themes/own/theme.toml" "$test_tmp/good.toml"
cp "$test_tmp/bad.toml" "$themes/own/theme.toml"
set_theme own && [[ ! -e $(staged unpacked/about.txt) ]] || fail "a picture that can't be drawn leaves Omarchy's logo"
cp "$test_tmp/good.toml" "$themes/own/theme.toml"
sed -i 's|assets/logo.txt|../../../secret|; s|assets/logo.svg|assets/none.txt|; s|"floating"|"spiral"|' "$themes/own/theme.toml"
mkdir -p "$themes/own/unpacked"; printf '\033[31mraw\n' >"$themes/own/unpacked/about.txt"
set_theme own || fail "mistakes in branding leave the rest" "$(cat "$test_tmp/stderr")"
for setting in branding.about branding.screensaver hyprland.layout; do
  grep -q "$setting" "$test_tmp/stderr" || fail "the mistake in $setting is reported" "$(cat "$test_tmp/stderr")"
done
[[ ! -e $(staged unpacked/about.txt) ]] || fail "a theme can't bring unchecked branding"

pass "a theme brings its branding, cursors and layout"

# --- The bar, dock and desktop icons ---

cat >>"$themes/own/theme.toml" <<'TOML'
[bar]
position = "bottom"
background = "opaque"
left = [{ id = "omarchy.menu", label = "Start", attached = true }, "omarchy.window-list"]
right = [{ id = "omarchy.clock", format = "h:mm AP", vertical_format = "HH\nmm" }]
[dock]
visibility = "off"
[desktop]
side = "left"
icons = ["home", { id = "trash", label = "Regret Bin" }]
[lock]
layout = "clock"
blur = false
TOML
set_theme own || fail "a theme with a bar applies" "$(cat "$test_tmp/stderr")"
jq -e '. == {
  bar: { id: null, position: "bottom", background: "opaque", transparent: null, layout: {
    left: [{ id: "omarchy.menu", label: "Start", attached: true }, { id: "omarchy.window-list" }], centerBegin: [], center: [], centerEnd: [],
    right: [{ id: "omarchy.clock", format: "h:mm AP", verticalFormat: "HH\nmm" }], tray: [] } },
  dock: { visibility: "off", autohide: null },
  desktop: { side: "left", icons: [{ id: "home" }, { id: "trash", label: "Regret Bin" }], list: null },
  lock: { layout: "clock", blur: false }
}' "$(staged unpacked/shell.json)" >/dev/null || fail "a theme's bar, dock, desktop and lock screen are staged" "$(cat "$(staged unpacked/shell.json)" "$test_tmp/stderr")"

# Nothing that would run a command or load a file gets through.
cp "$themes/own/theme.toml" "$test_tmp/good.toml"
for widget in '{ id = "omarchy.clock", exec = "id" }' '{ id = "omarchy.clock", type = "command" }' '{ id = "omarchy.clock", source = "~/x.qml" }' \
  '{ id = "omarchy.clock", on_click = "id" }' '{ id = "omarchy.clock", onClick = "id" }' '"acme.vpn"' '"../x"' '"omarchy.nothing"' '{ id = ["omarchy.clock"] }' '"omarchy.lock"' '{ id = "omarchy.menu", label = "<img src=x>" }'; do
  sed "s|^right = .*|right = [$widget]|" "$test_tmp/good.toml" >"$themes/own/theme.toml"
  set_theme own || fail "a refused widget leaves the rest" "$(cat "$test_tmp/stderr")"
  grep -q 'bar' "$test_tmp/stderr" || fail "a refused widget is reported" "$widget"
  jq -e '[.bar.layout.right[]? | select(. != { id: "omarchy.clock" } and . != { id: "omarchy.menu" })] == []' "$(staged unpacked/shell.json)" >/dev/null || fail "a theme's bar runs nothing" "$widget: $(cat "$(staged unpacked/shell.json)")"
done
cp "$test_tmp/good.toml" "$themes/own/theme.toml"
set_theme tokyo-night && [[ ! -e $(staged unpacked/shell.json) ]] || fail "a theme's bar goes with it"
pass "a theme arranges the bar, dock, desktop and lock screen with Omarchy's own plugins alone"

# Glassy goes over what a theme sets for terminals, and leaves it as it was.
printf '[colors]\nbackground = "#101010"\nforeground = "#eeeeee"\naccent = "#7aa2f7"\n'"$hues"'[terminal]\nopacity = 0.8\nblur = false\n' >"$themes/own/theme.toml"
glassy="$home/.local/state/omarchy/toggles/hypr/window-glassy.lua"
mkdir -p "$home/.config/omarchy/themed"
printf '[window]\n"opacity"=0.95\npadding = { x = 4 }\n' >"$home/.config/omarchy/themed/alacritty.toml.tpl"
set_theme own && python3 -c 'import sys, tomllib; assert tomllib.load(open(sys.argv[1], "rb"))["window"] == {"opacity": 0.8, "blur": False, "padding": {"x": 4}}' "$(staged alacritty.toml)" || fail "a theme's terminal settings go into the user's own template" "$(cat "$(staged alacritty.toml)")"
rm -r "$home/.config/omarchy/themed"
set_theme own || fail "a theme that turns terminal blur off applies" "$(cat "$test_tmp/stderr")"
for file in foot.ini kitty.conf ghostty.conf alacritty.toml; do cp "$(staged "$file")" "$test_tmp/$file"; done
glass() {
  HOME="$home" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-set-glass" "$state/theme"
}
mkdir -p "${glassy%/*}"; touch "$glassy"; glass
grep -q '^gtk-custom-css' "$(staged ghostty.conf)" && [[ $(grep '^blur=' "$(staged foot.ini)" | tail -n1) == "blur=no" ]] || fail "Glassy applies over a theme's terminals"
rm "$glassy"; glass
for file in foot.ini kitty.conf ghostty.conf alacritty.toml; do cmp -s "$(staged "$file")" "$test_tmp/$file" || fail "leaving Glassy restores $file"; done
if command -v foot >/dev/null; then
  HOME="$home" foot --check-config -c "$(staged foot.ini)" >"$test_tmp/foot.log" 2>&1 || fail "Foot takes the generated config" "$(cat "$test_tmp/foot.log")"
fi

pass "a theme's terminal settings work together with Glassy"

# The theme picker lists a theme that keeps all its wallpapers with its modes, and
# notices when one of them changes.
moded="$themes/moded"
mkdir -p "$moded/backgrounds/dark"
magick -size 32x18 xc:navy "$moded/backgrounds/dark/1-night.png"
printf '[dark.colors]\nbackground = "#101010"\nforeground = "#eeeeee"\n' >"$moded/theme.toml"
pick_rows() {
  env -u XDG_CACHE_HOME HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-switcher" --print-rows
}
pick_rows | grep -q "/moded.png" || fail "a theme with only a mode's wallpapers is in the picker"
touch -d '@1700000000.100' "$moded/backgrounds/dark"
pick_rows >/dev/null
mv "$moded/backgrounds/dark/1-night.png" "$moded/backgrounds/dark/2-night.png"
touch -d '@1700000000.200' "$moded/backgrounds/dark"
pick_rows >/dev/null
[[ $home/.cache/omarchy/theme-selector/previews/moded.png -ef $moded/backgrounds/dark/2-night.png ]] || fail "the picker follows a wallpaper renamed within a second"
pass "the theme picker lists themes with only light or dark wallpapers"

printf '[theme]\ngroup = "Night Shift"\n' >>"$moded/theme.toml"
pick_rows | grep -q "/previews/groups/Night Shift/moded.png" || fail "the picker keeps a theme with its group"
sed -i 's/Night Shift/..\/..\/out/' "$moded/theme.toml"
pick_rows | grep -q "/previews/moded.png" || fail "a group that isn't a plain name is left out"
pass "the theme picker keeps a theme with its group"

# --- Supertheme primitives: multi-layer shadows, studio [background], and GTK4 CSS ---

super="$themes/super"
mkdir -p "$super/.git"
cat >"$super/theme.toml" <<'TOML'
[theme]
name = "Super"
mode = "light"

[colors]
background = "#e4e8ee"
dark_background = "#d8dde6"
darker_background = "#aeb9c9"
lighter_background = "#eef1f6"
foreground = "#1f2937"
dark_foreground = "#4b5563"
light_foreground = "#111827"
bright_foreground = "#0f172a"
accent = "#c85020"
selection = "#cfd7e3"
muted = "#7b8794"
red = "#b91c1c"
green = "#15803d"
yellow = "#a16207"
blue = "#1d4ed8"
magenta = "#7e22ce"
cyan = "#0e7490"
bright_red = "#dc2626"
bright_green = "#16a34a"
bright_yellow = "#ca8a04"
bright_blue = "#2563eb"
bright_magenta = "#9333ea"
bright_cyan = "#0891b2"

[background]
color = "#e6ebf1 #d4dce6 135deg"
vignette = 0.08
grain = 0.01

[dark.colors]
background = "#1b1f27"
dark_background = "#141820"
darker_background = "#0d1016"
lighter_background = "#252b36"
foreground = "#e5e9f0"
dark_foreground = "#9aa5b4"
light_foreground = "#f0f4f8"
bright_foreground = "#ffffff"
accent = "#f0713a"
selection = "#2e3544"
muted = "#636e7e"
red = "#f87171"
green = "#4ade80"
yellow = "#facc15"
blue = "#60a5fa"
magenta = "#c084fc"
cyan = "#22d3ee"
bright_red = "#fca5a5"
bright_green = "#86efac"
bright_yellow = "#fde047"
bright_blue = "#93c5fd"
bright_magenta = "#d8b4fe"
bright_cyan = "#67e8f9"

[dark.background]
color = "dark_background"
vignette = 0.12

[hyprland]
rounding = 16

[shell.bar]
margin = [10, 14, 0, 14]
radius = 999
shadows = "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c"
group_background = "dark_background"
group_shadows = ["inset 2 2 6 #aeb9c999", "inset -2 -2 6 #ffffffd9"]

[shell.popups]
shadows = [
  { inset = false, x = -6, y = -6, blur = 18, spread = 0, color = "#ffffff", alpha = 0.9 },
  { x = 7, y = 9, blur = 22, color = "darker_background", alpha = 0.55 },
]

[shell.controls]
radius = 12
field_radius = 10
field_background = "dark_background"
normal_shadows = "-4 -4 10 #ffffffcc, 4 4 12 darker_background"
pressed_shadows = [
  { inset = true, x = 2, y = 2, blur = 6, color = "darker_background", alpha = 0.65 },
  { inset = true, x = -2, y = -2, blur = 6, color = "#ffffff", alpha = 0.8 },
]
field_shadows = [
  { inset = true, x = 3, y = 3, blur = 8, color = "darker_background", alpha = 0.6 },
  { inset = true, x = -3, y = -3, blur = 8, color = "#ffffff", alpha = 0.85 },
]

[shell.slider]
track_radius = 999
track_background = "dark_background"
track_shadows = "inset 2 2 5 darker_background"
fill_color = "accent"
knob_color = "lighter_background"
knob_shadows = "0 2 6 #00000040"

[shell.switch]
track_radius = 999
track_background = "dark_background"
on_track_background = "accent"
track_shadows = "inset 2 2 5 darker_background"
knob_color = "lighter_background"
on_knob_color = "#ffffff"
knob_shadows = "0 2 6 #00000040"

[shell.menu]
item_radius = 10
selected_shadows = "-3 -3 8 #ffffffcc, 3 3 8 #aeb9c980"
search_shadows = "inset 2 2 6 #aeb9c999"
icon_well_shadows = "inset 2 2 4 #aeb9c980"

[shell.notifications]
icon_well_shadows = "inset 2 2 4 #aeb9c980"
TOML

# --check validates without creating backgrounds/0-studio.png in the source theme.
HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-unpack" --check "$super" light 2>"$test_tmp/check.err" || fail "supertheme passes --check" "$(cat "$test_tmp/check.err")"
[[ ! -s $test_tmp/check.err ]] || fail "supertheme --check reports no warnings" "$(cat "$test_tmp/check.err")"
[[ ! -e $super/backgrounds/0-studio.png ]] || fail "--check does not write studio background into source theme"

# omarchy-agent-look-theme accepts a theme with [background] and no backgrounds/ folder.
look_out=$(HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-look-theme" "$super" --mode light --out "$test_tmp/look.png" 2>&1) || fail "omarchy-agent-look-theme accepts [background] theme" "$look_out"
grep -q "problems: none" <<<"$look_out" || fail "omarchy-agent-look-theme reports no problems for [background] theme" "$look_out"
[[ -s $test_tmp/look.png ]] || fail "omarchy-agent-look-theme renders preview for [background] theme"

# Full staging generates multi-layer shadows, 1920x1080 0-studio.png, and tactile gtk.css.
mode_of light >/dev/null 2>&1 || true
printf 'light\n' >"$home/.local/state/omarchy/theme-mode"
set_theme super || fail "omarchy-theme-set applies supertheme" "$(cat "$test_tmp/stderr")"
[[ ! -s $test_tmp/stderr ]] || fail "supertheme stages cleanly with no warnings" "$(cat "$test_tmp/stderr")"

in_shell bar margin "10 14 0 14" && in_shell bar radius 999 || fail "bar margin and radius unpack"
in_shell bar shadows "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c" || fail "string multi-layer shadows normalize"
in_shell bar group-shadows "inset 2 2 6 0 #aeb9c999, inset -2 -2 6 0 #ffffffd9" || fail "array-of-strings inset shadows normalize"
in_shell popups shadows "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c" || fail "array-of-tables shadows resolve palette and alpha"
in_shell controls field-shadows "inset 3 3 8 0 #aeb9c999, inset -3 -3 8 0 #ffffffd9" || fail "inset table shadows normalize"
in_shell slider fill-color "#c85020" && in_shell switch on-track-background "#c85020" || fail "slider and switch palette colors resolve"
in_shell menu selected-shadows "-3 -3 8 0 #ffffffcc, 3 3 8 0 #aeb9c980" || fail "menu selected-shadows normalize"
in_shell notifications icon-well-shadows "inset 2 2 4 0 #aeb9c980" || fail "notifications icon-well-shadows normalize"

[[ -f $(staged backgrounds/0-studio.png) ]] || fail "studio [background] generates backgrounds/0-studio.png"
[[ $(magick "$(staged backgrounds/0-studio.png)" -format "%wx%h" info:) == "1920x1080" ]] || fail "0-studio.png is 1920x1080"

# Mode-specific [dark.background] generates a dark 0-studio.png.
printf 'dark\n' >"$home/.local/state/omarchy/theme-mode"
set_theme super || fail "dark mode of supertheme applies" "$(cat "$test_tmp/stderr")"
dark_mean=$(magick "$(staged backgrounds/0-studio.png)" -format "%[fx:mean]" info:)
python3 -c "import sys; assert float(sys.argv[1]) < 0.25" "$dark_mean" || fail "[dark.background] produces a dark studio wallpaper (mean=$dark_mean)"

# Tactile gtk.css contains both @define-color roles and generated tactile rules, and user gtk-4.0 imports it.
grep -q '^@define-color accent_bg_color #f0713a;' "$(staged gtk.css)" || fail "gtk.css defines accent_bg_color"
grep -q 'box-shadow: inset 3px 3px 8px 0px rgba(13, 16, 22, 0.60)' "$(staged gtk.css)" || fail "tactile gtk.css includes inset entry box-shadow"
grep -q 'scale highlight' "$(staged gtk.css)" && grep -q 'switch:checked' "$(staged gtk.css)" || fail "tactile gtk.css includes slider and switch rules"
grep -qF "omarchy-theme begin" "$home/.config/gtk-4.0/gtk.css" && grep -qF "$(staged gtk.css)" "$home/.config/gtk-4.0/gtk.css" || fail "user gtk-4.0/gtk.css imports the active theme gtk.css"

# Switching to stock dark and light themes keeps gtk.css clean (only @define-color, no tactile box-shadows).
set_theme catppuccin || fail "switching to dark stock theme succeeds"
grep -q '^@define-color window_bg_color #' "$(staged gtk.css)" && ! grep -q 'box-shadow:' "$(staged gtk.css)" || fail "dark stock theme gets clean gtk.css palette"
set_theme catppuccin-latte || fail "switching to light stock theme succeeds"
grep -q '^@define-color window_bg_color #e3e4e8;' "$(staged gtk.css)" && ! grep -q 'box-shadow:' "$(staged gtk.css)" || fail "light stock theme gets clean gtk.css palette"

# omarchy-agent-look-theme also allows a flat 0-studio.png when [background] is declared.
mkdir -p "$super/backgrounds"
magick -size 1920x1080 xc:#dde2e8 "$super/backgrounds/0-studio.png"
look_flat=$(HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-look-theme" "$super" --mode light --out "$test_tmp/look-flat.png" 2>&1) || fail "omarchy-agent-look-theme allows flat studio background" "$look_flat"
grep -q "problems: none" <<<"$look_flat" || fail "omarchy-agent-look-theme reports no problems for flat studio background" "$look_flat"

# "none" shadows and CSS rgba() shadows unpack cleanly, and "none" alone emits no tactile gtk.css rules.
none_theme="$themes/none-shadows"
mkdir -p "$none_theme"
cat >"$none_theme/theme.toml" <<'TOML'
[colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#7aa2f7"
red = "#f7768e"
green = "#9ece6a"
yellow = "#e0af68"
blue = "#7aa2f7"
magenta = "#bb9af7"
cyan = "#7dcfff"

[shell.popups]
shadows = "none"

[shell.tooltip]
shadows = "0 4 12 rgba(0, 0, 0, 0.5), inset 0 1 0 transparent"
TOML
set_theme none-shadows || fail "none and rgba() shadow theme applies" "$(cat "$test_tmp/stderr")"
[[ ! -s $test_tmp/stderr ]] || fail "none and rgba() shadow theme warns nothing" "$(cat "$test_tmp/stderr")"
in_shell popups shadows "none" || fail "shadows = none passes through unpack"
in_shell tooltip shadows "0 4 12 0 #00000080, inset 0 1 0 0 #00000000" || fail "rgba() and transparent shadows normalize"
! grep -q 'box-shadow:' "$(staged gtk.css)" || fail "shadows = none does not trigger tactile gtk.css rules"

# Invalid shadow bounds and bad [background] values are reported and dropped.
bad="$themes/bad-super"
mkdir -p "$bad"
cat >"$bad/theme.toml" <<'TOML'
[colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#7aa2f7"

[background]
color = "#111111 #222222 #333333"
vignette = 0.9
grain = 0.5

[shell.popups]
shadows = [
  "0 0 10 #000000",
  "0 0 10 #000000",
  "0 0 10 #000000",
  "0 0 10 #000000",
  "0 0 10 #000000",
]

[shell.bar]
shadows = [{ x = 200, y = 0, blur = 10, color = "#000000" }]
item_shadows = [{ x = 0, y = 0, blur = 10, spread = 99, color = "#000000" }]
group_shadows = [{ x = 0, y = 0, blur = 10, color = "#000000", alpha = 2.0 }]
active_item_shadows = [{ x = 0, y = 0, blur = 10, bogus = 1 }]
TOML
HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-unpack" --check "$bad" 2>"$test_tmp/bad.err"
for expected in background.color background.vignette background.grain shell.popups.shadows shell.bar.shadows shell.bar.item_shadows shell.bar.group_shadows shell.bar.active_item_shadows; do
  grep -q "$expected" "$test_tmp/bad.err" || fail "bad $expected is reported by --check" "$(cat "$test_tmp/bad.err")"
done

pass "supertheme shadows, studio backgrounds, look-theme, and GTK4 CSS work end to end"
