#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

write_acpi_devices() {
  rm -rf "$tmp_dir/sys"
  mkdir -p "$tmp_dir/sys/bus/acpi/devices"

  local spec name hid status
  for spec in "$@"; do
    IFS=: read -r name hid status <<<"$spec"
    mkdir -p "$tmp_dir/sys/bus/acpi/devices/$name"
    printf '%s\n' "$hid" >"$tmp_dir/sys/bus/acpi/devices/$name/hid"
    if [[ $status != "missing" ]]; then
      printf '%s\n' "$status" >"$tmp_dir/sys/bus/acpi/devices/$name/status"
    fi
  done
}

run_ipu7_install() (
  export OMARCHY_SYS_ROOT="$tmp_dir/sys"
  export OMARCHY_PKG_QUEUE_FILE="$tmp_dir/queue"
  export OMARCHY_INSTALL_USER="testuser"
  : >"$OMARCHY_PKG_QUEUE_FILE"

  omarchy-hw-x86() { return 0; }
  omarchy-pkg-present() {
    [[ ${1:-} == "linux-omarchy" ]]
  }
  omarchy-pkg-add() {
    [[ ${OMARCHY_PKG_DEFER:-} == "1" ]] || return 1
    printf '%s\n' "$@" >>"$OMARCHY_PKG_QUEUE_FILE"
  }

  PATH="$ROOT/bin:$PATH" source "$ROOT/install/hardware/intel/ipu7-camera.sh"
)

run_install_camera() (
  export OMARCHY_SYS_ROOT="$tmp_dir/sys"
  local fake_bin="$tmp_dir/fake-bin"
  rm -rf "$fake_bin"
  mkdir -p "$fake_bin"
  : >"$tmp_dir/chromium-features"

  cat >"$fake_bin/omarchy-hw-aarch64-qualcomm" <<'EOF'
#!/bin/bash
exit 1
EOF
  cat >"$fake_bin/omarchy-chromium-add-feature" <<EOF
#!/bin/bash
printf '%s\n' "\$@" >>"$tmp_dir/chromium-features"
EOF
  chmod +x "$fake_bin/omarchy-hw-aarch64-qualcomm" "$fake_bin/omarchy-chromium-add-feature"

  PATH="$fake_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-install-camera"
)

run_cleanup_migration() (
  export OMARCHY_SYS_ROOT="$tmp_dir/sys"
  export OMARCHY_MIGRATION_MARKER="$tmp_dir/migration-done"
  export OMARCHY_SLEEP_HOOK="$tmp_dir/camera-sleep-hook"
  local fake_bin="$tmp_dir/mig-bin"
  rm -rf "$fake_bin" "$tmp_dir/mig-log" "$OMARCHY_MIGRATION_MARKER"
  mkdir -p "$fake_bin"
  : >"$tmp_dir/mig-log"
  printf '#!/bin/bash\n' >"$OMARCHY_SLEEP_HOOK"

  cat >"$fake_bin/omarchy-pkg-present" <<EOF
#!/bin/bash
[[ \${1:-} == "intel-ipu7-camera" && ${MIG_PKG_PRESENT:-1} -eq 1 ]]
EOF
  cat >"$fake_bin/omarchy-pkg-drop" <<EOF
#!/bin/bash
printf 'drop:%s\n' "\$*" >>"$tmp_dir/mig-log"
EOF
  cat >"$fake_bin/omarchy-install-camera" <<EOF
#!/bin/bash
printf 'install-camera\n' >>"$tmp_dir/mig-log"
EOF
  cat >"$fake_bin/pacman" <<EOF
#!/bin/bash
case "\${1:-}" in
-Qi)
  printf 'Required By     : %s\n' "${MIG_REQUIRED_BY:-None}"
  ;;
-Qo)
  exit ${MIG_HOOK_OWNED_RC:-1}
  ;;
esac
EOF
  cat >"$fake_bin/sudo" <<EOF
#!/bin/bash
case "\${1:-}" in
systemctl)
  printf 'systemctl:%s\n' "\$*" >>"$tmp_dir/mig-log"
  ;;
