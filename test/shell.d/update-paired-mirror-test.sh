#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

unset GUM_STATUS
unset OMARCHY_UPDATE_FORCE

source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
test_tmp="$boundary_tmp"
stub_bin="$SUDO_TEST_ROOT/bin"
test_home="$SUDO_TEST_HOME"
target_etc="$SUDO_TEST_TARGET/etc"
runtime_dir="$test_tmp/runtime"
snapshot_marker="$test_tmp/snapshot"
gum_marker="$test_tmp/gum"
mkdir -p "$runtime_dir" "$target_etc/pacman.d"
for command in omarchy-update omarchy-update-confirm; do
  rm -f "$stub_bin/$command"
  copy_boundary_file "bin/$command"
done

run_update() {
  SUDO_TEST_HOME="$test_home" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_ALL=C \
  OMARCHY_UPDATE_LOGGED=1 \
  SNAPSHOT_MARKER="$snapshot_marker" \
  GUM_MARKER="$gum_marker" \
  GUM_STATUS=${GUM_STATUS:-1} \
    "$stub_bin/omarchy-update" "$@"
}

run_helper() {
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_ALL=C \
    "$stub_bin/omarchy-update-requires-paired-mirror"
}

write_stub() {
  local name="$1"
  local body="$2"

  rm -f "$stub_bin/$name"
  cat >"$stub_bin/$name" <<SH
#!/bin/bash
$body
SH
  chmod +x "$stub_bin/$name"
}

# The pairing check itself stays real; only the other update steps are stubs.
write_stub df '
printf "Avail\n%s\n" "$((20 * 1024 * 1024 * 1024))"'

write_stub gum '
printf "%s\n" "$*" >>"$GUM_MARKER"
if [[ ${1:-} == "confirm" ]]; then
  exit "$GUM_STATUS"
fi
exit 0'

write_stub omarchy-snapshot '
touch "$SNAPSHOT_MARKER"
exit 0'

for command in \
  omarchy-update-lock \
  omarchy-update-stay-awake \
  omarchy-cmd-present \
  omarchy-toggle-idle \
  pkexec \
  systemd-inhibit \
  omarchy-update-requires-free-space \
  omarchy-update-dev \
  omarchy-update-pkg-prune \
  omarchy-update-legacy-mac-check \
  omarchy-update-keyring \
  omarchy-update-system-pkgs \
  omarchy-update-apple-graphics \
  omarchy-migrate \
  omarchy-update-aur-pkgs \
  omarchy-restart-browser \
  omarchy-update-mise \
  omarchy-update-orphan-pkgs \
  omarchy-update-boot \
  omarchy-hook \
  omarchy-update-analyze-logs \
  omarchy-restart-shell \
  omarchy-shell \
  omarchy-update-restart; do
  write_stub "$command" 'exit 0'
done
write_stub omarchy-update-available 'exit 1'
write_stub omarchy-done 'exit 0'
write_stub pkexec 'exec "$@"'

write_pacman_conf() {
  local server=$1

  printf '[omarchy]\nServer = %s\n\n[core]\nInclude = /etc/pacman.d/mirrorlist\n' "$server" >"$target_etc/pacman.conf"
}

write_mirrorlist() {
  printf 'Server = %s\n' "$1" >"$target_etc/pacman.d/mirrorlist"
}

unset_pacman_config() {
  rm -f "$target_etc/pacman.conf" "$target_etc/pacman.d/mirrorlist"
}

# --- The helper on its own ---

unset_pacman_config
run_helper >/dev/null
pass "helper passes when no pacman configuration can be read"

write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
run_helper >/dev/null
pass "stable repository paired with the stable mirror passes"

write_mirrorlist 'https://arm-stable-mirror.omarchy.org/$repo/os/$arch'
run_helper >/dev/null
pass "ARM stable mirror template passes"

write_pacman_conf 'https://pkgs.omarchy.cn/stable/$arch'
write_mirrorlist 'https://stable-mirror.omarchy.cn/$repo/os/$arch'
run_helper >/dev/null
pass "regional Chinese repository and mirror pass"

write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
write_pacman_conf 'https://pkgs.omarchy.org/rc/$arch'
write_mirrorlist 'https://rc-mirror.omarchy.org/$repo/os/$arch'
run_helper >/dev/null
pass "rc repository paired with the rc mirror passes"

set +e
output=$(write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
write_pacman_conf 'https://pkgs.omarchy.org/rc/$arch'
run_helper 2>&1)
status=$?
set -e
(( status == 1 )) || fail "rc repository against the stable mirror must fail"
[[ $output == *"points at other Arch mirrors"* ]] || fail "mismatch names the mirror pairing"
pass "rc repository against the stable mirror fails"

set +e
output=$(write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch'
run_helper 2>&1)
status=$?
set -e
(( status == 1 )) || fail "rolling Arch mirror against the stable repository must fail"
[[ $output == *"unresolvable dependencies"* ]] || fail "mismatch explains the breakage"
[[ $output == *"sudo omarchy refresh pacman"* ]] || fail "mismatch names the repair command"
pass "rolling Arch mirror against the stable repository fails with the repair"

OMARCHY_UPDATE_FORCE=1 run_helper >/dev/null
pass "OMARCHY_UPDATE_FORCE=1 skips the pairing requirement"

write_pacman_conf 'https://pkgs.omarchy.org/edge/$arch'
write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch'
run_helper >/dev/null
pass "edge repository tolerates rolling Arch mirrors"

write_mirrorlist 'https://mirror.omarchy.org/$repo/os/$arch'
run_helper >/dev/null
pass "edge repository paired with the edge mirror passes"

set +e
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
run_helper >/dev/null
status=$?
set -e
(( status == 1 )) || fail "edge repository against the stable mirror must fail"
pass "edge repository against a snapshot mirror fails"

rm -f "$target_etc/pacman.d/mirrorlist"
write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
set +e
run_helper >/dev/null
status=$?
set -e
(( status == 1 )) || fail "stable repository without any mirrorlist must fail"
pass "stable repository without a mirrorlist fails"

write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
rm -f "$target_etc/pacman.conf"
run_helper >/dev/null
pass "mirrorlist without a readable pacman.conf passes"

# --- Through the update itself ---

write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch'

rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(SNAPSHOT_MARKER="$snapshot_marker" GUM_MARKER="$gum_marker" run_update -y 2>&1)
status=$?
set -e
(( status == 1 )) || fail "update with a drifted mirror exits non-zero"
[[ $output == *"sudo omarchy refresh pacman"* ]] || fail "drifted mirror update names the repair"
[[ ! -f $gum_marker ]] || fail "drifted mirror update does not prompt"
[[ ! -f $snapshot_marker ]] || fail "drifted mirror update stops before snapshotting"
pass "update stops before snapshotting when the mirror is not paired"

rm -f "$snapshot_marker" "$gum_marker"
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
run_update -y >/dev/null
[[ -f $snapshot_marker ]] || fail "paired mirror update proceeds to the snapshot"
pass "update proceeds when the mirror is paired"

rm -f "$snapshot_marker"
write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch'
OMARCHY_UPDATE_FORCE=1 SNAPSHOT_MARKER="$snapshot_marker" GUM_MARKER="$gum_marker" run_update -y >/dev/null
[[ -f $snapshot_marker ]] || fail "forced update skips the mirror pairing"
pass "forced update skips the mirror pairing"
