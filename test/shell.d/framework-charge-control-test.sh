#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fw_dmi="$test_tmp/dmi-framework"
lenovo_dmi="$test_tmp/dmi-lenovo"
cros_ec="$test_tmp/cros_ec"
stub_bin="$test_tmp/bin"
state_dir="$test_tmp/bat-state"
sleep_run="$test_tmp/sleep-run"
sleep_state="$test_tmp/sleep-state"
power_dir="$test_tmp/power"
fw_limit_file="$test_tmp/fw-limit"
fw_call_log="$test_tmp/fw-calls"

mkdir -p "$fw_dmi" "$lenovo_dmi" "$stub_bin" "$state_dir" "$sleep_run" "$sleep_state" \
  "$power_dir/BAT1" "$power_dir/ACAD"
printf '  Framework \r\n' >"$fw_dmi/sys_vendor"
printf 'LENOVO\n' >"$lenovo_dmi/sys_vendor"
: >"$cros_ec"
printf 'Mains\n' >"$power_dir/ACAD/type"
printf '1\n' >"$power_dir/ACAD/online"
printf 'Battery\n' >"$power_dir/BAT1/type"
printf '1\n' >"$power_dir/BAT1/present"

cat >"$stub_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/omarchy-framework-charge-limit" <<'SH'
#!/bin/bash
if [[ -n ${FW_CALL_LOG:-} ]]; then
  printf '%s\n' "$*" >>"$FW_CALL_LOG"
fi
case "${1:-}" in
  get)
    [[ ${FW_FAIL_GET:-0} == "0" ]] || exit 1
    cat "$FW_LIMIT_FILE"
    ;;
  on)
    printf '80\n' >"$FW_LIMIT_FILE"
    ;;
  off)
    printf '100\n' >"$FW_LIMIT_FILE"
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$stub_bin/busctl" <<'SH'
#!/bin/bash
if [[ $* == *"tree --list org.freedesktop.UPower"* ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ $1 == "get-property" ]]; then
  case "$5" in
    PowerSupply) echo "b true" ;;
    ChargeThresholdSupported)
      if [[ ${UPOWER_SUPPORTED:-0} == "1" ]]; then
        echo "b true"
      else
        echo "b false"
      fi
      ;;
    ChargeThresholdEnabled)
      if [[ ${UPOWER_ENABLED:-0} == "1" ]]; then
        echo "b true"
      else
        echo "b false"
      fi
      ;;
    ChargeThresholdSettingsSupported) echo "u 3" ;;
    ChargeEndThreshold) echo "u 80" ;;
    ChargeStartThreshold) echo "u 75" ;;
    NativePath) echo 's "BAT1"' ;;
  esac
  exit 0
fi
exit 1
SH

cat >"$stub_bin/upower" <<'SH'
#!/bin/bash
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ $1 == "-i" ]]; then
  cat <<INFO
  native-path:          BAT1
  power supply:         yes
  state:                ${UPOWER_STATE:-charging}
  energy:               44.0 Wh
  energy-full:          55.0 Wh
  energy-full-design:   55.0 Wh
  energy-rate:          ${UPOWER_RATE:-0.0 W}
  percentage:           ${UPOWER_PCT:-80%}
  charge-start-threshold:        75%
  charge-end-threshold:          80%
  charge-threshold-supported:    ${UPOWER_SUPPORTED_TEXT:-no}
  charge-threshold-enabled:      ${UPOWER_ENABLED_TEXT:-no}
INFO
  exit 0
fi
exit 1
SH

chmod +x "$stub_bin/omarchy-shell" "$stub_bin/omarchy-framework-charge-limit" \
  "$stub_bin/busctl" "$stub_bin/upower"

run_limit() {
  OMARCHY_DMI_PATH="$fw_dmi" \
  OMARCHY_CROS_EC_PATH="$cros_ec" \
  OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" \
  FW_LIMIT_FILE="$fw_limit_file" \
  FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-battery-limit" "$@"
}

run_status() {
  OMARCHY_DMI_PATH="$fw_dmi" \
  OMARCHY_CROS_EC_PATH="$cros_ec" \
  OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" \
  OMARCHY_SLEEP_RUN_DIR="$sleep_run" \
  OMARCHY_SLEEP_STATE_DIR="$sleep_state" \
  FW_LIMIT_FILE="$fw_limit_file" \
  FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-battery-status" "$@"
}

