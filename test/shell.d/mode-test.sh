#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

export HOME="$tmp_dir/home"
export XDG_RUNTIME_DIR="$tmp_dir/run"
export STUB_WORLD="$tmp_dir/world"
unset WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE OMARCHY_POWERPROFILES_STATE_DIR

mkdir -p "$HOME" "$XDG_RUNTIME_DIR" "$STUB_WORLD" "$tmp_dir/stubs"

cat >"$tmp_dir/stubs/omarchy-shell" <<'EOF'
#!/bin/bash

if [[ ${1:-} == "-q" ]]; then
  shift
fi

if [[ ${1:-} == "notifications" && ${2:-} == "isDnd" ]]; then
  if [[ -e $STUB_WORLD/shell-down ]]; then
    exit 1
  else
    cat "$STUB_WORLD/dnd"
    exit 0
  fi
elif [[ ${1:-} == "notifications" && ${2:-} == "setDnd" ]]; then
  if [[ -e $STUB_WORLD/shell-down ]]; then
    exit 1
  fi
  printf '%s\n' "$3" >>"$STUB_WORLD/setdnd.log"
  if [[ -e $STUB_WORLD/kill-on-setdnd ]]; then
    kill -TERM 0
    sleep 5
  fi
  if [[ -e $STUB_WORLD/setdnd-fail ]]; then
    cat "$STUB_WORLD/dnd"
    exit 0
  else
    printf '%s\n' "$3" >"$STUB_WORLD/dnd"
    printf '%s\n' "$3"
    exit 0
  fi
else
  printf '%s\n' "$*" >>"$STUB_WORLD/shell.log"
  exit 0
fi
EOF

cat >"$tmp_dir/stubs/powerprofilesctl" <<'EOF'
#!/bin/bash

if [[ ${1:-} == "get" ]]; then
  if [[ -e $STUB_WORLD/pp-down ]]; then
    exit 1
  else
    cat "$STUB_WORLD/pp"
  fi
elif [[ ${1:-} == "set" ]]; then
  printf '%s\n' "$2" >"$STUB_WORLD/pp"
elif [[ ${1:-} == "list" ]]; then
  printf '  power-saver:\n* balanced:\n  performance:\n'
fi
EOF

cat >"$tmp_dir/stubs/busctl" <<'EOF'
#!/bin/bash

printf 'b false\n'
EOF

cat >"$tmp_dir/stubs/hyprctl" <<'EOF'
#!/bin/bash

if [[ -e $STUB_WORLD/hypr-animations-on ]]; then
  printf '{"bool":true}\n'
fi
exit 0
EOF

for stub in omarchy-restart-hyprctl omarchy-notification-send; do
  cat >"$tmp_dir/stubs/$stub" <<'EOF'
#!/bin/bash
exit 0
EOF
done

chmod +x \
  "$tmp_dir/stubs/omarchy-shell" \
  "$tmp_dir/stubs/powerprofilesctl" \
  "$tmp_dir/stubs/busctl" \
  "$tmp_dir/stubs/omarchy-restart-hyprctl" \
  "$tmp_dir/stubs/omarchy-notification-send" \
  "$tmp_dir/stubs/hyprctl"

export PATH="$tmp_dir/stubs:$ROOT/bin:$PATH"

STATE_FILE="$HOME/.local/state/omarchy/mode.json"
NO_ANIM_FLAG="$HOME/.local/state/omarchy/toggles/hypr/no-animations.lua"
WITHOUT_GPU_FLAG="$HOME/.local/state/omarchy/toggles/animations-without-gpu"
BAR_FLAG="$HOME/.local/state/omarchy/toggles/bar-off"
STAY_AWAKE_FILE="$HOME/.local/state/omarchy/indicators/stay-awake"
USER_MODES_DIR="$HOME/.config/omarchy/modes"
S="$STUB_WORLD"

OUT=""
ERR=""
RC=0

run_mode() {
  local out_file="$tmp_dir/stdout" err_file="$tmp_dir/stderr"
  if "$ROOT/bin/omarchy-mode" "$@" >"$out_file" 2>"$err_file"; then
    RC=0
  else
    RC=$?
  fi
  OUT=$(<"$out_file")
  ERR=$(<"$err_file")
}

cpu_session() {
  export HYPRLAND_INSTANCE_SIGNATURE=modetest
  mkdir -p "$XDG_RUNTIME_DIR/hypr/modetest"
  : >"$XDG_RUNTIME_DIR/hypr/modetest/omarchy-software-rendering"
}

