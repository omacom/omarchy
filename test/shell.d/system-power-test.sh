#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
call_log="$test_tmp/calls.log"
mkdir -p "$mock_bin"
export PATH="$mock_bin:$PATH" CALL_LOG="$call_log" OMARCHY_PATH="$ROOT"
export HYPRLAND_INSTANCE_SIGNATURE="test-session"
export EXPECTED_PATH="$PATH" EXPECTED_OMARCHY_PATH="$OMARCHY_PATH"

cat >"$mock_bin/systemd-run" <<'SH'
#!/bin/bash

printf 'systemd-run %s\n' "$*" >>"$CALL_LOG"
[[ ${FAIL_SYSTEMD_RUN:-false} == "true" ]] && exit 1
forwarded=()
while [[ $1 == --* ]]; do
  if [[ $1 == --setenv=* ]]; then
    name=${1#--setenv=}
    forwarded+=("$name=${!name}")
  fi
  shift
done
# Capture the service command so its exit status is tested separately.
printf '%q ' /usr/bin/env "${forwarded[@]}" "$@" >"$CALL_LOG.worker"
SH

cat >"$mock_bin/systemd-inhibit" <<'SH'
#!/bin/bash

printf 'systemd-inhibit %s\n' "$*" >>"$CALL_LOG"
[[ ${FAIL_INHIBIT:-false} == "true" ]] && exit 17
while [[ $1 == --* ]]; do shift; done
touch "$CALL_LOG.inhibited"
trap 'rm -f "$CALL_LOG.inhibited"' EXIT
"$@"
SH

for command in omarchy-system-session omarchy-state omarchy-hyprland-window-close-all omarchy-osd omarchy-shell omarchy-notification-send sleep timeout systemctl; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash

command=${0##*/}
printf '%s %s\n' "$command" "$*" >>"$CALL_LOG"
case $command in
  omarchy-osd)
    [[ $PATH == "$EXPECTED_PATH" && $OMARCHY_PATH == "$EXPECTED_OMARCHY_PATH" && $HYPRLAND_INSTANCE_SIGNATURE == "test-session" ]] || exit 38
    touch "$CALL_LOG.environment"
    ;;
  omarchy-hyprland-window-close-all)
    if [[ ${BLOCK_WINDOW_CLOSE:-false} == "true" ]]; then
      /usr/bin/sleep 10
    fi
    ;;
  sleep)
    if [[ $1 == "0.500" ]]; then
      /usr/bin/sleep 0.05
      touch "$CALL_LOG.fade"
    else
      /usr/bin/sleep 0.3
    fi
    ;;
  omarchy-shell)
    if [[ $1 == "shell" && $2 == "showShutdownCover" && -n ${SHUTDOWN_COVER_MS:-} ]]; then
      echo "$SHUTDOWN_COVER_MS"
    fi
    ;;
  omarchy-notification-send)
    [[ ${FAIL_NOTIFICATION:-false} != "true" ]] || exit 42
    ;;
  timeout)
    [[ $1 == "2s" ]] || exit 2
    shift
    /usr/bin/timeout 0.2s "$@"
    status=$?
    touch "$CALL_LOG.grace"
    exit "$status"
    ;;
  omarchy-system-session | systemctl)
    if [[ $1 != "suspend" && $1 != "hibernate" ]]; then
      [[ -f $CALL_LOG.grace ]] || exit 2
      if [[ ${SHUTDOWN_COVER_MS:-0} =~ ^[1-9][0-9]*$ ]]; then
        [[ -f $CALL_LOG.fade ]] || exit 2
      fi
    fi
    if [[ $1 == "poweroff" ]]; then
      [[ -f $CALL_LOG.inhibited ]] || exit 2
    fi
    touch "$CALL_LOG.poweroff"
    [[ ${FAIL_POWEROFF:-false} != "true" && ${FAIL_EXIT:-false} != "true" ]]
    ;;
