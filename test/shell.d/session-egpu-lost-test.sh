#!/bin/bash
#
# When Hyprland dies because the NVIDIA eGPU it rendered on disappeared (a
# pulled Thunderbolt cable), omarchy-system-session starts it once more on the
# remaining GPU instead of returning to the login screen. Real
# omarchy-system-session, default/uwsm/default and eGPU detector against a fake
# sysfs; systemctl is stubbed and "runs" Hyprland by exiting as told.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

stubs="$tmp_dir/stubs"
sys_env="$tmp_dir/sys-env.d"
home="$tmp_dir/home"
run_dir="$tmp_dir/run"
log="$tmp_dir/log"
mkdir -p "$stubs" "$sys_env" "$home/.config" "$run_dir"

# The package's env.d entry, as installed: it sources Omarchy's session defaults.
printf '. "%s/default/uwsm/default"\n' "$ROOT" >"$sys_env/10-omarchy"

for stub in omarchy-hw-amd-gfx6-8 omarchy-hibernation-encrypted omarchy-system-tiny; do
  printf '#!/bin/bash\nexit 1\n' >"$stubs/$stub"
done

# Each `start --wait` takes the next exit code from $TEST_HYPR_EXITS. A failed
# run can make the eGPU vanish the way the kernel removes it after a pull.
cat >"$stubs/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_LOG"
if [[ $2 == import-environment ]]; then
  for v in "${@:3}"; do
    [[ $v == AQ_DRM_DEVICES ]] && printf 'IMPORT AQ_DRM_DEVICES=%s\n' "$AQ_DRM_DEVICES" >>"$TEST_LOG"
  done
fi
if [[ $2 == list-jobs && -n ${TEST_JOBS_STUCK:-} ]]; then
  echo "42 omarchy-session-shutdown.target start running"
  exit 0
fi
if [[ $2 == start && $3 == --wait ]]; then
  exits=($(<"$TEST_HYPR_EXITS"))
  code=${exits[0]}
  printf '%s\n' "${exits[*]:1}" >"$TEST_HYPR_EXITS"
  if ((code != 0)) && [[ -n ${TEST_EGPU_VANISHES:-} ]]; then
    rm -rf "$TEST_DRM/card1" "$TEST_DRM"/card1-*
  fi
  exit "$code"
fi
exit 0
STUB
chmod +x "$stubs"/*

reset_machine() {
  rm -rf "$tmp_dir/devices" "$tmp_dir/drm" "$log" "$run_dir"/* "$home/.local"
  mkdir -p "$tmp_dir/devices/0000:00:02.0" "$tmp_dir/devices/0000:52:00.0" "$tmp_dir/drm/card1-HDMI-A-1" "$tmp_dir/drm/card2-eDP-1"
  printf '0x8086\n' >"$tmp_dir/devices/0000:00:02.0/vendor"
  printf '0x030000\n' >"$tmp_dir/devices/0000:00:02.0/class"
  printf '0x10de\n' >"$tmp_dir/devices/0000:52:00.0/vendor"
  printf '0x030000\n' >"$tmp_dir/devices/0000:52:00.0/class"
  printf 'removable\n' >"$tmp_dir/devices/0000:52:00.0/removable"
  mkdir -p "$tmp_dir/drm/card1" "$tmp_dir/drm/card2"
  ln -s "$tmp_dir/devices/0000:52:00.0" "$tmp_dir/drm/card1/device"
  ln -s "$tmp_dir/devices/0000:00:02.0" "$tmp_dir/drm/card2/device"
  printf 'connected\n' >"$tmp_dir/drm/card1-HDMI-A-1/status"
  printf 'connected\n' >"$tmp_dir/drm/card2-eDP-1/status"
  : >"$log"
}

start_session() {
  printf '%s\n' "$1" >"$tmp_dir/exits"
  env -i -u NOTIFY_SOCKET \
    PATH="$stubs:$ROOT/bin:/usr/bin:/bin" HOME="$home" XDG_CONFIG_HOME="$home/.config" XDG_RUNTIME_DIR="$run_dir" \
    OMARCHY_PATH="$ROOT" OMARCHY_SESSION_SYS_ENV_DIR="$sys_env" \
    OMARCHY_DRM_CLASS_PATH="$tmp_dir/drm" OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" OMARCHY_EGPU_GONE_TRIES=2 \
    TEST_LOG="$log" TEST_HYPR_EXITS="$tmp_dir/exits" TEST_DRM="$tmp_dir/drm" \
    ${TEST_EGPU_VANISHES:+TEST_EGPU_VANISHES=1} \
    ${TEST_JOBS_STUCK:+TEST_JOBS_STUCK=1} OMARCHY_SESSION_STOP_TRIES=2 \
    "$ROOT/bin/omarchy-system-session" start
}

starts() {
  grep -c '^systemctl --user start --wait omarchy-hyprland.service$' "$log" || true
}

reset_machine
status=0
TEST_EGPU_VANISHES=1 start_session "1 0" || status=$?
((status == 0)) || fail "the relaunched session ends normally" "exit $status"
[[ $(starts) == 2 ]] || fail "Hyprland starts again after losing the eGPU" "$(<"$log")"
grep -qx 'IMPORT AQ_DRM_DEVICES=/dev/dri/card1:/dev/dri/card2' "$log" || fail "the first session rendered on the eGPU"
[[ $(grep -c '^IMPORT AQ_DRM_DEVICES=' "$log") == 1 ]] || fail "the second session leaves the lost eGPU out" "$(<"$log")"
grep -q '^systemctl --user unset-environment AQ_DRM_DEVICES OMARCHY_NVIDIA_EGPU_DRM_DEVICES$' "$log" ||
  fail "the eGPU device list is cleared from systemd's environment"
[[ $(<"$run_dir/omarchy-egpu-lost") == card1 ]] || fail "the next session is told why it restarted"
pass "losing the eGPU Hyprland rendered on restarts the session on the laptop's GPU"

reset_machine
status=0
TEST_EGPU_VANISHES=1 start_session "1 1" || status=$?
((status == 1)) && [[ $(starts) == 2 ]] || fail "a relaunch that fails too ends the session" "exit $status, $(starts) starts"
pass "the session is relaunched once only"

reset_machine
status=0
start_session "1" || status=$?
((status == 1)) && [[ $(starts) == 1 && ! -e $run_dir/omarchy-egpu-lost ]] ||
  fail "a crash with the eGPU still attached ends the session as before"
pass "a crash with the eGPU still attached ends the session as before"

reset_machine
start_session "0"
[[ $(starts) == 1 ]] || fail "logging out ends the session"
pass "logging out ends the session as before"

reset_machine
mkdir -p "$home/.local/state/omarchy/toggles"
: >"$home/.local/state/omarchy/toggles/egpu-render-laptop"
status=0
TEST_EGPU_VANISHES=1 start_session "1" || status=$?
((status == 1)) && [[ $(starts) == 1 ]] || fail "a session on the laptop's GPU isn't relaunched by this"
pass "only a session that rendered on the eGPU is relaunched"

# The failed session's shutdown still running would make a second start fail
# and spend the one retry, so it is waited for, and if it never finishes the
# session ends as before instead of racing it.
reset_machine
status=0
TEST_EGPU_VANISHES=1 TEST_JOBS_STUCK=1 start_session "1 0" || status=$?
((status != 0)) || fail "a session whose shutdown never finishes ends"
[[ $(starts) == 1 ]] || fail "Hyprland isn't started against an unfinished shutdown" "$(<"$log")"
pass "the restart waits for the failed session's shutdown, and gives up rather than racing it"
