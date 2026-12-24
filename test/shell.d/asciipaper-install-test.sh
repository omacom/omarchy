#!/bin/bash

set -euo pipefail

# omarchy-install-wallpaper-asciipaper builds the engine from git and writes a
# systemd user unit. git, make, the package helper and systemctl are stubbed
# here so the unit the installer writes can be read back, including on a rerun
# after the user picked another preset.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
home="$test_tmp/home"
mkdir -p "$mock_bin" "$home"

cat >"$mock_bin/git" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/make" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
exit 0
SH

# systemctl is stateful enough to tell whether a changed preset reaches a
# service that was already running: enable --now starts an active unit only
# once, restart always reapplies ExecStart.
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_SYSTEMCTL_CALLS"
unit="$HOME/.config/systemd/user/asciipaper.service"
preset() { sed -n 's|^ExecStart=.*asciipaper-engine ||p' "$unit" | head -n 1; }
case "$*" in
  *"restart asciipaper.service"*)
    preset >"$OMARCHY_TEST_RUNNING" ;;
  *"enable --now asciipaper.service"*|*"start asciipaper.service"*)
    [[ -s $OMARCHY_TEST_RUNNING ]] || preset >"$OMARCHY_TEST_RUNNING" ;;
  *"stop asciipaper.service"*)
    rm -f "$OMARCHY_TEST_RUNNING" ;;
esac
exit 0
SH

chmod +x "$mock_bin"/*

# The installer refuses to run as root, and the suite may run as root, so the
# copy under test has that one guard lifted. Which files it writes is what this
# test reads back.
installer="$test_tmp/omarchy-install-wallpaper-asciipaper"
sed 's/^if (( EUID == 0 )); then$/if (( 0 )); then/' \
  "$ROOT/bin/omarchy-install-wallpaper-asciipaper" >"$installer"
grep -Fxq 'if (( 0 )); then' "$installer" || fail "the installer copy lifts the root guard"
chmod +x "$installer"

# A checkout that already exists, so the installer takes its pull path and
# never reaches the network. The engine binary is the file it installs.
source_dir="$home/.local/share/asciipaper"
mkdir -p "$source_dir/.git" "$source_dir/native"
printf '#!/bin/bash\n' >"$source_dir/native/asciipaper-engine"
chmod +x "$source_dir/native/asciipaper-engine"

calls="$test_tmp/systemctl-calls"
running="$test_tmp/running-preset"
unit="$home/.config/systemd/user/asciipaper.service"

install_wallpaper() {
  rm -f "$calls"

  HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_SYSTEMCTL_CALLS="$calls" \
    OMARCHY_TEST_RUNNING="$running" \
    bash "$installer" "$@" >"$test_tmp/out" 2>&1 || {
      cat "$test_tmp/out" >&2
      return 1
    }
}

preset_in_unit() {
  sed -n 's|^ExecStart=.*asciipaper-engine ||p' "$unit"
}

install_wallpaper || fail "the installer runs on a fresh home"
[[ $(preset_in_unit) == fluid ]] || fail "a fresh install starts on the fluid preset" "$(cat "$unit")"
[[ $(cat "$running") == fluid ]] || fail "a fresh install runs the fluid preset"
pass "a fresh install writes the unit on the fluid preset"

sed -i 's|asciipaper-engine fluid|asciipaper-engine matrix|' "$unit"
install_wallpaper || fail "the installer reruns over its own unit"
[[ $(preset_in_unit) == matrix ]] || fail "a rerun keeps the preset from the existing unit" "$(cat "$unit")"
[[ $(cat "$running") == matrix ]] || fail "a rerun moves the running service to the unit preset" "running $(cat "$running")"
pass "rerunning the installer keeps the preset the unit already had"

install_wallpaper flow || fail "the installer accepts a preset argument"
[[ $(preset_in_unit) == flow ]] || fail "the preset argument reaches the unit" "$(cat "$unit")"
[[ $(cat "$running") == flow ]] || fail "the preset argument reaches the running service" "running $(cat "$running")"
pass "the installer takes a preset argument"

grep -q 'enable asciipaper.service' "$calls" || fail "the installer enables the service"
grep -q 'restart asciipaper.service' "$calls" || fail "the installer restarts the service"
pass "the installer enables and restarts the service"