esac
SH
done
chmod +x "$mock_bin"/*

run_power_command() {
  local action="$1"

  : >"$call_log"
  rm -f "$CALL_LOG.grace" "$CALL_LOG.worker" "$CALL_LOG.environment"
  "$ROOT/bin/omarchy-system" "$action"
}

# The OSD waits so a quick exit doesn't flash it, and the exit never waits for the OSD.
assert_delayed_osd() {
  local label="$1" exit_line osd_line
  exit_line=$(grep -n -m1 -E '^(systemctl|omarchy-system-session) ' "$CALL_LOG" | cut -d: -f1)
  osd_line=$(grep -n -m1 '^omarchy-osd ' "$CALL_LOG" | cut -d: -f1)
  grep -q '^sleep 2$' "$CALL_LOG" && (( exit_line < osd_line )) || fail "$label shows its OSD only after the exit request"
}

for action in reboot logout; do
  run_power_command "$action" || fail "$action service is scheduled"
  (( $(wc -l <"$call_log") == 1 )) || fail "$action preparation runs outside the launching terminal"
  [[ -s $CALL_LOG.worker ]] || fail "$action schedules its worker"
  grep -q -- '--property=RuntimeMaxSec=30s' "$CALL_LOG" || fail "$action bounds the worker lifetime"
  PATH=/stale/bin OMARCHY_PATH=/stale/checkout HYPRLAND_INSTANCE_SIGNATURE=stale /bin/bash "$CALL_LOG.worker" || fail "$action worker succeeds"
  [[ -f $CALL_LOG.environment ]] || fail "$action forwards the caller environment over stale manager values"
  grep -q '^timeout 2s omarchy-hyprland-window-close-all --wait$' "$CALL_LOG" || fail "$action waits for application exit with a deadline"
  assert_delayed_osd "$action"
  rm -f "$CALL_LOG.grace"
  BLOCK_WINDOW_CLOSE=true bash "$CALL_LOG.worker" || fail "$action proceeds after the close deadline"
  ! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "$action does not report a close timeout as failure"
  : >"$call_log"
  rm -f "$CALL_LOG.grace"
  if FAIL_EXIT=true bash "$CALL_LOG.worker"; then
    fail "$action propagates a rejected exit request"
  fi
  grep -q "^omarchy-notification-send -u critical ${action^} failed " "$CALL_LOG" || fail "$action reports a rejected exit request"
  ! grep -q '^omarchy-osd ' "$CALL_LOG" || fail "$action shows no OSD when the exit is rejected quickly"
  grep -q '^omarchy-shell -q osd close$' "$CALL_LOG" || fail "$action closes its OSD when the exit is rejected"
  if [[ $action == "logout" ]]; then
    ! grep -q 'showShutdownCover\|hideShutdownCover' "$CALL_LOG" || fail "logout does not show or hide the shutdown cover"
  else
    grep -q '^omarchy-shell shell showShutdownCover$' "$CALL_LOG" || fail "$action shows the shutdown cover"
    ! grep -q '^omarchy-shell -q shell hideShutdownCover$' "$CALL_LOG" || fail "$action skips hiding the cover when the shell did not show one"
  fi
  pass "$action waits outside the launching terminal and delays its OSD"
done

run_power_command shutdown || fail "shutdown service is scheduled"
grep -q '^systemd-run --user --collect --quiet --property=Type=exec --property=RuntimeMaxSec=30s .* shutdown --execute$' "$CALL_LOG" || fail "shutdown uses a bounded service outside the launching terminal"
# The worker must leave wildcard expansion to omarchy-state even in a directory with a matching file.
touch "$test_tmp/reboot-required"
(cd "$test_tmp" && PATH=/stale/bin OMARCHY_PATH=/stale/checkout HYPRLAND_INSTANCE_SIGNATURE=stale /bin/bash "$CALL_LOG.worker") || fail "protected shutdown succeeds"
[[ -f $CALL_LOG.environment ]] || fail "shutdown forwards the caller environment over stale manager values"
grep -q '^systemd-inhibit --what=sleep:idle:handle-lid-switch .* --mode=block .* --inhibited$' "$CALL_LOG" || fail "shutdown blocks sleep and lid handling"
inhibit_line=$(grep -n '^systemd-inhibit ' "$CALL_LOG" | cut -d: -f1)
osd_line=$(grep -n '^omarchy-osd ' "$CALL_LOG" | cut -d: -f1)
(( inhibit_line < osd_line )) || fail "inhibition precedes preparation"
grep -q '^omarchy-state clear re\*-required$' "$CALL_LOG" || fail "shutdown clears restart state"
grep -q '^timeout 2s omarchy-hyprland-window-close-all --wait$' "$CALL_LOG" || fail "shutdown waits for applications with a deadline"
assert_delayed_osd shutdown
grep -q '^systemctl poweroff --no-wall$' "$CALL_LOG" || fail "poweroff runs after the grace period while inhibited"
[[ ! -f $CALL_LOG.inhibited ]] || fail "accepted poweroff releases inhibition"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "successful shutdown sends no failure notification"
pass "shutdown stays inhibited through preparation and the poweroff request"

: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff"
# Dev link/unlink can leave the user manager pointing at a removed checkout.
OMARCHY_PATH="$test_tmp/removed-checkout" bash "$CALL_LOG.worker" || fail "shutdown uses its own script when the service environment is stale"
[[ -f $CALL_LOG.poweroff ]] || fail "shutdown reaches poweroff with a stale service environment"
[[ ! -f $CALL_LOG.inhibited ]] || fail "shutdown releases inhibition with a stale service environment"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "stale service environment sends no failure notification"
pass "shutdown uses its own script when the service environment is stale"

: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff"
BLOCK_WINDOW_CLOSE=true bash "$CALL_LOG.worker" || fail "shutdown proceeds while window closing is blocked"
[[ -f $CALL_LOG.poweroff ]] || fail "poweroff follows the window-close deadline"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "shutdown does not report a close timeout as failure"
pass "blocked window closing cannot prevent poweroff"

for action in reboot shutdown logout; do
  : >"$call_log"
  if FAIL_SYSTEMD_RUN=true "$ROOT/bin/omarchy-system" "$action"; then
    fail "$action aborts when scheduling fails"
  fi

  if (( $(wc -l <"$call_log") != 1 )); then
    fail "$action leaves state and windows alone when scheduling fails"
  fi
  pass "$action leaves state and windows alone when scheduling fails"
done

for failure in FAIL_INHIBIT FAIL_POWEROFF; do
  : >"$call_log"
  rm -f "$CALL_LOG.grace"
  env "$failure=true" bash "$CALL_LOG.worker"
  status=$?
  expected_status=1
  [[ $failure == "FAIL_INHIBIT" ]] && expected_status=17
  if (( status != expected_status )); then
    fail "$failure propagates to the service"
  fi
  grep -q '^omarchy-notification-send -u critical Shutdown failed Could not complete shutdown. Please try again.$' "$CALL_LOG" || fail "$failure notifies the user"
  [[ ! -f $CALL_LOG.inhibited ]] || fail "$failure releases inhibition"
  if [[ $failure == "FAIL_INHIBIT" ]]; then
    (( $(wc -l <"$call_log") == 2 )) || fail "inhibitor failure leaves applications alone"
  else
    grep -q '^systemctl poweroff --no-wall$' "$CALL_LOG" || fail "rejection test reaches poweroff"
  fi
  pass "$failure notifies the user and leaves no inhibitor behind"
done

: >"$call_log"
FAIL_INHIBIT=true FAIL_NOTIFICATION=true bash "$CALL_LOG.worker"
[[ $? == 17 ]] || fail "notification failure preserves the shutdown error"
pass "notification failure preserves the shutdown error"

for action in logout reboot shutdown; do
  for route in "$action" "system $action"; do
    : >"$call_log"
    read -ra args <<<"$route"
    "$ROOT/bin/omarchy" "${args[@]}" || fail "$route dispatches"
    grep -q "omarchy-system $action --execute$" "$call_log" || fail "$route forwards the action"
    : >"$call_log"
    "$ROOT/bin/omarchy" "${args[@]}" --help >/dev/null || fail "$route help succeeds"
    [[ ! -s $call_log ]] || fail "$route help never schedules a session exit"
  done
  pass "$action aliases and system routes forward the action safely"
done

for action in logout reboot shutdown; do
  : >"$call_log"
  "$ROOT/bin/omarchy-system" "$action" --help >/dev/null || fail "direct $action help succeeds"
  if "$ROOT/bin/omarchy-system" "$action" --typo >/dev/null 2>&1; then
    fail "direct $action rejects an unknown mode"
  fi
  if "$ROOT/bin/omarchy-system" "$action" --execute unexpected >/dev/null 2>&1; then
    fail "direct $action rejects extra arguments"
  fi
  [[ ! -s $call_log ]] || fail "direct $action help and invalid arguments never schedule an exit"
  pass "direct $action help and invalid arguments are safe"
done
"$ROOT/bin/omarchy" system lock --help | grep -q 'omarchy-system-lock' || fail "system lock remains routed to its own command"
pass "existing system subcommands keep their routes"

for action in suspend hibernate; do
  for route in "$action" "system $action"; do
    : >"$call_log"
    read -ra args <<<"$route"
    "$ROOT/bin/omarchy" "${args[@]}" || fail "$route dispatches"
    [[ $(<"$call_log") == "systemctl $action" ]] || fail "$route runs systemctl $action directly without closing windows" "$(<"$call_log")"
    : >"$call_log"
    "$ROOT/bin/omarchy" "${args[@]}" --help >/dev/null || fail "$route help succeeds"
    [[ ! -s $call_log ]] || fail "$route help never suspends or hibernates"
  done
  : >"$call_log"
  if "$ROOT/bin/omarchy-system" "$action" unexpected >/dev/null 2>&1; then
    fail "direct $action rejects extra arguments"
  fi
  [[ ! -s $call_log ]] || fail "invalid $action arguments never call systemctl"
  pass "$action runs systemctl directly and handles help and extra args safely"
done

cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash

printf 'busctl %s\n' "$*" >>"$CALL_LOG"
printf 's "%s"\n' "${FIRMWARE_SETUP:-yes}"
SH
chmod +x "$mock_bin/busctl"
run_power_command firmware || fail "firmware reboot service is scheduled"
if FIRMWARE_SETUP=no bash "$CALL_LOG.worker"; then
  fail "firmware reboot fails without firmware setup support"
fi
! grep -q 'omarchy-hyprland-window-close-all' "$CALL_LOG" || fail "unsupported firmware reboot leaves applications open"
! grep -q 'showShutdownCover' "$CALL_LOG" || fail "unsupported firmware reboot never shows the shutdown cover"
grep -q '^omarchy-notification-send -u critical Reboot to BIOS failed ' "$CALL_LOG" || fail "unsupported firmware reboot is reported"
: >"$call_log"
rm -f "$CALL_LOG.fade" "$CALL_LOG.grace"
FIRMWARE_SETUP=yes SHUTDOWN_COVER_MS=400 bash "$CALL_LOG.worker" || fail "supported firmware reboot waits for the shutdown cover fade before rebooting"
grep -q '^omarchy-shell shell showShutdownCover$' "$CALL_LOG" || fail "firmware reboot shows the shutdown cover"
! grep -q '^sleep 2$' "$CALL_LOG" && ! grep -q '^omarchy-osd ' "$CALL_LOG" || fail "firmware reboot skips the delayed OSD when the shutdown cover is shown"
grep -q '^systemctl reboot --firmware-setup --no-wall$' "$CALL_LOG" || fail "firmware reboot asks for the firmware setup"
: >"$call_log"
rm -f "$CALL_LOG.fade" "$CALL_LOG.grace"
if FIRMWARE_SETUP=yes SHUTDOWN_COVER_MS=400 FAIL_EXIT=true bash "$CALL_LOG.worker"; then
  fail "rejected firmware reboot with cover propagates failure"
fi
grep -q '^omarchy-shell -q shell hideShutdownCover$' "$CALL_LOG" || fail "rejected exit hides the shutdown cover when shown"
pass "firmware reboot checks support before closing applications"

# --- omarchy-system-reboot-to ---

reboot_to_tmp="$test_tmp/reboot-to"
efivars_dir="$reboot_to_tmp/efivars"
rt_bin="$reboot_to_tmp/bin"
rt_log="$reboot_to_tmp/calls.log"
mkdir -p "$efivars_dir" "$rt_bin"

write_efivars() {
  rm -f "$efivars_dir"/*
  python3 - "$efivars_dir" "$@" <<'PY'
import os, struct, sys

out = sys.argv[1]
guid = "8be4df61-93ca-11d2-aa0d-00e098032b8c"
attrs = struct.pack("<I", 7)

def write(name, payload):
    with open(os.path.join(out, f"{name}-{guid}"), "wb") as f:
        f.write(attrs + payload)

for spec in sys.argv[2:]:
    kind, rest = spec.split(":", 1)
    if kind == "cur":
        write("BootCurrent", struct.pack("<H", int(rest, 16)))
    elif kind == "order":
        nums = [int(x, 16) for x in rest.split(",") if x]
        write("BootOrder", struct.pack(f"<{len(nums)}H", *nums))
    elif kind == "entry":
        num_hex, active_flag, label = rest.split(":", 2)
        load_attrs = 1 if active_flag == "1" else 0
        payload = struct.pack("<IH", load_attrs, 0) + label.encode("utf-16le") + b"\x00\x00"
        write(f"Boot{num_hex.upper()}", payload)
PY
}

cat >"$rt_bin/omarchy-hw-aarch64-apple" <<'SH'
#!/bin/bash
[[ ${MOCK_APPLE_SILICON:-false} == "true" ]]
SH
cat >"$rt_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf 'omarchy-shell %s\n' "$*" >>"$RT_LOG"
SH
cat >"$rt_bin/omarchy-sudo-prompt" <<'SH'
#!/bin/bash
printf 'OMARCHY_SUDO_REASON=%s omarchy-sudo-prompt %s\n' "${OMARCHY_SUDO_REASON:-}" "$*" >>"$RT_LOG"
exit "${MOCK_SUDO_STATUS:-0}"
SH
cat >"$rt_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf 'omarchy-notification-send %s\n' "$*" >>"$RT_LOG"
SH
cat >"$rt_bin/omarchy-system" <<'SH'
#!/bin/bash
printf 'omarchy-system %s\n' "$*" >>"$RT_LOG"
SH
chmod +x "$rt_bin"/*

run_reboot_to() {
  env PATH="$rt_bin:$PATH" OMARCHY_EFIVARS_DIR="$efivars_dir" RT_LOG="$rt_log" \
    "$ROOT/bin/omarchy-system-reboot-to" "$@"
}

# Single-OS UEFI: only BootCurrent + generic hardware entries (EFI/UEFI:) -> hidden.
write_efivars \
  "cur:0005" \
  "order:0005,0000,2001,2002,2003,2004,2005" \
  "entry:0005:1:Omarchy Boot" \
  "entry:0000:1:EFI Hard Drive (NVMe)" \
  "entry:2001:1:EFI USB Device" \
  "entry:2002:1:UEFI: PXE IPv4 Intel(R) Ethernet" \
  "entry:2003:1:UEFI: USB, Partition 1" \
  "entry:2004:1:UEFI: Built-in EFI Shell" \
  "entry:2005:1:UEFI: Hard Drive"
if run_reboot_to has-targets; then
  fail "single-OS UEFI reports no alternate reboot targets"
fi
[[ -z $(run_reboot_to list) ]] || fail "single-OS UEFI lists no alternate targets"

# Dual-boot UEFI: preserves BootOrder, drops BootCurrent, inactive, generic, and unlisted BootXXXX entries (e.g. Apple MultiUpdater).
write_efivars \
  "cur:0005" \
  "order:0005,0002,0001,0080" \
  "entry:0005:1:Omarchy Boot" \
  "entry:0001:1:Windows Boot Manager" \
  "entry:0002:1:Fedora" \
  "entry:0003:0:Inactive Entry" \
  "entry:0004:1:EFI PXE 0 for IPv4" \
  "entry:0080:1:macOS" \
  "entry:0081:1:Mac OS X"
run_reboot_to has-targets || fail "dual-boot UEFI detects alternate targets"
expected_uefi=$(printf 'Fedora\t0002\t\tBoot0002\nWindows Boot Manager\t0001\t\tBoot0001\nmacOS\t0080\t\tBoot0080')
[[ $(run_reboot_to list) == "$expected_uefi" ]] || fail "UEFI targets follow BootOrder and exclude unlisted/current/inactive/generic entries" "$(run_reboot_to list)"

: >"$rt_log"
run_reboot_to macos || fail "macos target falls through to UEFI matching on non-Apple-Silicon"
grep -q 'omarchy-sudo-prompt efibootmgr --quiet --bootnext 0080$' "$rt_log" || fail "macos on UEFI selects matching UEFI BootNum" "$(<"$rt_log")"

: >"$rt_log"
run_reboot_to windows || fail "UEFI target matches label case-insensitively"
expected_win_reason=$("$ROOT/bin/omarchy-i18n" system.rebootToReason "Windows Boot Manager")
grep -q "OMARCHY_SUDO_REASON=${expected_win_reason} omarchy-sudo-prompt .* --quiet --bootnext 0001" "$rt_log" || fail "UEFI reboot passes polkit reason via OMARCHY_SUDO_REASON" "$(<"$rt_log")"
grep -q 'omarchy-sudo-prompt .* --quiet --bootnext 0001' "$rt_log" || fail "UEFI reboot sets BootNext via omarchy-sudo-prompt" "$(<"$rt_log")"
grep -q '^omarchy-system reboot$' "$rt_log" || fail "UEFI reboot triggers omarchy-system reboot" "$(<"$rt_log")"

: >"$rt_log"
status=0
MOCK_SUDO_STATUS=126 run_reboot_to 0001 || status=$?
(( status == 126 )) || fail "dismissed polkit prompt propagates exit 126" "got $status"
! grep -q '^omarchy-system reboot$' "$rt_log" || fail "dismissed polkit prompt never reboots the machine"
! grep -q '^omarchy-notification-send ' "$rt_log" || fail "dismissed polkit prompt stays quiet" "$(<"$rt_log")"

: >"$rt_log"
status=0
MOCK_SUDO_STATUS=1 run_reboot_to 0001 || status=$?
(( status == 1 )) || fail "failed efibootmgr propagates exit 1" "got $status"
! grep -q '^omarchy-system reboot$' "$rt_log" || fail "failed BootNext never reboots the machine"
expected_win_failed=$("$ROOT/bin/omarchy-i18n" system.rebootToFailed "Windows Boot Manager")
expected_win_retry=$("$ROOT/bin/omarchy-i18n" system.rebootToRetry "Windows Boot Manager")
grep -Fq "omarchy-notification-send -u critical ${expected_win_failed} ${expected_win_retry}" "$rt_log" || fail "failed UEFI BootNext notifies the user" "$(<"$rt_log")"

# Exact BootNum and exact label beat earlier partial label matches in BootOrder.
write_efivars \
  "cur:0005" \
  "order:0005,0002,0001" \
  "entry:0005:1:Omarchy Boot" \
  "entry:0002:1:Windows Boot Manager (old 0001 drive)" \
  "entry:0001:1:Windows Boot Manager"
: >"$rt_log"
run_reboot_to 0001 || fail "exact BootNum match succeeds"
grep -q 'omarchy-sudo-prompt .* --quiet --bootnext 0001' "$rt_log" || fail "exact BootNum beats earlier label containing 0001" "$(<"$rt_log")"
: >"$rt_log"
run_reboot_to "Windows Boot Manager" || fail "exact label match succeeds"
grep -q 'omarchy-sudo-prompt .* --quiet --bootnext 0001' "$rt_log" || fail "exact label beats earlier partial label match" "$(<"$rt_log")"

# Apple Silicon backend: always exposes macOS and runs asahi-bless --next.
MOCK_APPLE_SILICON=true run_reboot_to has-targets || fail "Apple Silicon reports macOS target"
[[ $(MOCK_APPLE_SILICON=true run_reboot_to list) == $'macOS\tmacos\t\tapple' ]] || fail "Apple Silicon lists macOS target"
: >"$rt_log"
MOCK_APPLE_SILICON=true run_reboot_to macos || fail "Apple Silicon macos target succeeds"
expected_mac_reason=$("$ROOT/bin/omarchy-i18n" system.rebootToReason macOS)
grep -q "OMARCHY_SUDO_REASON=${expected_mac_reason} omarchy-sudo-prompt .* --next --set-boot-macos --yes" "$rt_log" || fail "Apple Silicon reboot passes polkit reason via OMARCHY_SUDO_REASON" "$(<"$rt_log")"
grep -q '^omarchy-system reboot$' "$rt_log" || fail "Apple Silicon reboot triggers omarchy-system reboot" "$(<"$rt_log")"

: >"$rt_log"
status=0
MOCK_APPLE_SILICON=true MOCK_SUDO_STATUS=126 run_reboot_to macos || status=$?
(( status == 126 )) || fail "Apple Silicon dismissed polkit prompt propagates exit 126" "got $status"
! grep -q '^omarchy-system reboot$' "$rt_log" || fail "Apple Silicon dismissed prompt never reboots"
! grep -q '^omarchy-notification-send ' "$rt_log" || fail "Apple Silicon dismissed prompt stays quiet" "$(<"$rt_log")"

expected_mac_failed=$("$ROOT/bin/omarchy-i18n" system.rebootToFailed macOS)
expected_mac_retry=$("$ROOT/bin/omarchy-i18n" system.rebootToRetry macOS)
for fail_code in 1 127; do
  : >"$rt_log"
  status=0
  MOCK_APPLE_SILICON=true MOCK_SUDO_STATUS=$fail_code run_reboot_to macos || status=$?
  (( status == fail_code )) || fail "Apple Silicon failure propagates exit $fail_code" "got $status"
  ! grep -q '^omarchy-system reboot$' "$rt_log" || fail "Apple Silicon failure ($fail_code) never reboots"
  grep -Fq "omarchy-notification-send -u critical ${expected_mac_failed} ${expected_mac_retry}" "$rt_log" || fail "Apple Silicon failure ($fail_code) notifies the user" "$(<"$rt_log")"
done
pass "omarchy-system-reboot-to handles UEFI BootNext and Apple Silicon backends"