# 1. Framework EC controls omarchy-battery-limit even when UPower says unsupported.
printf '100\n' >"$fw_limit_file"
[[ $(run_limit status) == "off" ]] || fail "Framework EC limit 100 reports off"
out=$(run_limit status --shell)
grep -Fx $'state\toff' <<<"$out" >/dev/null || fail "Framework EC status --shell reports state=off" "$out"
grep -Fx $'supported\t1' <<<"$out" >/dev/null || fail "Framework EC status --shell reports supported=1" "$out"
grep -Fx $'mode\tthreshold' <<<"$out" >/dev/null || fail "Framework EC status --shell reports mode=threshold" "$out"
grep -Fx $'end\t80' <<<"$out" >/dev/null || fail "Framework EC status --shell reports default target end=80" "$out"
grep -Fx $'start\t75' <<<"$out" >/dev/null || fail "Framework EC status --shell reports default target start=75" "$out"

run_limit on
[[ $(<"$fw_limit_file") == "80" ]] || fail "omarchy-battery-limit on sets Framework EC to 80"
[[ $(run_limit status) == "on" ]] || fail "Framework EC limit 80 reports on"

run_limit once
[[ $(<"$fw_limit_file") == "100" ]] || fail "omarchy-battery-limit once sets Framework EC to 100"
[[ -f $state_dir/top-up-once ]] || fail "omarchy-battery-limit once writes top-up-once marker"
[[ $(run_limit status) == "once" ]] || fail "Framework EC limit 100 with marker reports once"

run_limit toggle
[[ $(run_limit status) == "off" && ! -e $state_dir/top-up-once ]] || fail "toggle from once turns limit off and clears marker"
run_limit toggle
[[ $(run_limit status) == "on" ]] || fail "toggle from off turns limit on"
run_limit off
[[ $(run_limit status) == "off" ]] || fail "off disables Framework EC limit"

# Custom BIOS limit (85%) and low limit clamping (22% -> start 20%).
printf '85\n' >"$fw_limit_file"
out=$(run_limit status --shell)
grep -Fx $'state\ton' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports on" "$out"
grep -Fx $'end\t85' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports end=85" "$out"
grep -Fx $'start\t80' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports start=80" "$out"

printf '22\n' >"$fw_limit_file"
out=$(run_limit status --shell)
grep -Fx $'end\t22' <<<"$out" >/dev/null || fail "low 22% limit reports end=22" "$out"
grep -Fx $'start\t20' <<<"$out" >/dev/null || fail "low 22% limit clamps start to 20" "$out"
pass "omarchy-battery-limit manages Framework EC across status, on, off, once, toggle, and custom limits"

# 2. Native Framework EC overrides stale cros_charge_control sysfs cache (80 vs real 100).
printf '80\n' >"$power_dir/BAT1/charge_control_end_threshold"
printf '75\n' >"$power_dir/BAT1/charge_control_start_threshold"
printf '100\n' >"$fw_limit_file"

stale_limit=$(UPOWER_SUPPORTED=1 UPOWER_ENABLED=1 run_limit status)
[[ $stale_limit == "off" ]] || fail "native EC 100 overrides stale sysfs 80 in omarchy-battery-limit" "$stale_limit"

