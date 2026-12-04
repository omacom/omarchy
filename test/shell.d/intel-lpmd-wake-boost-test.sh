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

cat >"$mock_bin/systemd-run" <<SH
#!/bin/bash
printf 'systemd-run %s\n' "\$*" >>"$calls"
SH
chmod +x "$mock_bin/systemd-run"

hook="$ROOT/default/systemd/system-sleep/intel-lpmd-wake-boost"

run_hook() {
  : >"$calls"
  PATH="$mock_bin:$PATH" OMARCHY_LPMD_CONTROL="${1}" LPMD_ACTIVE="${2}" "$hook" "${3}" suspend
}

# Missing control binary is a clean no-op.
run_hook "$test_tmp/missing-ctl" 1 pre
[[ ! -s $calls ]] || fail "missing intel_lpmd_control should be a no-op"
pass "intel-lpmd-wake-boost exits cleanly when intel_lpmd_control is absent"

# Inactive service is a clean no-op.
run_hook "$mock_bin/intel_lpmd_control" 0 post
grep -qx 'systemctl is-active --quiet intel_lpmd.service' "$calls" ||
  fail "hook checks whether intel_lpmd.service is active"
! grep -q '^ctl \|^systemd-run ' "$calls" ||
  fail "inactive intel_lpmd.service should not invoke control or timer"
pass "intel-lpmd-wake-boost exits cleanly when intel_lpmd.service is inactive"

# Pre-sleep stops any pending boost timer and switches LPMD off.
run_hook "$mock_bin/intel_lpmd_control" 1 pre
grep -qx 'systemctl stop lpmd-wake-boost-end.timer' "$calls" ||
  fail "pre stops any pending lpmd-wake-boost-end.timer"
grep -qx 'ctl OFF' "$calls" ||
  fail "pre switches intel_lpmd OFF"
! grep -q '^systemd-run ' "$calls" ||
  fail "pre should not schedule a wake timer"
pass "intel-lpmd-wake-boost pre stops timer and turns intel_lpmd off"

# Post-wake clears any stale timer, holds LPMD off, and schedules AUTO after 25s.
run_hook "$mock_bin/intel_lpmd_control" 1 post
grep -qx 'systemctl stop lpmd-wake-boost-end.timer' "$calls" ||
  fail "post clears any stale lpmd-wake-boost-end.timer before scheduling"
grep -qx 'ctl OFF' "$calls" ||
  fail "post holds intel_lpmd OFF immediately on wake"
grep -qx "systemd-run --quiet --no-block --collect --unit=lpmd-wake-boost-end --on-active=25 --timer-property=AccuracySec=1s $mock_bin/intel_lpmd_control AUTO" "$calls" ||
  fail "post schedules AUTO handback after 25s (got: $(cat "$calls"))"
pass "intel-lpmd-wake-boost post holds intel_lpmd off and schedules 25s AUTO handback"
