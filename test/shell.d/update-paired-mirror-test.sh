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

  printf '[omarchy]\nServer = %s\n\n[core]\nInclude = %s\n' "$server" "$target_etc/pacman.d/mirrorlist" >"$target_etc/pacman.conf"
}

write_mirrorlist() {
  local server
  : >"$target_etc/pacman.d/mirrorlist"
  for server in "$@"; do
    printf 'Server = %s\n' "$server" >>"$target_etc/pacman.d/mirrorlist"
  done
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

set +e
output=$(write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch' 'https://stable-mirror.omarchy.org/$repo/os/$arch'
write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
run_helper 2>&1)
status=$?
set -e
(( status == 1 )) || fail "rolling mirror ahead of the paired mirror must fail"
pass "pacman tries servers in order: rolling mirror listed first fails"

set +e
output=$(write_mirrorlist 'https://geo.mirror.pkgbuild.com/$repo/os/$arch'
write_pacman_conf 'https://pkgs.omarchy.org/rc/$arch'
run_helper 2>&1)
status=$?
set -e
[[ $output == *"sudo omarchy refresh pacman rc"* ]] || fail "repair names the machine's own channel"
pass "repair names the rc channel, not the platform default"

# balousen's report (#22898 review): a mirrorlist that delegates its servers
# through Include= resolves to the paired mirror under pacman, so stable and rc
# machines must not be refused for it. Needs pacman-conf, the resolver; the
# skip is stated, never silent.
if command -v pacman-conf >/dev/null; then
  write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
  printf 'Include = %s\n' "$target_etc/pacman.d/mirrors.list" >"$target_etc/pacman.d/mirrorlist"
  printf 'Server = https://stable-mirror.omarchy.org/$repo/os/$arch\n' >"$target_etc/pacman.d/mirrors.list"
  printf '[options]\nArchitecture = auto\n\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch\n\n[core]\nInclude = %s\n' \
    "$target_etc/pacman.d/mirrorlist" >"$target_etc/pacman.conf"
  set +e
  output=$(run_helper 2>&1)
  status=$?
  set -e
  (( status == 0 )) || fail "an Include-delegated mirrorlist resolving to the paired mirror must pass"
  pass "Include-delegated mirrorlist resolves like pacman and passes"
  write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
else
  skip "pacman-conf missing; skipping the Include-resolver regression"
fi
write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'

# balousen's follow-up: a server on this machine or the private networks fronts
# a local package cache. It serves whatever it is pointed at and cannot drift,
# so it passes untouched -- refusing it would suggest a repair that replaces
# the cache with the direct mirror.
write_mirrorlist 'http://localhost:9129/$repo/os/$arch'
set +e
output=$(run_helper 2>&1)
status=$?
set -e
(( status == 0 )) || fail "a localhost package cache passes untouched"
[[ $output != *"refresh pacman"* ]] || fail "no repair is suggested for a local cache"
pass "localhost package cache passes untouched"

write_mirrorlist 'http://192.168.1.10/$repo/os/$arch'
set +e
output=$(run_helper 2>&1)
status=$?
set -e
(( status == 0 )) || fail "a private-network package cache passes untouched"
pass "private-network package cache passes untouched"

write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'

# The pacman-conf authority path, in the layout the shipped
# add-custom-repo.sample produces: the foreign repository's whole section lives
# in an included file, so a raw text scan of pacman.conf sees [omarchy] first
# and stays silent. Only pacman-conf resolves the include and spots it.
write_mirrorlist 'https://stable-mirror.omarchy.org/$repo/os/$arch'
printf '[cachyos-extra-znver4]\nServer = https://example.com/$repo/os/$arch\n' >"$target_etc/pacman.d/custom-repos.conf"
printf '[options]\nArchitecture = auto\n\nInclude = %s\n\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch\n\n[core]\nInclude = %s\n' \
  "$target_etc/pacman.d/custom-repos.conf" "$target_etc/pacman.d/mirrorlist" >"$target_etc/pacman.conf"
set +e
output=$(run_helper 2>&1)
status=$?
set -e
(( status == 0 )) || fail "a foreign repository ahead of [omarchy] warns instead of failing"
[[ $output == *"[cachyos-extra-znver4]"* ]] || fail "warning names the foreign repository (pacman-conf path)"
pass "foreign repository ahead of [omarchy] warns but passes"

# Same warning through the awk fallback: an include pacman-conf cannot resolve
# makes it fail, and the text scan must still name the repository.
printf '[cachyos-extra-znver4]\nInclude = /etc/pacman.d/cachyos-mirrorlist\n\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch\n\n[core]\nInclude = /etc/pacman.d/mirrorlist\n' >"$target_etc/pacman.conf"
set +e
output=$(run_helper 2>&1)
status=$?
set -e
(( status == 0 )) || fail "the awk fallback still passes the pairing check"
[[ $output == *"[cachyos-extra-znver4]"* ]] || fail "warning names the foreign repository (awk fallback)"
pass "unresolvable config falls back to the text scan and still warns"
write_pacman_conf 'https://pkgs.omarchy.org/stable/$arch'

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