stale_status=$(UPOWER_SUPPORTED_TEXT=yes UPOWER_ENABLED_TEXT=yes UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'limit_supported\t1' <<<"$stale_status" >/dev/null || fail "Framework EC status reports limit_supported=1" "$stale_status"
grep -Fx $'limit_state\toff' <<<"$stale_status" >/dev/null || fail "native EC 100 overrides stale sysfs 80 in omarchy-battery-status" "$stale_status"
grep -Fx $'state\tcharging' <<<"$stale_status" >/dev/null || fail "native EC 100 does not report holding from stale sysfs 80" "$stale_status"
! grep -q '^threshold'$'\t' <<<"$stale_status" || fail "native EC 100 suppresses stale sysfs threshold" "$stale_status"
pass "native Framework EC overrides stale cros_charge_control sysfs cache"

# 3. omarchy-battery-status --shell and default output for Framework EC.
rm -f "$power_dir/BAT1/charge_control_end_threshold" "$power_dir/BAT1/charge_control_start_threshold"
printf '80\n' >"$fw_limit_file"
shell_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'state\tholding' <<<"$shell_out" >/dev/null || fail "Framework EC reports state=holding on AC at limit" "$shell_out"
grep -Fx $'threshold\t75-80%' <<<"$shell_out" >/dev/null || fail "Framework EC reports threshold=75-80%" "$shell_out"
grep -Fx $'limit_supported\t1' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_supported=1" "$shell_out"
grep -Fx $'limit_state\ton' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_state=on" "$shell_out"
grep -Fx $'limit_mode\tthreshold' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_mode=threshold" "$shell_out"
grep -Fx $'limit_end\t80' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_end=80" "$shell_out"
grep -Fx $'limit_start\t75' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_start=75" "$shell_out"

line_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status)
[[ $line_out == *"Holding at 75-80%"* ]] || fail "Framework EC default output shows Holding at 75-80%" "$line_out"

printf '85\n' >"$fw_limit_file"
custom_out=$(UPOWER_STATE=charging UPOWER_PCT=85% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'state\tholding' <<<"$custom_out" >/dev/null || fail "custom 85% limit holds at 85%" "$custom_out"
grep -Fx $'threshold\t80-85%' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports threshold=80-85%" "$custom_out"
grep -Fx $'limit_end\t85' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports limit_end=85" "$custom_out"
grep -Fx $'limit_start\t80' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports limit_start=80" "$custom_out"

printf '100\n' >"$fw_limit_file"
printf '1795760000\n' >"$state_dir/top-up-once"
once_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="10.0 W" run_status --shell)
grep -Fx $'limit_state\tonce' <<<"$once_out" >/dev/null || fail "Framework EC with top-up-once marker reports limit_state=once" "$once_out"
grep -Fx $'limit_end\t80' <<<"$once_out" >/dev/null || fail "Framework EC off/once reports target limit_end=80" "$once_out"
grep -Fx $'limit_start\t75' <<<"$once_out" >/dev/null || fail "Framework EC off/once reports target limit_start=75" "$once_out"
rm -f "$state_dir/top-up-once"
pass "omarchy-battery-status reports Framework EC limit metadata and holding state"

# 4. Non-Framework machine never invokes omarchy-framework-charge-limit, and
# Framework fallback works cleanly when get fails.
: >"$fw_call_log"
OMARCHY_DMI_PATH="$lenovo_dmi" OMARCHY_CROS_EC_PATH="$cros_ec" OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" FW_LIMIT_FILE="$fw_limit_file" FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-battery-limit" status >/dev/null
OMARCHY_DMI_PATH="$lenovo_dmi" OMARCHY_CROS_EC_PATH="$cros_ec" OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" OMARCHY_SLEEP_RUN_DIR="$sleep_run" OMARCHY_SLEEP_STATE_DIR="$sleep_state" \
  FW_LIMIT_FILE="$fw_limit_file" FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell >/dev/null
[[ ! -s $fw_call_log ]] || fail "non-Framework machine never invokes omarchy-framework-charge-limit" "$(cat "$fw_call_log")"

printf '80\n' >"$power_dir/BAT1/charge_control_end_threshold"
printf '75\n' >"$power_dir/BAT1/charge_control_start_threshold"
fb_limit=$(FW_FAIL_GET=1 UPOWER_SUPPORTED=1 UPOWER_ENABLED=1 run_limit status)
[[ $fb_limit == "on" ]] || fail "Framework fallback uses UPower/sysfs when get fails" "$fb_limit"
fb_status=$(FW_FAIL_GET=1 UPOWER_SUPPORTED_TEXT=yes UPOWER_ENABLED_TEXT=yes run_status --shell)
grep -Fx $'limit_supported\t1' <<<"$fb_status" >/dev/null || fail "Framework status fallback preserves UPower/sysfs support" "$fb_status"
grep -Fx $'limit_state\ton' <<<"$fb_status" >/dev/null || fail "Framework status fallback preserves UPower/sysfs state" "$fb_status"

