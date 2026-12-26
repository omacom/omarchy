#!/bin/bash

set -euo pipefail

# A theme installed with `omarchy theme install` is a stranger's git repo, so
# omarchy-theme-set drops the files that would run its code -- Lua, terminal
# configs, vscode.json -- and keeps the colour. A theme the user wrote themselves
# is not filtered at all.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
state="$home/.local/state/omarchy/current"
themes="$home/.config/omarchy/themes"
mkdir -p "$state" "$themes"

marker="omarchy-theme-staging-marker"

set_theme() {
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
    OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
    XDG_RUNTIME_DIR="$test_tmp" \
    bash "$ROOT/bin/omarchy-theme-set" "$1" 2>"$test_tmp/stderr" || return $?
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
for generated in hyprland.lua neovim.lua kitty.conf alacritty.toml foot.ini ghostty.conf; do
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

# A dangling personal template must not keep the matching built-in template
# from generating the active config.
mkdir -p "$home/.config/omarchy/themed"
ln -s "$test_tmp/no-such-template" "$home/.config/omarchy/themed/ghostty.conf.tpl"
set_theme hostile || fail "omarchy-theme-set skips a dangling personal template" "$(cat "$test_tmp/stderr")"
assert_staged ghostty.conf "a dangling personal template falls back to the built-in template"
rm "$home/.config/omarchy/themed/ghostty.conf.tpl"

pass "dangling personal templates fall back to built-in templates"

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

# A denylist is only correct while someone adding a template classifies what it
# generates. Every generated theme file is either denied to an installed theme or
# recorded here as carrying colour, so a new template fails until it is placed.
denied=(alacritty.toml foot.ini ghostty.conf kitty.conf hyprland.lua neovim.lua vscode.json)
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

# A generated theme copy can retain a read-only mode. Glassy appends to this
# staged copy by replacement while preserving the original file mode.
glassy_theme="$test_tmp/glassy-theme"
mkdir -p "$glassy_theme" "$home/.local/state/omarchy/toggles/hypr"
printf 'background = "#000000"\n' >"$glassy_theme/ghostty.conf"
chmod 0444 "$glassy_theme/ghostty.conf"
touch "$home/.local/state/omarchy/toggles/hypr/window-glassy.lua"
HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" \
  bash "$ROOT/bin/omarchy-theme-set-glass" "$glassy_theme" || fail "Glassy updates a read-only staged Ghostty config"
grep -q 'gtk-custom-css' "$glassy_theme/ghostty.conf" || fail "Glassy adds the GTK backdrop setting"
[[ $(stat -c '%a' "$glassy_theme/ghostty.conf") == 444 ]] || fail "Glassy preserves the staged file mode"

pass "Glassy can update a read-only staged config"

# A full temp filesystem can make the small section block itself unwritable.
# Glassy must stop before sed installs a config without its requested settings.
section_theme="$test_tmp/glassy-section-theme"
section_tmp="$test_tmp/glassy-section-tmp"
mkdir -p "$section_theme" "$section_tmp"
printf '[colors-dark]\nbackground = "#000000"\n' >"$section_theme/foot.ini"
cp "$section_theme/foot.ini" "$test_tmp/foot.before"
printf 'enable -n printf\n' >"$test_tmp/disable-builtin-printf.sh"
if section_output=$(ulimit -f 0; HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" TMPDIR="$section_tmp" BASH_ENV="$test_tmp/disable-builtin-printf.sh" \
    "$ROOT/bin/omarchy-theme-set-glass" "$section_theme" 2>&1); then
  fail "Glassy rejects a failed section-settings write"
fi
grep -qF "omarchy-theme-set-glass: failed to write section settings for $section_theme/foot.ini." <<<"$section_output" ||
  fail "Glassy reports a failed section-settings write" "$section_output"
cmp -s "$test_tmp/foot.before" "$section_theme/foot.ini" || fail "Glassy keeps the original Foot config after a failed section write"
[[ -z $(find "$section_tmp" -mindepth 1 -print -quit) ]] || fail "Glassy removes its temporary section file after a failed write"
pass "Glassy stops and cleans up when a section-settings write fails"

# A live GTK stylesheet can point at a writable file in a directory where the
# user cannot create sibling files. The live toggle must append through the
# symlink instead of replacing its target with a temporary file.
live_gtk_dir="$test_tmp/live-gtk-readonly"
live_gtk_target="$live_gtk_dir/gtk.css"
live_gtk="$home/.config/gtk-4.0/gtk.css"
mkdir -p "$live_gtk_dir" "${live_gtk%/*}"
printf '/* user gtk css */\n' >"$live_gtk_target"
chmod 555 "$live_gtk_dir"
ln -s "$live_gtk_target" "$live_gtk"
command_status=0
if live_output=$(HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" XDG_CONFIG_HOME="$home/.config" \
    "$ROOT/bin/omarchy-theme-set-glass" 2>&1); then
  :
else
  command_status=$?
fi
chmod u+w "$live_gtk_dir"
(( command_status == 0 )) || fail "Glassy appends through a writable GTK stylesheet symlink" "$live_output"
[[ -L $live_gtk && $(readlink "$live_gtk") == "$live_gtk_target" ]] || fail "Glassy preserves the GTK stylesheet symlink"
expected_import="@import url(\"file://$ROOT/default/gtk/glass.css\");"
grep -qF "$expected_import" "$live_gtk_target" ||
  fail "Glassy appends the GTK blur import to the symlink target"
pass "Glassy appends to a writable GTK stylesheet symlink without replacing it"

# The live toggle keeps its historical append semantics, including respecting
# user write permissions and following a config symlink instead of replacing it.
live_theme="$home/.local/state/omarchy/current/theme"
mkdir -p "$live_theme" "$home/.local/state/omarchy/toggles/hypr"
touch "$home/.local/state/omarchy/toggles/hypr/window-glassy.lua"
printf 'background = "#000000"\n' >"$live_theme/ghostty.conf"
chmod 0444 "$live_theme/ghostty.conf"
if HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" \
    "$ROOT/bin/omarchy-theme-set-glass" 2>"$test_tmp/live-readonly.stderr"; then
  chmod 0644 "$live_theme/ghostty.conf"
  fail "the live Glassy toggle respects a read-only Ghostty config"
fi
chmod 0644 "$live_theme/ghostty.conf"
grep -qF "background = \"#000000\"" "$live_theme/ghostty.conf" || fail "the live toggle keeps the read-only Ghostty config intact"

printf 'background = "#000000"\n' >"$test_tmp/live-ghostty.conf"
rm "$live_theme/ghostty.conf"
ln -s "$test_tmp/live-ghostty.conf" "$live_theme/ghostty.conf"
HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" \
  "$ROOT/bin/omarchy-theme-set-glass" || fail "the live Glassy toggle updates a symlinked Ghostty config"
[[ -L $live_theme/ghostty.conf ]] || fail "the live toggle preserves the Ghostty config symlink"
grep -qF "gtk-custom-css" "$test_tmp/live-ghostty.conf" || fail "the live toggle writes through the Ghostty config symlink"

pass "the live Glassy toggle preserves write and symlink behavior"

# If icon generation fails after drawing to scratch, the published icons and
# revision remain available to readers.
icons="$state/icons"
mkdir -p "$icons" "$home/.config/omarchy/icons/failure"
printf 'previous icon\n' >"$icons/preserved.svg"
printf '100\t200\n' >"$state/icons.revision"
printf 'failure\n' >"$state/icons.name"
write_colors "$state/theme/colors.toml"
{
  printf '<svg fill="{{accent}}">\n'
  head -c 2048 /dev/zero | tr '\0' x
  printf '\n</svg>\n'
} >"$home/.config/omarchy/icons/failure/large.svg.tpl"
icon_bin="$test_tmp/icon-bin"
mkdir -p "$icon_bin"
real_awk=$(command -v awk)
cat >"$icon_bin/awk" <<SH
#!/bin/bash
for arg in "\$@"; do
  if [[ \$arg == */large.svg.tpl ]]; then
    ulimit -f 1
    break
  fi
done
exec "$real_awk" "\$@"
SH
chmod +x "$icon_bin/awk"
if HOME="$home" OMARCHY_PATH="$ROOT" XDG_STATE_HOME="$home/.local/state" \
  PATH="$icon_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-set-icons" >/dev/null 2>"$test_tmp/icon-stderr"; then
  fail "the icon renderer reports a file-size write failure"
fi
[[ $(cat "$icons/preserved.svg") == "previous icon" ]] || fail "a failed icon render preserves the published icon"
[[ $(cat "$state/icons.revision") == $'100\t200' ]] || fail "a failed icon render preserves its revision"

pass "failed icon rendering preserves published icons and revision"
