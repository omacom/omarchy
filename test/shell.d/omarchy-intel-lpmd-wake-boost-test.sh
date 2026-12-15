#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
calls="$test_tmp/calls"
mkdir -p "$mock_bin"

cat >"$mock_bin/intel_lpmd_control" <<SH
#!/bin/bash
printf 'ctl %s\n' "\$*" >>"$calls"
SH
chmod +x "$mock_bin/intel_lpmd_control"

cat >"$mock_bin/systemctl" <<SH
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$calls"
if [[ \$1 == "is-active" ]]; then
  [[ \${LPMD_ACTIVE:-1} == "1" ]] && exit 0
  exit 3
fi
exit 0
SH
chmod +x "$mock_bin/systemctl"

cat >"$mock_bin/busctl" <<SH
#!/bin/bash
[[ \${BUSCTL_FAIL:-0} == "0" ]] || exit 1
if [[ -n \${POWER_PROFILE-balanced} ]]; then
  printf 's "%s"\n' "\${POWER_PROFILE-balanced}"
else
  exit 1
fi
SH
chmod +x "$mock_bin/busctl"

cat >"$mock_bin/powerprofilesctl" <<SH
#!/bin/bash
echo "\${POWER_PROFILE-balanced}"
SH
chmod +x "$mock_bin/powerprofilesctl"

cat >"$mock_bin/systemd-run" <<SH
#!/bin/bash
printf 'systemd-run %s\n' "\$*" >>"$calls"
[[ \${FAIL_SYSTEMD_RUN:-0} == "1" ]] && exit 1
exit 0
SH
chmod +x "$mock_bin/systemd-run"

hook="$ROOT/default/systemd/system-sleep/omarchy-intel-lpmd-wake-boost"

run_hook() {
  : >"$calls"
  PATH="$mock_bin:$PATH" \
    OMARCHY_LPMD_CONTROL="$1" \
    LPMD_ACTIVE="$2" \
    POWER_PROFILE="${3-balanced}" \
    FAIL_SYSTEMD_RUN="${4:-0}" \
    "$hook" "$5" suspend
}

# Missing control binary and inactive service are clean no-ops.
run_hook "$test_tmp/missing-ctl" 1 balanced 0 pre
[[ ! -s $calls ]] || fail "missing intel_lpmd_control should be a no-op"
run_hook "$mock_bin/intel_lpmd_control" 0 balanced 0 post
! grep -q '^ctl \|^systemd-run ' "$calls" ||
  fail "inactive intel_lpmd.service should not invoke control or timer"
pass "omarchy-intel-lpmd-wake-boost no-ops when control binary is missing or service is inactive"

# Pre clears both timer and service before switching LPMD off.
run_hook "$mock_bin/intel_lpmd_control" 1 balanced 0 pre
grep -qx 'systemctl stop omarchy-lpmd-wake-boost-end.timer omarchy-lpmd-wake-boost-end.service' "$calls" ||
  fail "pre stops both timer and service"
grep -qx 'ctl OFF' "$calls" || fail "pre switches intel_lpmd OFF"
pass "omarchy-intel-lpmd-wake-boost pre stops stale units and switches OFF"

# Restore hands control back to AUTO only in balanced/power-saver, never in Performance or on unknown profile.
run_hook "$mock_bin/intel_lpmd_control" 1 balanced 0 restore
grep -qx 'ctl AUTO' "$calls" || fail "restore sets AUTO in balanced profile"
run_hook "$mock_bin/intel_lpmd_control" 1 power-saver 0 restore
grep -qx 'ctl AUTO' "$calls" || fail "restore sets AUTO in power-saver profile"
run_hook "$mock_bin/intel_lpmd_control" 1 performance 0 restore
! grep -q '^ctl AUTO$' "$calls" || fail "restore must not force AUTO in performance profile"
run_hook "$mock_bin/intel_lpmd_control" 1 "" 0 restore
! grep -q '^ctl AUTO$' "$calls" || fail "restore must not force AUTO when powerprofilesctl returns nothing"
pass "omarchy-intel-lpmd-wake-boost restore respects active power profile"

# If systemd-run fails on post, the hook restores immediately instead of stranding LPMD off.
run_hook "$mock_bin/intel_lpmd_control" 1 balanced 1 post
grep -qx 'ctl OFF' "$calls" && grep -qx 'ctl AUTO' "$calls" ||
  fail "failed systemd-run on post should fall back to immediate restore (got: $(cat "$calls"))"
run_hook "$mock_bin/intel_lpmd_control" 1 performance 1 post
grep -qx 'ctl OFF' "$calls" && ! grep -q '^ctl AUTO$' "$calls" ||
  fail "failed systemd-run in performance profile must still keep LPMD off"
pass "omarchy-intel-lpmd-wake-boost falls back cleanly if systemd-run fails"

# Fallback to powerprofilesctl when busctl fails.
BUSCTL_FAIL=1 run_hook "$mock_bin/intel_lpmd_control" 1 balanced 0 restore
grep -qx 'ctl AUTO' "$calls" || fail "restore falls back to powerprofilesctl when busctl fails"
pass "omarchy-intel-lpmd-wake-boost falls back to powerprofilesctl when busctl fails"