rm -f "$power_dir/BAT1/charge_control_end_threshold" "$power_dir/BAT1/charge_control_start_threshold"
[[ $(FW_FAIL_GET=1 UPOWER_SUPPORTED=0 run_limit status) == "unsupported" ]] || fail "Framework fallback reports unsupported when get and UPower both unavailable"
pass "non-Framework skips helper and Framework falls back cleanly when get fails"

# 5. Exercise the real embedded Python EC_CMD_CHARGE_LIMIT_CONTROL code path.
python3 - "$ROOT/bin/omarchy-framework-charge-limit" <<'PY'
import struct
import sys

script_path = sys.argv[1]
with open(script_path, "r", encoding="utf-8") as fh:
  text = fh.read()

start_marker = "<<'PY'\n"
end_marker = "\nPY"
start = text.index(start_marker) + len(start_marker)
end = text.rindex(end_marker)
py_src = text[start:end]

ns = {"__name__": "omarchy_framework_charge_limit_test"}
exec(compile(py_src, script_path, "exec"), ns)

assert ns["CROS_EC_DEV_IOCXCMD"] == 0xC014EC00, hex(ns["CROS_EC_DEV_IOCXCMD"])
assert ns["EC_CMD_CHARGE_LIMIT_CONTROL"] == 0x3E03, hex(ns["EC_CMD_CHARGE_LIMIT_CONTROL"])

calls = []
responder = None


class MockFcntl:
  @staticmethod
  def ioctl(fd, req, buf, mutate=False):
    assert mutate is True
    assert req == 0xC014EC00, hex(req)
    version, command, outsize, insize, result = struct.unpack_from("<5I", buf, 0)
    payload = bytes(buf[20 : 20 + outsize])
    calls.append((fd, req, version, command, outsize, insize, result, payload))
    ec_result, resp_bytes = responder(version, command, outsize, insize, payload)
    struct.pack_into("<I", buf, 16, ec_result)
    if resp_bytes:
      buf[20 : 20 + len(resp_bytes)] = resp_bytes
    return len(resp_bytes)


ns["fcntl"] = MockFcntl

# GET packet packing and response decoding.
for raw_max, expected in [(0, 100), (0x80 | 80, 100), (80, 80), (85, 85), (100, 100), (20, 20)]:
  calls.clear()
  responder = lambda v, c, o, i, p, m=raw_max: (0, bytes([m, 0]))
  got = ns["read_limit"](7)
  assert got == expected, f"raw={raw_max}: got {got}, expected {expected}"
  assert calls == [(7, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF]))], calls

# Out-of-range limit (< 20 and != 0) fails.
responder = lambda v, c, o, i, p: (0, bytes([15, 0]))
try:
  ns["read_limit"](7)
except ValueError:
  pass
else:
  raise AssertionError("expected ValueError for invalid limit 15")

# Non-zero EC result fails.
responder = lambda v, c, o, i, p: (1, bytes([80, 0]))
try:
  ns["read_limit"](7)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError for non-zero EC result")

# SET + readback succeeds for on (80) and off (100).
state = {"max": 100}


def stateful_ec(v, c, o, i, p):
  if p[0] == 0x02:
    state["max"] = p[1]
    return (0, b"")
  if p[0] == 0x08:
    return (0, bytes([state["max"], max(20, state["max"] - 5)]))
  raise AssertionError(f"unexpected mode: {p!r}")


responder = stateful_ec
calls.clear()
ns["set_limit"](9, 80)
assert calls == [
  (9, 0xC014EC00, 0, 0x3E03, 3, 0, 0, bytes([0x02, 80, 0])),
  (9, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF])),
], calls

calls.clear()
ns["set_limit"](9, 100)
assert calls == [
  (9, 0xC014EC00, 0, 0x3E03, 3, 0, 0, bytes([0x02, 100, 0])),
  (9, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF])),
], calls

# Readback mismatch fails for both on and off.
responder = lambda v, c, o, i, p: (0, b"") if p[0] == 0x02 else (0, bytes([100, 0]))
try:
  ns["set_limit"](9, 80)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError when on readback stays 100")

responder = lambda v, c, o, i, p: (0, b"") if p[0] == 0x02 else (0, bytes([80, 75]))
try:
  ns["set_limit"](9, 100)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError when off readback stays 80")
PY
pass "omarchy-framework-charge-limit packs EC_CMD_CHARGE_LIMIT_CONTROL and verifies readback"
