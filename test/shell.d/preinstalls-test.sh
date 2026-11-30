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

cat >"$mock_bin/omarchy-pkg-add" <<'SH'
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

# A region's starting font is set at an original install, headless, for a user
# without one; at runtime, outside its region or over a picked font, nothing is.
font_bin="$test_tmp/font-bin"
mkdir -p "$font_bin"
printf '#!/bin/bash\necho "headless=${OMARCHY_FONT_HEADLESS:-} args=$# $1" >>"%s"\n%s\n' "$test_tmp/font-set.log" 'exit ${FONT_SET_EXIT:-0}' >"$font_bin/omarchy-font-set"
chmod +x "$font_bin/omarchy-font-set"
region_step() {
  HOME="$test_tmp/font-home" PATH="$font_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_REGION_FILE="${REGION_FILE:-$test_tmp/region}" bash "$ROOT/install/user/region.sh"
}
mkdir -p "$test_tmp/font-home"
: >"$test_tmp/font-set.log"
OMARCHY_SETUP_CONTEXT=runtime region_step
[[ ! -s $test_tmp/font-set.log ]] || fail "a runtime run keeps the font" "$(<"$test_tmp/font-set.log")"
OMARCHY_SETUP_CONTEXT=iso-chroot region_step
[[ $(<"$test_tmp/font-set.log") == "headless=1 args=1 Maple Mono NF CN" ]] ||
  fail "a China install starts on its region's font, set headless" "$(<"$test_tmp/font-set.log")"
: >"$test_tmp/font-set.log"
FONT_SET_EXIT=1 OMARCHY_SETUP_CONTEXT=iso-chroot region_step 2>"$test_tmp/font-error" || fail "a font that cannot be set does not fail the install"
[[ -s $test_tmp/font-set.log && -s $test_tmp/font-error ]] || fail "a font that cannot be set is tried and warned about"
mkdir -p "$test_tmp/font-home/.config/fontconfig"
: >"$test_tmp/font-home/.config/fontconfig/fonts.conf"
: >"$test_tmp/font-set.log"
OMARCHY_SETUP_CONTEXT=iso-chroot region_step
echo global >"$test_tmp/global-region"
rm "$test_tmp/font-home/.config/fontconfig/fonts.conf"
REGION_FILE="$test_tmp/global-region" OMARCHY_SETUP_CONTEXT=iso-chroot region_step
[[ ! -s $test_tmp/font-set.log ]] || fail "a picked font and a region without one keep the default" "$(<"$test_tmp/font-set.log")"
pass "a region's starting font is set at install, headless, only for a user without one"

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
