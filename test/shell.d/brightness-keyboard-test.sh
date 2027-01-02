#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

brightness_kbd="$ROOT/bin/omarchy-brightness-keyboard"
lid_close="$ROOT/bin/omarchy-system-lid-close"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
backlight_dir="$tmpdir/backlight"
leds_dir="$tmpdir/leds"
empty_leds_dir="$tmpdir/leds-empty"
runtime_dir="$tmpdir/run"
state_dir="$tmpdir/state"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin" "$backlight_dir/appletb_backlight" "$leds_dir/apple::kbd_backlight" "$empty_leds_dir" "$runtime_dir" "$state_dir"
mkfifo "$tmpdir/events" "$tmpdir/release"
exec {events_fd}<>"$tmpdir/events"
exec {release_fd}<>"$tmpdir/release"

real_flock=$(command -v flock)
cat >"$mock_bin/flock" <<SH
#!/bin/bash
if [[ -n \${WATCH_LOCK:-} ]]; then
  if "$real_flock" -n -E 99 "\$@"; then
    printf '%s-acquired\n' "\$WATCH_LOCK" >&"$events_fd"
    exit 0
  elif (( \$? == 99 )); then
    printf '%s-blocked\n' "\$WATCH_LOCK" >&"$events_fd"
  else
    exit 1
  fi
fi
exec "$real_flock" "\$@"
SH

printf '2\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'open\n' >"$state_dir/lid"
: >"$call_log"

cat >"$mock_bin/omarchy-hw-laptop-closed" <<SH
#!/bin/bash
[[ \$(<"$state_dir/lid") == "closed" ]]
SH

cat >"$mock_bin/omarchy-hw-external-monitors" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-security-passwordless-login" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$mock_bin/omarchy-system-lock" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-hyprland-monitor-clamshell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/brightnessctl" <<SH
#!/bin/bash
device=""
if [[ \${1:-} == "-d" ]]; then
  device="\$2"
  shift 2
fi
op="\${1:-}"
val="\${2:-}"
printf 'brightnessctl -d %s %s%s\n' "\$device" "\$op" "\${val:+ \$val}" >>"$call_log"
case "\$device" in
  appletb_backlight)
    case "\$op" in
      get) cat "$state_dir/tb_level" ;;
      max) printf '2\n' ;;
      set)
        if [[ \${PAUSE_RESTORE:-} == "1" && \$val != "0" ]]; then
          printf 'restore-writing\n' >&"$events_fd"
          read -r -t 10 <&"$release_fd" || exit 1
        fi
        printf '%s\n' "\$val" >"$state_dir/tb_level"
        ;;
    esac
    ;;
  apple::kbd_backlight)
    case "\$op" in
      get) cat "$state_dir/kbd_level" ;;
      max) printf '3\n' ;;
      set)
        if [[ \${PAUSE_KEYBOARD_OFF:-} == "1" && \$val == "0" ]]; then
          printf 'keyboard-blanking\n' >&"$events_fd"
          read -r -t 10 <&"$release_fd" || exit 1
        fi
        printf '%s\n' "\$val" >"$state_dir/kbd_level"
        ;;
    esac
    ;;
esac
SH