rm)
  printf 'rm:%s\n' "\$*" >>"$tmp_dir/mig-log"
  shift
  rm "\$@"
  ;;
install)
  shift
  install "\$@"
  ;;
esac
EOF
  chmod +x "$fake_bin"/*

  PATH="$fake_bin:$ROOT/bin:$PATH" bash "$ROOT/migrations/1798642648.sh" >/dev/null
)

# 1. omarchy-hw-acpi-present checks ACPI _STA present + enabled bits.
write_acpi_devices \
  "SSLC2000-00:SSLC2000:15" \
  "OVTI08F4-00:OVTI08F4:0" \
  "OVTI08F4-01:OVTI08F4:0" \
  "OVTI08F4-02:OVTI08F4:0" \
  "OVTI08F4-03:OVTI08F4:0" \
  "OVTI08F4-04:OVTI08F4:0"

OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" SSLC2000 ||
  fail "SSLC2000 with status=15 should be detected as present"
! OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" OVTI08F4 ||
  fail "OVTI08F4 placeholders with status=0 must not be detected as present"
pass "omarchy-hw-acpi-present distinguishes enabled SSLC2000 from disabled OVTI08F4 placeholders"

# Missing status file defaults to present+enabled per ACPI 6.3.7.
write_acpi_devices "OVTI08F4-00:OVTI08F4:missing"
OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" OVTI08F4 ||
  fail "ACPI device without status file should default to present"
pass "omarchy-hw-acpi-present treats missing status file as present"

# 2. Galaxy Book6 Pro (SSLC2000 enabled, OVTI08F4 disabled): skip intel-ipu7-camera,
#    still enable Chromium WebRtcPipeWireCamera, and clean up existing installs.
write_acpi_devices \
  "SSLC2000-00:SSLC2000:15" \
  "OVTI08F4-00:OVTI08F4:0" \
  "OVTI08F4-01:OVTI08F4:0" \
  "OVTI08F4-02:OVTI08F4:0" \
  "OVTI08F4-03:OVTI08F4:0" \
  "OVTI08F4-04:OVTI08F4:0"

run_ipu7_install
[[ -z $(<"$tmp_dir/queue") ]] ||
  fail "Galaxy Book6 Pro must not queue intel-ipu7-camera" "$(cat "$tmp_dir/queue")"
pass "Galaxy Book6 Pro skips intel-ipu7-camera installation"

run_install_camera
[[ $(<"$tmp_dir/chromium-features") == "WebRtcPipeWireCamera" ]] ||
  fail "Galaxy Book6 Pro should still enable WebRtcPipeWireCamera" "$(cat "$tmp_dir/chromium-features")"
pass "Galaxy Book6 Pro enables WebRtcPipeWireCamera in omarchy-install-camera"

MIG_PKG_PRESENT=1 MIG_REQUIRED_BY="None" MIG_HOOK_OWNED_RC=1 run_cleanup_migration
grep -qxF "drop:intel-ipu7-camera" "$tmp_dir/mig-log" ||
  fail "cleanup migration drops intel-ipu7-camera on Galaxy Book6 Pro" "$(cat "$tmp_dir/mig-log")"
awk '
  $0 == "drop:intel-ipu7-camera" { dropped = 1; next }
  $0 == "install-camera" && dropped { restored = 1; exit 0 }
  END { exit (restored ? 0 : 1) }
' "$tmp_dir/mig-log" ||
  fail "cleanup migration restores browser camera flags via omarchy-install-camera after dropping intel-ipu7-camera" "$(cat "$tmp_dir/mig-log")"
[[ ! -e $tmp_dir/camera-sleep-hook ]] ||
  fail "cleanup migration removes unowned camera-sleep-hook"
[[ -e $tmp_dir/migration-done ]] ||
  fail "cleanup migration writes machine-wide done marker"
pass "cleanup migration removes unused intel-ipu7-camera, restores browser flags, and removes unowned sleep hook on Galaxy Book6 Pro"

# Owned sleep hook must not be removed, and absent package must not re-run omarchy-install-camera.
MIG_PKG_PRESENT=0 MIG_HOOK_OWNED_RC=0 run_cleanup_migration
[[ -e $tmp_dir/camera-sleep-hook ]] ||
  fail "cleanup migration must not remove package-owned camera-sleep-hook"
! grep -qxF "install-camera" "$tmp_dir/mig-log" ||
  fail "cleanup migration must not call omarchy-install-camera when intel-ipu7-camera is absent" "$(cat "$tmp_dir/mig-log")"
pass "cleanup migration preserves package-owned camera-sleep-hook and skips omarchy-install-camera when package is absent"

# Required package must neither be dropped nor re-run omarchy-install-camera.
MIG_PKG_PRESENT=1 MIG_REQUIRED_BY="custom-camera-meta" MIG_HOOK_OWNED_RC=0 run_cleanup_migration
! grep -qxF "drop:intel-ipu7-camera" "$tmp_dir/mig-log" ||
  fail "cleanup migration must not drop intel-ipu7-camera when required by another package" "$(cat "$tmp_dir/mig-log")"
! grep -qxF "install-camera" "$tmp_dir/mig-log" ||
  fail "cleanup migration must not call omarchy-install-camera when intel-ipu7-camera was not dropped" "$(cat "$tmp_dir/mig-log")"
pass "cleanup migration skips drop and omarchy-install-camera when intel-ipu7-camera is required"

# SSLC2000 alone (without OVTI08F4 placeholders) still enables WebRtcPipeWireCamera.
write_acpi_devices "SSLC2000-00:SSLC2000:15"
run_install_camera
[[ $(<"$tmp_dir/chromium-features") == "WebRtcPipeWireCamera" ]] ||
  fail "SSLC2000 without OVTI08F4 should enable WebRtcPipeWireCamera"
pass "SSLC2000 alone enables WebRtcPipeWireCamera"

# 3. Dell XPS (OVTI08F4 enabled, no SSLC2000): keeps intel-ipu7-camera, migration is no-op.
write_acpi_devices "OVTI08F4-00:OVTI08F4:15"
run_ipu7_install
grep -qxF "intel-ipu7-camera" "$tmp_dir/queue" ||
  fail "OVTI08F4 machine must still queue intel-ipu7-camera" "$(cat "$tmp_dir/queue")"
MIG_PKG_PRESENT=1 run_cleanup_migration
[[ -z $(<"$tmp_dir/mig-log") && ! -e $tmp_dir/migration-done ]] ||
  fail "cleanup migration must be a no-op on OVTI08F4 machines"
pass "enabled OVTI08F4 machines keep intel-ipu7-camera and skip cleanup migration"

# 4. ThinkPad X1 Carbon Gen 14 (#6000: OVTI08F4 status=0, no SSLC2000): preserves existing behavior.
write_acpi_devices "OVTI08F4-00:OVTI08F4:0"
run_ipu7_install
grep -qxF "intel-ipu7-camera" "$tmp_dir/queue" ||
  fail "non-SSLC2000 machine with OVTI08F4 must preserve existing IPU7 behavior" "$(cat "$tmp_dir/queue")"
MIG_PKG_PRESENT=1 run_cleanup_migration
[[ -z $(<"$tmp_dir/mig-log") ]] ||
  fail "cleanup migration must not touch non-SSLC2000 machines"
pass "non-SSLC2000 OVTI08F4 machines preserve existing install behavior"

# 5. Live host sanity check when running on a Galaxy Book6 Pro.
if [[ -r /sys/bus/acpi/devices/SSLC2000:00/status && $(</sys/bus/acpi/devices/SSLC2000:00/status) == "15" ]]; then
  "$ROOT/bin/omarchy-hw-acpi-present" SSLC2000 ||
    fail "live host SSLC2000:00 (status=15) should match"
  ! "$ROOT/bin/omarchy-hw-acpi-present" OVTI08F4 ||
    fail "live host disabled OVTI08F4 placeholders must not match"
  pass "live Galaxy Book6 Pro sysfs matches SSLC2000 and rejects disabled OVTI08F4 placeholders"
fi
