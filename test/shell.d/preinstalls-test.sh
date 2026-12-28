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
# A system applications directory of the packaged launchers, so the refresh
# can shadow LocalSend's without touching the machine running the test.
system_apps="$test_tmp/system-apps/applications"
mkdir -p "$system_apps"
cat >"$system_apps/localsend.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=LocalSend
Exec=localsend
Icon=localsend
Terminal=false
Categories=Utility;Network;
DESKTOP
refresh_region() {
  HOME="$region_home" XDG_DATA_DIRS="$test_tmp/system-apps" PATH="$refresh_bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_REGION_FILE="$test_tmp/region" "$ROOT/bin/omarchy-refresh-applications" "$@"
}
refresh_region
[[ -f "$launchers/Bilibili.desktop" && -f "$launchers/Zoom.desktop" ]] || fail "a region installs the launchers on its list"
for missing in X "Google Maps" Spotify HEY; do
  [[ ! -e "$launchers/$missing.desktop" ]] || fail "a region installs no launcher its list leaves off" "$missing"
done
[[ -f "$launchers/YouTube.desktop" ]] || fail "a region refresh keeps launchers an existing home already has"
pass "a region installs exactly the launchers on its list"

# The packaged LocalSend launcher ships no StartupWMClass, so every setup
# shadows it with a managed user copy the dock can match and Uninstall can
# still remove the package behind.
localsend_shadow="$launchers/localsend.desktop"
[[ -f $localsend_shadow ]] || fail "the refresh shadows the packaged LocalSend launcher"
grep -q '^StartupWMClass=org.localsend.localsend_app$' "$localsend_shadow" ||
  fail "the LocalSend shadow carries the window class" "$(<"$localsend_shadow")"
grep -q '^X-Omarchy-Managed=true$' "$localsend_shadow" ||
  fail "the LocalSend shadow is marked managed" "$(<"$localsend_shadow")"
diff <(grep -v -e '^StartupWMClass=' -e '^X-Omarchy-Managed=' "$system_apps/localsend.desktop") \
  <(grep -v -e '^StartupWMClass=' -e '^X-Omarchy-Managed=' "$localsend_shadow") >/dev/null ||
  fail "the LocalSend shadow keeps the packaged launcher's contents"
pass "the refresh shadows the packaged LocalSend launcher"

# Package updates flow through the shadow: a changed packaged launcher
# replaces a managed copy, but never a launcher the user wrote themselves.
printf 'Comment=New upstream comment\n' >>"$system_apps/localsend.desktop"
refresh_region
grep -q '^Comment=New upstream comment$' "$localsend_shadow" ||
  fail "the LocalSend shadow follows package updates" "$(<"$localsend_shadow")"
rm -f "$localsend_shadow"
cat >"$localsend_shadow" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=My LocalSend
Exec=localsend
DESKTOP
refresh_region
grep -q '^Name=My LocalSend$' "$localsend_shadow" || fail "the refresh keeps a user-written LocalSend launcher"
grep -q '^StartupWMClass=org.localsend.localsend_app$' "$localsend_shadow" ||
  fail "the refresh adds the window class to a user-written LocalSend launcher"
pass "the refresh follows package updates but keeps a user-written launcher"

# A managed shadow leaves again once the package ships the class itself, and
# nothing is seeded where the package is not installed.
printf 'StartupWMClass=org.localsend.localsend_app\n' >>"$system_apps/localsend.desktop"
rm -f "$localsend_shadow"
cat >"$localsend_shadow" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=LocalSend
Exec=localsend
X-Omarchy-Managed=true
DESKTOP
refresh_region
[[ ! -e $localsend_shadow ]] || fail "a managed shadow leaves when the package ships the class"
rm -f "$system_apps/localsend.desktop"
cat >"$localsend_shadow" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=LocalSend
Exec=localsend
X-Omarchy-Managed=true
DESKTOP
refresh_region
[[ ! -e $localsend_shadow ]] || fail "a managed shadow leaves with the package"
pass "a managed shadow leaves with the package or its own fix"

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