chmod +x "$mock_bin"/*

tb_saved="$runtime_dir/omarchy-brightness-touchbar"
kbd_saved="$runtime_dir/omarchy-brightness-keyboard-apple::kbd_backlight"

run_kbd() {
  XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="$backlight_dir" \
    OMARCHY_LEDS_PATH="${TEST_LEDS_PATH:-$leds_dir}" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$brightness_kbd" "$@"
}

run_lid_close() {
  XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="$backlight_dir" \
    OMARCHY_LEDS_PATH="${TEST_LEDS_PATH:-$leds_dir}" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$lid_close"
}

# Quick unlock before any prior blank must leave Touch Bar and keyboard LED
# brightness untouched (never forcing max brightness on an unblanked session).
printf '1\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'open\n' >"$state_dir/lid"
rm -f "$runtime_dir"/omarchy-brightness-*
: >"$call_log"
run_kbd restore

[[ $(<"$state_dir/tb_level") == "1" && $(<"$state_dir/kbd_level") == "3" ]] ||
  fail "restore without prior blank preserves dim Touch Bar and keyboard LED levels" "tb=$(<"$state_dir/tb_level") kbd=$(<"$state_dir/kbd_level")"
[[ ! -s $call_log ]] ||
  fail "restore without prior blank issues no brightnessctl calls" "calls: $(<"$call_log")"
pass "restore without prior blank preserves dim Touch Bar and keyboard LED levels"

printf '0\n' >"$state_dir/tb_level"
printf '0\n' >"$state_dir/kbd_level"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "0" && $(<"$state_dir/kbd_level") == "0" ]] ||
  fail "restore without prior blank preserves off Touch Bar and keyboard LED levels"
pass "restore without prior blank preserves off Touch Bar and keyboard LED levels"

# Touch-Bar-only hardware (no *kbd_backlight* LED) still succeeds for off/restore.
printf '2\n' >"$state_dir/tb_level"
TEST_LEDS_PATH="$empty_leds_dir" run_kbd off
[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "2" ]] ||
  fail "Touch-Bar-only off blanks Touch Bar without keyboard LED device"
TEST_LEDS_PATH="$empty_leds_dir" run_kbd restore
[[ $(<"$state_dir/tb_level") == "2" && ! -e $tb_saved ]] ||
  fail "Touch-Bar-only restore returns Touch Bar level without keyboard LED device"
pass "Touch-Bar-only off and restore succeed without keyboard LED device"

# Blank saves pre-blank levels once, repeated off does not overwrite them with
# 0, and open-lid restore puts both saved levels back and removes state files.
printf '1\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
run_kbd off
[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "1" && $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "off blanks Touch Bar and keyboard LEDs and saves pre-blank levels"
run_kbd off
[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "1" && $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "repeated off preserves original saved Touch Bar and keyboard LED levels"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "1" && ! -e $tb_saved && $(<"$state_dir/kbd_level") == "3" && ! -e $kbd_saved ]] ||
  fail "restore returns saved Touch Bar and keyboard LED levels and removes state files"
pass "off, repeated off, and open-lid restore preserve exact Touch Bar and keyboard LED levels"

# Docked lid close blanks both Touch Bar and keyboard LEDs, wake events while
# the lid stays closed do not relight either device or drop saved levels, and
# opening the lid restores both.
printf '2\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'closed\n' >"$state_dir/lid"
run_lid_close
[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "2" && $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "docked lid close blanks Touch Bar and keyboard LEDs and saves both levels"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "2" && $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "restore while lid is closed keeps both devices dark and preserves saved levels"
printf 'open\n' >"$state_dir/lid"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "2" && ! -e $tb_saved && $(<"$state_dir/kbd_level") == "3" && ! -e $kbd_saved ]] ||
  fail "restore after lid opens restores both Touch Bar and keyboard LEDs"
pass "docked lid close stays dark across wake-while-closed and restores both devices on lid open"

# An in-flight wake that passes the open-lid check just before lid close must be
# serialized by the shared flock so lid-close wins and saves both restored levels.
printf '2\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'open\n' >"$state_dir/lid"
run_kbd off
PAUSE_RESTORE=1 run_kbd restore &
pid_wake=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "restore-writing" ]] ||
  fail "restore reaches the Touch Bar write"
printf 'closed\n' >"$state_dir/lid"
WATCH_LOCK=close run_lid_close &
pid_close=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "close-blocked" ]] ||
  fail "lid close waits on the in-flight restore lock"
printf 'release\n' >&"$release_fd"
wait "$pid_wake"
wait "$pid_close"

[[ $(<"$state_dir/tb_level") == "0" && $(<"$tb_saved") == "2" && $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "in-flight wake cannot overwrite lid-close blanking" "tb=$(<"$state_dir/tb_level") kbd=$(<"$state_dir/kbd_level")"
pass "in-flight wake cannot overwrite lid-close blanking"

# If the lid reopens and restore finishes before an older lid-close request
# acquires the backlight lock, --if-lid-closed re-checks the lid inside the lock
# and does not re-blank either device.
printf '2\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'open\n' >"$state_dir/lid"
rm -f "$tb_saved" "$kbd_saved"
run_kbd off
PAUSE_RESTORE=1 run_kbd restore &
pid_wake=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "restore-writing" ]] ||
  fail "reopen test restore reaches the Touch Bar write"
printf 'closed\n' >"$state_dir/lid"
WATCH_LOCK=close run_lid_close &
pid_close=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "close-blocked" ]] ||
  fail "older lid close waits on the shared lock before checking lid state again"
printf 'open\n' >"$state_dir/lid"
printf 'release\n' >&"$release_fd"
wait "$pid_wake"
wait "$pid_close"

[[ $(<"$state_dir/tb_level") == "2" && ! -e $tb_saved && $(<"$state_dir/kbd_level") == "3" && ! -e $kbd_saved ]] ||
  fail "older lid close after reopen does not re-blank Touch Bar or keyboard LEDs" "tb=$(<"$state_dir/tb_level") kbd=$(<"$state_dir/kbd_level")"
pass "older lid close after reopen does not re-blank Touch Bar or keyboard LEDs"

# Overlapping off and restore across Touch Bar and keyboard LEDs share one lock,
# so restore waits until off blanks both devices instead of interleaving between
# them and leaving the Touch Bar lit while keyboard LEDs stay dark.
printf '2\n' >"$state_dir/tb_level"
printf '3\n' >"$state_dir/kbd_level"
printf 'open\n' >"$state_dir/lid"
rm -f "$tb_saved" "$kbd_saved"
PAUSE_KEYBOARD_OFF=1 run_kbd off &
pid_off=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "keyboard-blanking" ]] ||
  fail "off reaches the keyboard LED write after blanking the Touch Bar"
WATCH_LOCK=restore run_kbd restore &
pid_restore=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "restore-blocked" ]] ||
  fail "overlapping restore waits on the shared lock covering both devices"
printf 'release\n' >&"$release_fd"
wait "$pid_off"
wait "$pid_restore"

[[ $(<"$state_dir/tb_level") == "2" && ! -e $tb_saved && $(<"$state_dir/kbd_level") == "3" && ! -e $kbd_saved ]] ||
  fail "overlapping blank and wake keep Touch Bar and keyboard LEDs in sync" "tb=$(<"$state_dir/tb_level") kbd=$(<"$state_dir/kbd_level")"
pass "overlapping blank and wake keep Touch Bar and keyboard LEDs in sync"

rmdir "$backlight_dir/appletb_backlight"
printf 'closed\n' >"$state_dir/lid"
run_kbd off
[[ $(<"$state_dir/kbd_level") == "0" && $(<"$kbd_saved") == "3" ]] ||
  fail "keyboard-only blank saves the keyboard brightness"
run_kbd restore
[[ $(<"$state_dir/kbd_level") == "3" && ! -e $kbd_saved ]] ||
  fail "keyboard-only wake restores the keyboard brightness with the lid closed"
pass "keyboard-only wake restores the keyboard brightness with the lid closed"
