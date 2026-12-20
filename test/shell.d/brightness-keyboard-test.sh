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
runtime_dir="$tmpdir/run"
state_dir="$tmpdir/state"
call_log="$tmpdir/calls"
mkdir -p "$mock_bin" "$backlight_dir/appletb_backlight" "$leds_dir" "$runtime_dir" "$state_dir"
mkfifo "$tmpdir/events" "$tmpdir/release-restore"
exec {events_fd}<>"$tmpdir/events"
exec {release_fd}<>"$tmpdir/release-restore"

real_flock=$(command -v flock)
cat >"$mock_bin/flock" <<SH
#!/bin/bash
if [[ \${WATCH_CLOSE_LOCK:-} == "1" ]]; then
  if "$real_flock" -n -E 99 "\$@"; then
    printf 'close-acquired\n' >&"$events_fd"
    exit 0
  elif (( \$? == 99 )); then
    printf 'close-blocked\n' >&"$events_fd"
  else
    exit 1
  fi
fi
exec "$real_flock" "\$@"
SH

printf '2\n' >"$state_dir/tb_level"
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
if [[ \$device == "appletb_backlight" ]]; then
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
fi
SH

chmod +x "$mock_bin"/*

run_kbd() {
  XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="$backlight_dir" \
    OMARCHY_LEDS_PATH="$leds_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$brightness_kbd" "$@"
}

run_lid_close() {
  XDG_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_BACKLIGHT_PATH="$backlight_dir" \
    OMARCHY_LEDS_PATH="$leds_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$lid_close"
}

# Quick unlock before any prior blank must leave Touch Bar brightness untouched
# (never forcing max brightness on an unblanked session).
printf '1\n' >"$state_dir/tb_level"
printf 'open\n' >"$state_dir/lid"
rm -f "$runtime_dir"/omarchy-brightness-*
: >"$call_log"
run_kbd restore

[[ $(<"$state_dir/tb_level") == "1" ]] ||
  fail "restore without prior blank preserves dim Touch Bar level" "level: $(<"$state_dir/tb_level")"
[[ ! -s $call_log ]] ||
  fail "restore without prior blank issues no brightnessctl calls" "calls: $(<"$call_log")"
pass "restore without prior blank preserves dim Touch Bar level"

printf '0\n' >"$state_dir/tb_level"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "0" ]] ||
  fail "restore without prior blank preserves off Touch Bar level" "level: $(<"$state_dir/tb_level")"
pass "restore without prior blank preserves off Touch Bar level"

# Blank saves the pre-blank level once, repeated off does not overwrite it with
# 0, and open-lid restore puts the saved level back and removes the state file.
printf '1\n' >"$state_dir/tb_level"
run_kbd off
[[ $(<"$state_dir/tb_level") == "0" && $(<"$runtime_dir/omarchy-brightness-touchbar") == "1" ]] ||
  fail "off blanks Touch Bar and saves pre-blank level"
run_kbd off
[[ $(<"$state_dir/tb_level") == "0" && $(<"$runtime_dir/omarchy-brightness-touchbar") == "1" ]] ||
  fail "repeated off preserves original saved Touch Bar level"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "1" && ! -e $runtime_dir/omarchy-brightness-touchbar ]] ||
  fail "restore returns saved Touch Bar level and removes state file"
pass "off, repeated off, and open-lid restore preserve exact Touch Bar level"

# Docked lid close blanks the Touch Bar, wake events while the lid stays closed
# do not relight it or drop the saved level, and opening the lid restores it.
printf '2\n' >"$state_dir/tb_level"
printf 'closed\n' >"$state_dir/lid"
run_lid_close
[[ $(<"$state_dir/tb_level") == "0" && $(<"$runtime_dir/omarchy-brightness-touchbar") == "2" ]] ||
  fail "docked lid close blanks Touch Bar and saves level"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "0" && $(<"$runtime_dir/omarchy-brightness-touchbar") == "2" ]] ||
  fail "restore while lid is closed keeps Touch Bar dark and keeps saved level"
printf 'open\n' >"$state_dir/lid"
run_kbd restore
[[ $(<"$state_dir/tb_level") == "2" && ! -e $runtime_dir/omarchy-brightness-touchbar ]] ||
  fail "restore after lid opens restores Touch Bar level"
pass "docked lid close stays dark across wake-while-closed and restores on lid open"

# An in-flight wake that passes the open-lid check just before lid close must be
# serialized by the shared flock so lid-close wins and saves the restored level.
printf '2\n' >"$state_dir/tb_level"
printf 'open\n' >"$state_dir/lid"
run_kbd off
PAUSE_RESTORE=1 run_kbd restore &
pid_wake=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "restore-writing" ]] ||
  fail "restore reaches the Touch Bar write"
printf 'closed\n' >"$state_dir/lid"
WATCH_CLOSE_LOCK=1 run_lid_close &
pid_close=$!
read -r -t 10 event <&"$events_fd" && [[ $event == "close-blocked" ]] ||
  fail "lid close waits on the in-flight restore lock"
printf 'release\n' >&"$release_fd"
wait "$pid_wake"
wait "$pid_close"

[[ $(<"$state_dir/tb_level") == "0" && $(<"$runtime_dir/omarchy-brightness-touchbar") == "2" ]] ||
  fail "in-flight wake cannot overwrite lid-close blanking" "level=$(<"$state_dir/tb_level") saved=$(cat "$runtime_dir/omarchy-brightness-touchbar" 2>/dev/null || echo missing)"
pass "in-flight wake cannot overwrite lid-close blanking"