gpu_session() {
  unset HYPRLAND_INSTANCE_SIGNATURE
  rm -rf "$XDG_RUNTIME_DIR/hypr"
}

reset_world() {
  gpu_session
  rm -rf "$HOME/.local/state/omarchy" "$HOME/.config/omarchy" "$HOME/hook.log"
  rm -rf "$S"/* "$S"/.[!.]* "$S"/..?* 2>/dev/null || true
  printf 'off\n' >"$S/dnd"
  printf 'balanced\n' >"$S/pp"
}

write_user_preset() {
  local name="$1" content="$2"
  mkdir -p "$USER_MODES_DIR"
  printf '%s' "$content" >"$USER_MODES_DIR/$name.conf"
}

expect_eq() {
  local test_name="$1" label="$2" actual="$3" expected="$4"
  if [[ $actual != "$expected" ]]; then
    fail "$test_name" "$label: expected <$expected>, got <$actual>"
  fi
}

# 1. list prints required built-in presets with summaries
reset_world
T="list prints required built-in presets with summaries"
run_mode list
expect_eq "$T" "exit code" "$RC" "0"
expected=$(printf 'focus\tSilence notifications\npresent\tSilence notifications, stay awake and hide the bar\ntravel\tSave power with the power-saver profile and no animations')
while IFS= read -r row; do
  grep -Fxq "$row" <<<"$OUT" || fail "$T" "missing preset: $row"
done <<<"$expected"
pass "$T"

# 2. focus turns DND on and off restores it off
reset_world
T="focus turns DND on and off restores it off"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
expect_eq "$T" "dnd after focus" "$(<"$S/dnd")" "on"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "focus"
expect_eq "$T" "state dnd" "$(jq -c .settings.dnd "$STATE_FILE")" '{"prior":"off","applied":"on"}'
grep -Fxq "omarchy.indicators refresh" "$S/shell.log" ||
  fail "$T" "shell.log missing 'omarchy.indicators refresh': $(<"$S/shell.log")"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 3. off leaves DND on when it was on before the mode
reset_world
T="off leaves DND on when it was on before the mode"
printf 'on\n' >"$S/dnd"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "on"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
[[ ! -e $S/setdnd.log ]] || fail "$T" "setdnd.log exists when no write was needed: $(<"$S/setdnd.log")"
pass "$T"

# 4. present applies and restores three settings
reset_world
T="present applies and restores three settings"
run_mode present
expect_eq "$T" "present exit code" "$RC" "0"
expect_eq "$T" "dnd after present" "$(<"$S/dnd")" "on"
[[ -f $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file missing after present"
[[ -f $BAR_FLAG ]] || fail "$T" "bar flag missing after present"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
[[ ! -e $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file still exists after off"
[[ ! -e $BAR_FLAG ]] || fail "$T" "bar flag still exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 5. present leaves settings that were already set
reset_world
T="present leaves settings that were already set"
printf 'on\n' >"$S/dnd"
omarchy-toggle-idle stay-awake >/dev/null
omarchy-toggle bar-off on
run_mode present
expect_eq "$T" "present exit code" "$RC" "0"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "on"
[[ -f $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file missing after off"
[[ -f $BAR_FLAG ]] || fail "$T" "bar flag missing after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 6. off leaves a setting changed during the mode
reset_world
T="off leaves a setting changed during the mode"
write_user_preset saver $'power-profile=power-saver\n'
run_mode saver
expect_eq "$T" "saver exit code" "$RC" "0"
expect_eq "$T" "profile after saver" "$(<"$S/pp")" "power-saver"
printf 'performance\n' >"$S/pp"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "profile after off" "$(<"$S/pp")" "performance"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 7. switching modes restores settings only the old mode set
reset_world
T="switching modes restores settings only the old mode set"
run_mode present
expect_eq "$T" "present exit code" "$RC" "0"
run_mode travel
expect_eq "$T" "travel exit code" "$RC" "0"
expect_eq "$T" "dnd after switch" "$(<"$S/dnd")" "off"
[[ ! -e $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file still exists after switch"
[[ ! -e $BAR_FLAG ]] || fail "$T" "bar flag still exists after switch"
expect_eq "$T" "profile after switch" "$(<"$S/pp")" "power-saver"
[[ -f $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag missing after switch"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "travel"
expect_eq "$T" "state keys" "$(jq -c '.settings | keys_unsorted' "$STATE_FILE")" '["power-profile","animations"]'
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "profile after off" "$(<"$S/pp")" "balanced"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 8. switching modes keeps the first baseline for a shared setting
reset_world
T="switching modes keeps the first baseline for a shared setting"
run_mode focus
expect_eq "$T" "first focus exit code" "$RC" "0"
run_mode focus
expect_eq "$T" "second focus exit code" "$RC" "0"
run_mode present
expect_eq "$T" "present exit code" "$RC" "0"
expect_eq "$T" "dnd prior" "$(jq -r .settings.dnd.prior "$STATE_FILE")" "off"
expect_eq "$T" "setdnd.log" "$(<"$S/setdnd.log")" "on"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
pass "$T"

# 9. an unavailable setting is skipped
reset_world
T="an unavailable setting is skipped"
touch "$S/pp-down"
run_mode travel
expect_eq "$T" "travel exit code" "$RC" "0"
[[ $ERR == *"power-profile is unavailable, skipping"* ]] ||
  fail "$T" "stderr missing unavailable message: $ERR"
expect_eq "$T" "state keys" "$(jq -c '.settings | keys_unsorted' "$STATE_FILE")" '["animations"]'
[[ -f $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag missing after travel"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 10. a mode with no available setting changes nothing
reset_world
T="a mode with no available setting changes nothing"
touch "$S/shell-down"
run_mode focus
expect_eq "$T" "part 1 focus exit code" "$RC" "1"
[[ ! -e $STATE_FILE ]] || fail "$T" "part 1 created state file"

reset_world
write_user_preset saver $'power-profile=power-saver\n'
run_mode saver
expect_eq "$T" "part 2 saver exit code" "$RC" "0"
touch "$S/shell-down"
run_mode focus
expect_eq "$T" "part 2 focus exit code" "$RC" "1"
expect_eq "$T" "part 2 state mode" "$(jq -r .mode "$STATE_FILE")" "saver"
expect_eq "$T" "part 2 profile" "$(<"$S/pp")" "power-saver"
pass "$T"

# 11. off keeps the state when a restore cannot run
reset_world
T="off keeps the state when a restore cannot run"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
touch "$S/shell-down"
run_mode off
expect_eq "$T" "first off exit code" "$RC" "1"
[[ -f $STATE_FILE ]] || fail "$T" "state file missing after failed off"
expect_eq "$T" "kept state dnd" "$(jq -c .settings.dnd "$STATE_FILE")" '{"prior":"off","applied":"on"}'
rm -f "$S/shell-down"
run_mode off
expect_eq "$T" "second off exit code" "$RC" "0"
expect_eq "$T" "dnd after second off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after second off"
pass "$T"

# 12. a failed write is reported and stays recoverable
reset_world
T="a failed write is reported and stays recoverable"
touch "$S/setdnd-fail"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "1"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "focus"
expect_eq "$T" "dnd after failed write" "$(<"$S/dnd")" "off"
rm -f "$S/setdnd-fail"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 13. an interrupted apply is undone by off
reset_world
T="an interrupted apply is undone by off"
write_user_preset cut $'bar=hidden\ndnd=on\n'
touch "$S/kill-on-setdnd"
if setsid -w "$ROOT/bin/omarchy-mode" cut >/dev/null 2>&1; then
  RC=0
else
  RC=$?
fi
(( RC != 0 )) || fail "$T" "interrupted apply exited 0"
[[ -f $BAR_FLAG ]] || fail "$T" "bar flag missing after interrupted apply"
[[ -f $STATE_FILE ]] || fail "$T" "state file missing after interrupted apply"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "cut"
rm -f "$S/kill-on-setdnd"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
[[ ! -e $BAR_FLAG ]] || fail "$T" "bar flag still exists after off"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 14. invalid presets are refused before anything changes
reset_world
T="invalid presets are refused before anything changes"
check_bad_preset() {
  local label="$1" content="$2" extra_substr="${3:-}"
  local bad_path="$USER_MODES_DIR/bad.conf"
  write_user_preset bad "$content"
  run_mode bad
  expect_eq "$T" "$label exit code" "$RC" "2"
  [[ $ERR == *"$bad_path"* ]] || fail "$T" "$label stderr missing path: $ERR"
  if [[ -n $extra_substr && $ERR != *"$extra_substr"* ]]; then
    fail "$T" "$label stderr missing <$extra_substr>: $ERR"
  fi
  expect_eq "$T" "$label dnd" "$(<"$S/dnd")" "off"
  [[ ! -e $STATE_FILE ]] || fail "$T" "$label created state file"
}

check_bad_preset "unknown setting" $'# x\nvolume=low\n' "bad.conf:2:"
check_bad_preset "bad value" $'dnd=maybe\n'
check_bad_preset "duplicate key" $'dnd=on\ndnd=on\n' "bad.conf:2:"
check_bad_preset "bad value before duplicate" $'dnd=on\ndnd=maybe\n' "maybe is not a value for dnd"
check_bad_preset "empty file" ""
check_bad_preset "only comment" $'# nothing\n'
check_bad_preset "leading space" $' dnd=on\n'
check_bad_preset "spaces around equals" $'dnd = on\n'

if (( EUID != 0 )); then
  write_user_preset bad $'dnd=on\n'
  chmod 000 "$USER_MODES_DIR/bad.conf"
  run_mode bad
  chmod 644 "$USER_MODES_DIR/bad.conf"
  expect_eq "$T" "unreadable preset exit code" "$RC" "2"
  mapfile -t err_lines <<<"$ERR"
  expect_eq "$T" "unreadable preset stderr line count" "${#err_lines[@]}" "1"
  [[ ${err_lines[0]} == "omarchy-mode: "* ]] ||
    fail "$T" "unreadable preset stderr missing prefix: $ERR"
  [[ ${err_lines[0]} == *"cannot be read"* ]] ||
    fail "$T" "unreadable preset stderr missing 'cannot be read': $ERR"
  [[ ${err_lines[0]} == *"$USER_MODES_DIR/bad.conf"* ]] ||
    fail "$T" "unreadable preset stderr missing path: $ERR"
  expect_eq "$T" "unreadable preset dnd" "$(<"$S/dnd")" "off"
  [[ ! -e $STATE_FILE ]] || fail "$T" "unreadable preset created state file"
fi

write_user_preset ok $'# ok\n  \ndnd=on\n'
run_mode ok
expect_eq "$T" "ok exit code" "$RC" "0"
expect_eq "$T" "ok dnd" "$(<"$S/dnd")" "on"
pass "$T"

# 15. a user preset overrides a built-in one
reset_world
T="a user preset overrides a built-in one"
write_user_preset focus $'# Mine\nbar=hidden\n'
run_mode list
expect_eq "$T" "list exit code" "$RC" "0"
printf '%s\n' "$OUT" | grep -Fxq "$(printf 'focus\tMine')" ||
  fail "$T" "list missing user focus summary: $OUT"
focus_lines=$(printf '%s\n' "$OUT" | grep -c "^$(printf 'focus\t')")
expect_eq "$T" "focus line count" "$focus_lines" "1"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
[[ -f $BAR_FLAG ]] || fail "$T" "bar flag missing after user focus"
expect_eq "$T" "dnd unchanged" "$(<"$S/dnd")" "off"
pass "$T"

# 16. unknown and reserved names are refused
reset_world
T="unknown and reserved names are refused"
mkdir -p "$HOME/.config/omarchy" "$USER_MODES_DIR"
printf 'bar=hidden\n' >"$HOME/.config/omarchy/evil.conf"
write_user_preset off $'bar=hidden\n'
write_user_preset status $'bar=hidden\n'
write_user_preset list $'bar=hidden\n'

check_refused() {
  local label="$1"
  shift
  run_mode "$@"
  expect_eq "$T" "$label exit code" "$RC" "2"
  [[ ! -e $BAR_FLAG ]] || fail "$T" "$label set bar flag"
}

check_refused "no args"
check_refused "nosuch" nosuch
check_refused "path traversal" ../evil
check_refused "uppercase" Focus
check_refused "empty string" ""
check_refused "single space" " "
check_refused "status extra" status extra
check_refused "focus extra" focus extra
check_refused "list extra" list extra
check_refused "off extra" off extra
check_refused "bare --json" --json

run_mode list
expect_eq "$T" "list exit code" "$RC" "0"
if printf '%s\n' "$OUT" | grep -Eq "^(off|status|list)$(printf '\t')"; then
  fail "$T" "list included reserved name: $OUT"
fi
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "off stdout" "$OUT" "none"
[[ ! -e $BAR_FLAG ]] || fail "$T" "off set bar flag"
pass "$T"

# 17. status reports none and the active mode
reset_world
T="status reports none and the active mode"
run_mode status
expect_eq "$T" "status none exit code" "$RC" "0"
expect_eq "$T" "status none stdout" "$OUT" "none"
run_mode status --json
expect_eq "$T" "status json none exit code" "$RC" "0"
expect_eq "$T" "status json none stdout" "$OUT" '{"mode":null}'
run_mode
expect_eq "$T" "no args exit code" "$RC" "2"

run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
run_mode status
expect_eq "$T" "status active exit code" "$RC" "0"
mapfile -t status_lines <<<"$OUT"
expect_eq "$T" "status line count" "${#status_lines[@]}" "2"
[[ ${status_lines[0]} =~ ^focus\ since\ [0-9]{4}-[0-9]{2}-[0-9]{2}T ]] ||
  fail "$T" "status line 1 mismatch: ${status_lines[0]}"
expect_eq "$T" "status line 2" "${status_lines[1]}" "dnd=on (was off)"

run_mode status --json
expect_eq "$T" "status json active exit code" "$RC" "0"
json_no_since=$(jq -c 'del(.since)' <<<"$OUT")
expect_eq "$T" "status json without since" "$json_no_since" '{"mode":"focus","settings":{"dnd":{"prior":"off","applied":"on"}}}'
pass "$T"

# 18. the mode-set hook gets the mode name and off
reset_world
T="the mode-set hook gets the mode name and off"
mkdir -p "$HOME/.config/omarchy/hooks"
cat >"$HOME/.config/omarchy/hooks/mode-set" <<'EOF'
echo "$1" >>"$HOME/hook.log"
EOF
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
run_mode off
expect_eq "$T" "first off exit code" "$RC" "0"
run_mode off
expect_eq "$T" "second off exit code" "$RC" "0"
run_mode nosuch
expect_eq "$T" "nosuch exit code" "$RC" "2"
expect_eq "$T" "hook.log" "$(<"$HOME/hook.log")" $'focus\noff'
pass "$T"

# 19. a corrupt state file is reported, not trusted
reset_world
T="a corrupt state file is reported, not trusted"
check_corrupt_state() {
  local label="$1" content="$2"
  mkdir -p "$(dirname "$STATE_FILE")"
  printf '%s' "$content" >"$STATE_FILE"
  local cmd
  for cmd in status focus off; do
    run_mode "$cmd"
    expect_eq "$T" "$label $cmd exit code" "$RC" "1"
    expect_eq "$T" "$label $cmd state unchanged" "$(<"$STATE_FILE")" "$content"
    expect_eq "$T" "$label $cmd dnd unchanged" "$(<"$S/dnd")" "off"
  done
}

check_corrupt_state "not json" "not json"
check_corrupt_state "missing settings and since" '{"mode":"x"}'
check_corrupt_state "missing since" '{"mode":"x","settings":{}}'
check_corrupt_state "empty file" ""
check_corrupt_state "control char in state" '{"mode":"present","since":"2026-01-01T00:00:00+00:00","settings":{"bar":{"prior":"shown\u0000bad","applied":"hidden"},"dnd":{"prior":"off","applied":"on"}}}'
pass "$T"

# 20. off drops a state entry for an unknown setting
reset_world
T="off drops a state entry for an unknown setting"
mkdir -p "$(dirname "$STATE_FILE")"
printf '%s\n' '{"mode":"x","since":"2026-01-01T00:00:00+00:00","settings":{"volume":{"prior":"a","applied":"b"}}}' >"$STATE_FILE"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
[[ $ERR == *"dropping unknown setting volume"* ]] ||
  fail "$T" "stderr missing unknown setting warning: $ERR"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 21. a switch carries an old setting it could not restore
reset_world
T="a switch carries an old setting it could not restore"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
touch "$S/shell-down"
run_mode travel
expect_eq "$T" "travel exit code" "$RC" "1"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "travel"
expect_eq "$T" "state keys" "$(jq -c '.settings | keys_unsorted' "$STATE_FILE")" '["dnd","power-profile","animations"]'
expect_eq "$T" "state dnd" "$(jq -c .settings.dnd "$STATE_FILE")" '{"prior":"off","applied":"on"}'
rm -f "$S/shell-down"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
expect_eq "$T" "profile after off" "$(<"$S/pp")" "balanced"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 22. a switch to a different value of a shared setting keeps the first baseline
reset_world
T="a switch to a different value of a shared setting keeps the first baseline"
write_user_preset a $'power-profile=power-saver\n'
write_user_preset b $'power-profile=performance\n'
run_mode a
expect_eq "$T" "a exit code" "$RC" "0"
run_mode b
expect_eq "$T" "b exit code" "$RC" "0"
expect_eq "$T" "profile after b" "$(<"$S/pp")" "performance"
expect_eq "$T" "state power-profile" "$(jq -c '.settings["power-profile"]' "$STATE_FILE")" '{"prior":"balanced","applied":"performance"}'
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "profile after off" "$(<"$S/pp")" "balanced"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 23. a state that cannot be written stops the mode before it changes anything
reset_world
T="a state that cannot be written stops the mode before it changes anything"
mkdir -p "$HOME/.local/state/omarchy/mode.json.tmp"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "1"
[[ $ERR == *"could not write"* ]] || fail "$T" "stderr missing 'could not write': $ERR"
expect_eq "$T" "dnd unchanged" "$(<"$S/dnd")" "off"
[[ ! -e $S/setdnd.log ]] || fail "$T" "setdnd.log exists after failed state write"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file exists after failed state write"

reset_world
mkdir -p "$tmp_dir/bad-flock"
cat >"$tmp_dir/bad-flock/flock" <<'EOF'
#!/bin/bash
exit 1
EOF
chmod +x "$tmp_dir/bad-flock/flock"
saved_path=$PATH
export PATH="$tmp_dir/bad-flock:$PATH"
run_mode focus
export PATH="$saved_path"
expect_eq "$T" "flock failure exit code" "$RC" "1"
expect_eq "$T" "flock failure stderr" "$ERR" "omarchy-mode: could not lock $HOME/.local/state/omarchy"
expect_eq "$T" "flock failure dnd" "$(<"$S/dnd")" "off"
pass "$T"

# 24. off keeps an entry whose restore write failed
reset_world
T="off keeps an entry whose restore write failed"
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
touch "$S/setdnd-fail"
run_mode off
expect_eq "$T" "first off exit code" "$RC" "1"
[[ $ERR == *"could not restore dnd"* ]] || fail "$T" "stderr missing 'could not restore dnd': $ERR"
expect_eq "$T" "state dnd" "$(jq -c .settings.dnd "$STATE_FILE")" '{"prior":"off","applied":"on"}'
expect_eq "$T" "dnd still on" "$(<"$S/dnd")" "on"
rm -f "$S/setdnd-fail"
run_mode off
expect_eq "$T" "second off exit code" "$RC" "0"
expect_eq "$T" "dnd after second off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after second off"
pass "$T"

# 25. a switch does not take over a setting the old mode could not release
reset_world
T="a switch does not take over a setting the old mode could not release"
write_user_preset quiet $'dnd=off\n'
run_mode focus
expect_eq "$T" "focus exit code" "$RC" "0"
touch "$S/setdnd-fail"
run_mode quiet
expect_eq "$T" "quiet exit code" "$RC" "1"
[[ $ERR == *"dnd is still held by the previous mode, skipping"* ]] ||
  fail "$T" "stderr missing held message: $ERR"
expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "quiet"
expect_eq "$T" "state settings" "$(jq -c .settings "$STATE_FILE")" '{"dnd":{"prior":"off","applied":"on"}}'
expect_eq "$T" "dnd still on" "$(<"$S/dnd")" "on"
expect_eq "$T" "setdnd.log" "$(<"$S/setdnd.log")" $'on\noff'
rm -f "$S/setdnd-fail"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
expect_eq "$T" "dnd after off" "$(<"$S/dnd")" "off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
pass "$T"

# 26. a write that changed nothing keeps its entry
reset_world
T="a write that changed nothing keeps its entry"
if (( EUID == 0 )); then
  skip "$T"
else
  run_mode present
  expect_eq "$T" "present exit code" "$RC" "0"
  expect_eq "$T" "dnd after present" "$(<"$S/dnd")" "on"
  [[ -f $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file missing after present"
  [[ -f $BAR_FLAG ]] || fail "$T" "bar flag missing after present"
  chmod 555 "$HOME/.local/state/omarchy/indicators"
  run_mode off
  chmod 755 "$HOME/.local/state/omarchy/indicators"
  expect_eq "$T" "first off exit code" "$RC" "1"
  [[ $ERR == *"could not restore stay-awake"* ]] ||
    fail "$T" "stderr missing 'could not restore stay-awake': $ERR"
  expect_eq "$T" "state settings" "$(jq -c .settings "$STATE_FILE")" '{"stay-awake":{"prior":"off","applied":"on"}}'
  expect_eq "$T" "dnd after first off" "$(<"$S/dnd")" "off"
  [[ ! -e $BAR_FLAG ]] || fail "$T" "bar flag still exists after first off"
  [[ -f $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file missing after first off"
  run_mode off
  expect_eq "$T" "second off exit code" "$RC" "0"
  [[ ! -e $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file still exists after second off"
  [[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after second off"
  pass "$T"
fi

# 27. a set that changed nothing is reported
reset_world
T="a set that changed nothing is reported"
if (( EUID == 0 )); then
  skip "$T"
else
  mkdir -p "$HOME/.local/state/omarchy/indicators"
  chmod 555 "$HOME/.local/state/omarchy/indicators"
  write_user_preset awake $'stay-awake=on\n'
  run_mode awake
  chmod 755 "$HOME/.local/state/omarchy/indicators"
  expect_eq "$T" "awake exit code" "$RC" "1"
  [[ $ERR == *"could not set stay-awake"* ]] ||
    fail "$T" "stderr missing 'could not set stay-awake': $ERR"
  expect_eq "$T" "state mode" "$(jq -r .mode "$STATE_FILE")" "awake"
  [[ ! -e $STAY_AWAKE_FILE ]] || fail "$T" "stay-awake file exists after failed set"
  run_mode off
  expect_eq "$T" "off exit code" "$RC" "0"
  [[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
  pass "$T"
fi

# 28. leaving a mode restores automatic animations without the permanent toggle
reset_world
T="leaving a mode restores automatic animations without the permanent toggle"
cpu_session
write_user_preset lively $'animations=on\n'
run_mode lively
expect_eq "$T" "lively exit code" "$RC" "0"
expect_eq "$T" "state animations" "$(jq -c '.settings.animations | {prior, applied}' "$STATE_FILE")" '{"prior":"default","applied":"on"}'
[[ -f $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag missing after lively"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag exists after lively"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
[[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag still exists after off"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
gpu_session
pass "$T"

# 29. turning animations off from the automatic state is undone exactly
reset_world
T="turning animations off from the automatic state is undone exactly"
cpu_session
run_mode travel
expect_eq "$T" "travel exit code" "$RC" "0"
expect_eq "$T" "state animations" "$(jq -c '.settings.animations | {prior, applied}' "$STATE_FILE")" '{"prior":"default","applied":"off"}'
[[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag exists after travel"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag exists after travel"
run_mode status
expect_eq "$T" "status exit code" "$RC" "0"
printf '%s\n' "$OUT" | grep -Fxq "animations=off (was default)" ||
  fail "$T" "status missing 'animations=off (was default)': $OUT"
run_mode off
expect_eq "$T" "off exit code" "$RC" "0"
[[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag still exists after off"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after off"
touch "$S/hypr-animations-on"
write_user_preset still $'animations=off\n'
run_mode still
expect_eq "$T" "still exit code" "$RC" "0"
[[ -f $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag missing after still"
run_mode off
expect_eq "$T" "still off exit code" "$RC" "0"
[[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag exists after still off"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after still off"
[[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after still off"
write_user_preset bad $'animations=default\n'
run_mode bad
expect_eq "$T" "bad exit code" "$RC" "2"
[[ $ERR == *"default is not a value for animations"* ]] ||
  fail "$T" "stderr missing 'default is not a value for animations': $ERR"
gpu_session
pass "$T"

# 30. a restore that stopped half-way is finished by the next off
reset_world
T="a restore that stopped half-way is finished by the next off"
if (( EUID == 0 )); then
  skip "$T"
else
  omarchy-toggle animations-without-gpu on
  write_user_preset still $'animations=off\n'
  run_mode still
  expect_eq "$T" "still exit code" "$RC" "0"
  expect_eq "$T" "state animations after still" "$(jq -c '.settings.animations | {prior, applied}' "$STATE_FILE")" '{"prior":"on-without-gpu","applied":"off"}'
  [[ -f $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag missing after still"
  [[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag exists after still"
  chmod 555 "$HOME/.local/state/omarchy/toggles"
  run_mode off
  chmod 755 "$HOME/.local/state/omarchy/toggles"
  expect_eq "$T" "first off exit code" "$RC" "1"
  [[ $ERR == *"could not restore animations"* ]] ||
    fail "$T" "stderr missing 'could not restore animations': $ERR"
  expect_eq "$T" "state animations after first off" "$(jq -c '.settings.animations | {prior, applied}' "$STATE_FILE")" '{"prior":"on-without-gpu","applied":"on"}'
  [[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag still exists after first off"
  [[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag exists after first off"
  run_mode off
  expect_eq "$T" "second off exit code" "$RC" "0"
  [[ -f $WITHOUT_GPU_FLAG ]] || fail "$T" "without-gpu flag missing after second off"
  [[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "no-animations flag exists after second off"
  [[ ! -e $STATE_FILE ]] || fail "$T" "state file still exists after second off"
  pass "$T"
fi

# 31. a mode puts both animation flag files back as they were
T="a mode puts both animation flag files back as they were"
reset_world
omarchy-toggle animations-without-gpu on
write_user_preset still $'animations=off\n'
run_mode still
expect_eq "$T" "case 1 still exit code" "$RC" "0"
run_mode off
expect_eq "$T" "case 1 off exit code" "$RC" "0"
[[ -f $WITHOUT_GPU_FLAG ]] || fail "$T" "case 1 without-gpu flag missing after off"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "case 1 no-animations flag exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "case 1 state file still exists after off"

reset_world
cpu_session
omarchy-hyprland-toggle no-animations on >/dev/null
omarchy-toggle animations-without-gpu on
write_user_preset lively $'animations=on\n'
run_mode lively
expect_eq "$T" "case 2 lively exit code" "$RC" "0"
expect_eq "$T" "case 2 state animations" "$(jq -c '.settings.animations | {prior, applied}' "$STATE_FILE")" '{"prior":"off-without-gpu","applied":"on"}'
run_mode off
expect_eq "$T" "case 2 off exit code" "$RC" "0"
[[ -f $NO_ANIM_FLAG ]] || fail "$T" "case 2 no-animations flag missing after off"
[[ -f $WITHOUT_GPU_FLAG ]] || fail "$T" "case 2 without-gpu flag missing after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "case 2 state file still exists after off"
gpu_session

reset_world
omarchy-hyprland-toggle no-animations on >/dev/null
write_user_preset lively $'animations=on\n'
run_mode lively
expect_eq "$T" "case 3 lively exit code" "$RC" "0"
[[ ! -e $NO_ANIM_FLAG ]] || fail "$T" "case 3 no-animations flag exists after lively"
run_mode off
expect_eq "$T" "case 3 off exit code" "$RC" "0"
[[ -f $NO_ANIM_FLAG ]] || fail "$T" "case 3 no-animations flag missing after off"
[[ ! -e $WITHOUT_GPU_FLAG ]] || fail "$T" "case 3 without-gpu flag exists after off"
[[ ! -e $STATE_FILE ]] || fail "$T" "case 3 state file still exists after off"
pass "$T"

# A persistent animation choice made during a no-op mode survives leaving it.
reset_world
cpu_session
run_mode travel
expect_eq "manual animation choice" "travel exit code" "$RC" "0"
omarchy-toggle-animations off >/dev/null
run_mode off
expect_eq "manual animation choice" "off exit code" "$RC" "0"
[[ -f $NO_ANIM_FLAG ]] || fail "manual animation choice survives leaving the mode"
pass "manual animation choice survives leaving a no-op mode"

# Temporary profiles never replace either saved power-source preference.
reset_world
mkdir -p "$HOME/.local/state/omarchy/powerprofiles"
printf 'performance\n' >"$HOME/.local/state/omarchy/powerprofiles/ac"
printf 'balanced\n' >"$HOME/.local/state/omarchy/powerprofiles/battery"
run_mode travel
expect_eq "temporary power profile" "travel exit code" "$RC" "0"
printf 'balanced\n' >"$S/pp"
run_mode off
expect_eq "temporary power profile" "off exit code" "$RC" "0"
expect_eq "temporary power profile" "saved ac" "$(<"$HOME/.local/state/omarchy/powerprofiles/ac")" "performance"
expect_eq "temporary power profile" "saved battery" "$(<"$HOME/.local/state/omarchy/powerprofiles/battery")" "balanced"
pass "power-source preferences survive a mode and unplugging"

# Killing a later setting must not turn a mode's completed write into a user edit.
reset_world
touch "$S/hypr-animations-on" "$S/kill-on-setdnd"
write_user_preset cut-flags $'animations=off\ndnd=on\n'
setsid -w "$ROOT/bin/omarchy-mode" cut-flags >/dev/null 2>&1 || true
[[ -f $NO_ANIM_FLAG ]] || fail "interrupted mode had applied animations"
rm "$S/kill-on-setdnd"
run_mode off
expect_eq "interrupted animation apply" "off exit code" "$RC" "0"
[[ ! -e $NO_ANIM_FLAG ]] || fail "interrupted mode restores animation flags"
pass "an interruption in a later setting keeps animation restoration recoverable"
