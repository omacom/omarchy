#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
marker="$test_home/.local/state/omarchy/preinstalls-removed"
mise_config="$test_tmp/etc/mise/config.toml"
pkg_log="$test_tmp/packages"
mkdir -p "$mock_bin" "$test_home/.local/state/omarchy"

for command in omarchy-webapp-remove-all omarchy-tui-remove-all omarchy-refresh-applications hyprctl; do
  printf '#!/bin/bash\nexit 0\n' >"$mock_bin/$command"
done

cat >"$mock_bin/gum" <<'SH'
#!/bin/bash
[[ $1 == confirm ]] && exit "${OMARCHY_TEST_CONFIRM:-0}"
exit 0
SH

cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_PKG_LOG"
exit "${OMARCHY_TEST_PKG_ADD_STATUS:-0}"
SH

cat >"$mock_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_PKG_LOG"
SH

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
[[ $* == 'reshim --system' ]] && exit "${OMARCHY_TEST_RESHIM_STATUS:-0}"
exit 0
SH

cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 1
SH

chmod +x "$mock_bin"/*

# $ROOT/bin after the mocks, so the real helpers answer wherever a mock does not
# shadow them.
export PATH="$mock_bin:$ROOT/bin:$PATH"
export HOME="$test_home"
export OMARCHY_PATH="$ROOT"
export OMARCHY_MISE_CONFIG_PATH="$mise_config"
export OMARCHY_TEST_MISE_LOG="$test_tmp/mise-log"
mkdir -p "$(dirname "$mise_config")"
cp "$ROOT/etc/mise/conf.d/omarchy-tools.toml" "$mise_config"
# The user's own setting must survive the opt-out round trip, and the opt-out
# line must start on a line of its own.
miserc="$test_home/.config/mise/miserc.toml"
ignore_line="ignored_config_paths = [\"$mise_config\"]"
mkdir -p "$(dirname "$miserc")"
printf 'env = ["work"]' >"$miserc"
export OMARCHY_TEST_PKG_LOG="$pkg_log"

# Both scripts restore and remove the same set, and every package in it has to be
# one Omarchy actually ships, or Remove Preinstalls takes out an app the user
# chose from the menu and Install Preinstalls puts back one we retired.
mapfile -t shipped < <(sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$ROOT/install/omarchy-base.packages")

"$ROOT/bin/omarchy-install-preinstalls" >/dev/null
mapfile -t restored <"$pkg_log"
"$ROOT/bin/omarchy-remove-preinstalls" >/dev/null
mapfile -t dropped <"$pkg_log"
[[ $(<"$miserc") == 'env = ["work"]' ]] || fail "Remove Preinstalls leaves the user's mise settings alone" "$(<"$miserc")"
pass "Remove Preinstalls leaves the user's mise settings alone"

rm "$miserc"
"$ROOT/bin/omarchy-mise-default-tools" disable >/dev/null
"$ROOT/bin/omarchy-mise-default-tools" disable >/dev/null
[[ $(<"$miserc") == "$ignore_line" ]] || fail "opting out twice adds the line once" "$(<"$miserc")"
"$ROOT/bin/omarchy-mise-default-tools" enable >/dev/null
[[ ! -e $miserc ]] || fail "opting back in removes a miserc that held only the opt-out"
pass "opting out is idempotent and reversible"

# A list the user wrote is theirs to edit. Once it names the file, both
# directions agree that the user has opted out.
printf 'ignored_config_paths = ["~/old"]\n' >"$miserc"
"$ROOT/bin/omarchy-mise-default-tools" disable >/dev/null 2>&1 && status=0 || status=$?
((status == 1)) || fail "opting out refuses to add a second ignored_config_paths" "exit status was $status"
[[ $(<"$miserc") == 'ignored_config_paths = ["~/old"]' ]] || fail "opting out leaves the user's list alone"
printf 'ignored_config_paths = ["~/old", "%s"]\n' "$mise_config" >"$miserc"
"$ROOT/bin/omarchy-mise-default-tools" disable >/dev/null || fail "opting out accepts the file in the user's own list"
"$ROOT/bin/omarchy-mise-default-tools" enable >/dev/null 2>&1 && status=0 || status=$?
((status == 1)) || fail "opting back in reports a list it cannot edit" "exit status was $status"
rm "$miserc"
pass "an existing ignored_config_paths is left to the user"

printf '# %s\n' "$ignore_line" >"$miserc"
"$ROOT/bin/omarchy-mise-default-tools" disable >/dev/null
grep -qxF "$ignore_line" "$miserc" || fail "opting out is not skipped by a commented-out opt-out"
"$ROOT/bin/omarchy-mise-default-tools" enable >/dev/null || fail "opting back in succeeds past a commented-out opt-out"
rm "$miserc"
pass "a commented-out opt-out does not count"
"$ROOT/bin/omarchy-remove-preinstalls" >/dev/null

[[ ${restored[*]} == "${dropped[*]}" ]] ||
  fail "Install and Remove Preinstalls cover the same packages" \
    "restored: ${restored[*]}
dropped:  ${dropped[*]}"
pass "Install and Remove Preinstalls cover the same packages"

for package in "${restored[@]}"; do
  grep -qxF "$package" <<<"$(printf '%s\n' "${shipped[@]}")" ||
    fail "every preinstall is shipped in omarchy-base.packages" "$package is not shipped"
done
pass "every preinstall is shipped in omarchy-base.packages"

for package in omacut monologue omacalc omawrite hype signed; do
  grep -qxF "$package" <<<"$(printf '%s\n' "${restored[@]}")" ||
    fail "preinstalls cover the Omacom apps" "$package is missing"
done
pass "preinstalls cover the Omacom apps"

# The bindings key off the marker, so clearing it before the packages land would
# point them at apps that never came back.
touch "$marker"
OMARCHY_TEST_PKG_ADD_STATUS=1 "$ROOT/bin/omarchy-install-preinstalls" >/dev/null && status=0 || status=$?
(( status == 1 )) || fail "restore reports a failed package transaction" "exit status was $status"
[[ -f $marker ]] || fail "restore keeps the opt-out marker when packages fail to install"
pass "restore keeps the opt-out marker when packages fail to install"

"$ROOT/bin/omarchy-install-preinstalls" >/dev/null
[[ ! -e $marker ]] || fail "restore clears the opt-out marker once the packages are back"
pass "restore clears the opt-out marker once the packages are back"

rm -f "$marker"
OMARCHY_TEST_CONFIRM=1 "$ROOT/bin/omarchy-remove-preinstalls" >/dev/null
[[ ! -e $marker ]] || fail "declining Remove Preinstalls changes nothing"
pass "declining Remove Preinstalls changes nothing"

"$ROOT/bin/omarchy-remove-preinstalls" >/dev/null
[[ -f $marker ]] || fail "Remove Preinstalls records the opt-out"
pass "Remove Preinstalls records the opt-out"

# The real launcher refresh, with only the desktop database stubbed.
refresh_bin="$test_tmp/refresh-bin"
mkdir -p "$refresh_bin"
printf '#!/bin/bash\nexit 0\n' >"$refresh_bin/update-desktop-database"
printf '#!/bin/bash\nexit 1\n' >"$refresh_bin/omarchy-cmd-present"
chmod +x "$refresh_bin"/*
echo cn >"$test_tmp/region"
region_home="$test_tmp/region-home"
launchers="$region_home/.local/share/applications"
mkdir -p "$launchers"
cp "$ROOT/applications/YouTube.desktop" "$launchers/" # as /etc/skel seeds it
refresh_region() {
  HOME="$region_home" PATH="$refresh_bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_REGION_FILE="$test_tmp/region" "$ROOT/bin/omarchy-refresh-applications" "$@"
}
refresh_region
[[ -f "$launchers/Bilibili.desktop" && -f "$launchers/Zoom.desktop" ]] || fail "a region installs the launchers on its list"
for missing in X "Google Maps" Spotify HEY; do
  [[ ! -e "$launchers/$missing.desktop" ]] || fail "a region installs no launcher its list leaves off" "$missing"
done
[[ -f "$launchers/YouTube.desktop" ]] || fail "a region refresh keeps launchers an existing home already has"
pass "a region installs exactly the launchers on its list"

# Every shipped launcher is on some region's list, and every list names only
# shipped launchers, so a new launcher can't silently never install.
shipped=$(cd "$ROOT/applications" && ls -- *.desktop | sed 's/\.desktop$//' | sort)
listed() { sed -e 's/[[:space:]]*#.*//' -e '/^[[:space:]]*$/d' "$1" | sort; }
[[ $(cat "$ROOT"/default/regions/*/applications | listed /dev/stdin | uniq) == "$shipped" ]] || fail "every shipped launcher is on some region's list"
for list in "$ROOT"/default/regions/*/applications; do
  unknown=$(comm -13 <(echo "$shipped") <(listed "$list"))
  [[ -z $unknown ]] || fail "a regional launcher list names only shipped launchers" "$list: $unknown"
done
pass "launcher lists match the shipped launchers"

# GTK MIME handlers launched via xdg-open from Java AWT inherit GDK_BACKEND=x11.
# Refreshing applications must pin installed GTK handlers to Wayland while
# preserving translations, respecting user-authored overrides, and cleaning up
# generated overrides once the system desktop entry is gone.
wayland_home="$test_tmp/wayland-home"
wayland_apps="$wayland_home/.local/share/applications"
wayland_config="$wayland_home/.config"
system_apps="$test_tmp/system-share/applications"
fake_apps="$test_tmp/fake-apps"
open_log="$test_tmp/xdg-open.log"
target_dir="$test_tmp/sample-dir"
target_pdf="$test_tmp/sample.pdf"
mkdir -p "$wayland_apps" "$wayland_config" "$system_apps" "$fake_apps" "$target_dir"
printf '%%PDF-1.4\n' >"$target_pdf"

cat >"$system_apps/org.gnome.Nautilus.desktop" <<'EOF'
[Desktop Entry]
Name=Files
Name[fr]=Fichiers
Exec=nautilus --new-window %U
Type=Application
MimeType=inode/directory;
Actions=new-window;

[Desktop Action new-window]
Name=New Window
Exec=nautilus --new-window
EOF

cat >"$system_apps/org.gnome.Papers.desktop" <<'EOF'
[Desktop Entry]
Name=Document Viewer
Exec=papers %U
Type=Application
MimeType=application/pdf;
Actions=new-window;

[Desktop Action new-window]
Name=New Window
Exec=papers
EOF

for app in nautilus papers; do
  cat >"$fake_apps/$app" <<SH
#!/bin/bash
printf '%s GDK_BACKEND=%s args=%s\n' "$app" "\${GDK_BACKEND:-}" "\$*" >>"$open_log"
SH
  chmod +x "$fake_apps/$app"
done

cat >"$wayland_config/mimeapps.list" <<'EOF'
[Default Applications]
inode/directory=org.gnome.Nautilus.desktop
application/pdf=org.gnome.Papers.desktop
EOF

refresh_wayland() {
  HOME="$wayland_home" \
    XDG_DATA_HOME="$wayland_home/.local/share" \
    XDG_DATA_DIRS="$test_tmp/system-share" \
    PATH="$refresh_bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_REGION_FILE="$test_tmp/region" \
    "$ROOT/bin/omarchy-refresh-applications" "$@"
}

refresh_wayland --wayland-overrides
[[ ! -e "$wayland_apps/Bilibili.desktop" ]] ||
  fail "--wayland-overrides refreshes GTK overrides without re-copying regional launchers"

: >"$open_log"
env \
  HOME="$wayland_home" \
  XDG_CONFIG_HOME="$wayland_config" \
  XDG_DATA_HOME="$wayland_home/.local/share" \
  XDG_DATA_DIRS="$test_tmp/system-share" \
  XDG_CURRENT_DESKTOP="Hyprland" \
  WAYLAND_DISPLAY="wayland-1" \
  DISPLAY=":0" \
  GDK_BACKEND="x11" \
  PATH="$fake_apps:/usr/bin:/bin" \
  xdg-open "$target_dir"

env \
  HOME="$wayland_home" \
  XDG_CONFIG_HOME="$wayland_config" \
  XDG_DATA_HOME="$wayland_home/.local/share" \
  XDG_DATA_DIRS="$test_tmp/system-share" \
  XDG_CURRENT_DESKTOP="Hyprland" \
  WAYLAND_DISPLAY="wayland-1" \
  DISPLAY=":0" \
  GDK_BACKEND="x11" \
  PATH="$fake_apps:/usr/bin:/bin" \
  xdg-open "$target_pdf"

grep -qxF "nautilus GDK_BACKEND=wayland args=--new-window $target_dir" "$open_log" ||
  fail "xdg-open launches Nautilus with GDK_BACKEND=wayland even when caller leaks x11" "$(<"$open_log")"
grep -qxF "papers GDK_BACKEND=wayland args=$target_pdf" "$open_log" ||
  fail "xdg-open launches Papers with GDK_BACKEND=wayland even when caller leaks x11" "$(<"$open_log")"
grep -qxF "Name[fr]=Fichiers" "$wayland_apps/org.gnome.Nautilus.desktop" ||
  fail "Wayland desktop override preserves upstream translations"
grep -qxF "Exec=env GDK_BACKEND=wayland nautilus --new-window" "$wayland_apps/org.gnome.Nautilus.desktop" ||
  fail "Wayland desktop override also pins desktop action Exec lines"
pass "GTK MIME handlers launch on Wayland even when caller leaks GDK_BACKEND=x11"

# Removing the system package cleans up Omarchy's generated override, while a
# user-authored override or dangling symlink is never overwritten or deleted.
rm -f "$system_apps/org.gnome.Nautilus.desktop"
printf '[Desktop Entry]\nName=Custom Papers\nExec=papers %%U\n' >"$wayland_apps/org.gnome.Papers.desktop"
refresh_wayland --wayland-overrides
[[ ! -e "$wayland_apps/org.gnome.Nautilus.desktop" ]] ||
  fail "refresh removes generated Wayland override when system desktop file disappears"
grep -qxF "Name=Custom Papers" "$wayland_apps/org.gnome.Papers.desktop" ||
  fail "refresh leaves user-authored desktop overrides untouched"
rm -f "$system_apps/org.gnome.Papers.desktop"
refresh_wayland --wayland-overrides
[[ -f "$wayland_apps/org.gnome.Papers.desktop" ]] ||
  fail "refresh does not delete a user-authored override when system desktop file disappears"
cat >"$system_apps/org.gnome.Nautilus.desktop" <<'EOF'
[Desktop Entry]
Name=Files
Exec=nautilus --new-window %U
Type=Application
EOF
ln -s "$test_tmp/missing-dotfiles-target.desktop" "$wayland_apps/org.gnome.Nautilus.desktop"
refresh_wayland --wayland-overrides
[[ -L "$wayland_apps/org.gnome.Nautilus.desktop" && $(readlink "$wayland_apps/org.gnome.Nautilus.desktop") == "$test_tmp/missing-dotfiles-target.desktop" ]] ||
  fail "refresh leaves a dangling user symlink untouched"
pass "generated Wayland overrides clean up on removal without touching user overrides or symlinks"

cat >"$system_apps/org.gnome.Papers.desktop" <<'EOF'
[Desktop Entry]
Name=Document Viewer
Exec=papers %U
Type=Application
EOF
custom_home="$test_tmp/custom-xdg-home"
custom_data_home="$test_tmp/custom-xdg-data"
mkdir -p "$custom_home"
env \
  HOME="$custom_home" \
  XDG_CONFIG_HOME="$custom_home/.config" \
  XDG_DATA_HOME="$custom_data_home" \
  XDG_DATA_DIRS="$test_tmp/system-share" \
  OMARCHY_PATH="$ROOT" \
  PATH="$refresh_bin:$ROOT/bin:/usr/bin:/bin" \
  "$ROOT/bin/omarchy-refresh-applications" --wayland-overrides >/dev/null
[[ -f "$custom_data_home/applications/org.gnome.Nautilus.desktop" && -f "$custom_data_home/applications/org.gnome.Papers.desktop" ]] ||
  fail "refresh writes GTK Wayland overrides into custom XDG_DATA_HOME"
[[ ! -e "$custom_home/.local/share/applications" ]] ||
  fail "refresh with --wayland-overrides and custom XDG_DATA_HOME does not create ~/.local/share/applications"

rm -f "$system_apps/org.gnome.Papers.desktop"
env \
  HOME="$custom_home" \
  XDG_CONFIG_HOME="$custom_home/.config" \
  XDG_DATA_HOME="$custom_data_home" \
  XDG_DATA_DIRS="$custom_data_home:$test_tmp/system-share" \
  OMARCHY_PATH="$ROOT" \
  PATH="$refresh_bin:$ROOT/bin:/usr/bin:/bin" \
  "$ROOT/bin/omarchy-refresh-applications" --wayland-overrides >/dev/null
[[ -f "$custom_data_home/applications/org.gnome.Nautilus.desktop" && ! -e "$custom_data_home/applications/org.gnome.Papers.desktop" ]] ||
  fail "refresh ignores custom XDG_DATA_HOME when searching XDG_DATA_DIRS"
pass "refresh respects custom XDG_DATA_HOME for Wayland overrides"
