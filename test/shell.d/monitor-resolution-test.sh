#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
test_bin="$test_dir/bin"
log_file="$test_dir/calls.log"
monitors_file="$test_dir/monitors.json"
next_monitors_file="$test_dir/next-monitors.json"
mkdir -p "$test_bin"

cleanup() {
  rm -rf "$test_dir"
}
trap cleanup EXIT

cat >"$test_bin/hyprctl" <<'EOF'
#!/bin/bash
if [[ $1 == "monitors" && $2 == "-j" ]]; then
  cat "$FAKE_MONITORS"
  exit 0
fi
if [[ $1 == "eval" ]]; then
  echo "eval:$2" >>"$CALL_LOG"
  if [[ ${FAIL_APPLY:-0} == "1" ]]; then
    exit 1
  fi
  if [[ -n ${APPLY_NEXT_MONITORS:-} && -f $APPLY_NEXT_MONITORS ]]; then
    cp "$APPLY_NEXT_MONITORS" "$FAKE_MONITORS"
  fi
  echo "ok"
  exit 0
fi
exit 1
EOF

cat >"$test_bin/omarchy-hyprland-monitor-layout" <<'EOF'
#!/bin/bash
echo "layout:$*" >>"$CALL_LOG"
if [[ ${FAIL_APPLY:-0} == "1" ]]; then
  exit 1
fi
if [[ -n ${APPLY_NEXT_MONITORS:-} && -f $APPLY_NEXT_MONITORS ]]; then
  cp "$APPLY_NEXT_MONITORS" "$FAKE_MONITORS"
fi
EOF

cat >"$test_bin/omarchy-hyprland-monitor-persist" <<'EOF'
#!/bin/bash
echo "persist:$*" >>"$CALL_LOG"
EOF

chmod +x "$test_bin"/*

initial_json='[
  {
    "name": "HDMI-A-4",
    "focused": true,
    "width": 2560,
    "height": 1080,
    "refreshRate": 75.0,
    "scale": 1,
    "availableModes": ["2560x1080@75.00Hz", "2560x1440@59.95Hz"]
  }
]'

switched_json='[
  {
    "name": "HDMI-A-4",
    "focused": true,
    "width": 2560,
    "height": 1440,
    "refreshRate": 59.95,
    "scale": 1,
    "availableModes": ["2560x1080@75.00Hz", "2560x1440@59.95Hz"]
  }
]'

# 1. Applies mode first and persists only after it becomes active
printf '%s\n' "$initial_json" >"$monitors_file"
printf '%s\n' "$switched_json" >"$next_monitors_file"
: >"$log_file"
if FAKE_MONITORS="$monitors_file" APPLY_NEXT_MONITORS="$next_monitors_file" \
  CALL_LOG="$log_file" OMARCHY_MONITOR_MODE_ATTEMPTS=3 OMARCHY_MONITOR_MODE_INTERVAL=0 \
  PATH="$test_bin:$PATH" \
  bash "$ROOT/bin/omarchy-hyprland-monitor-resolution" --monitor HDMI-A-4 2560x1440@59.95; then
  calls=$(cat "$log_file")
  [[ $(sed -n '1p' "$log_file") == eval:* ]] || fail "applies mode before persisting" "got: $calls"
  [[ $(sed -n '2p' "$log_file") == "persist:HDMI-A-4 1 2560x1440@59.95" ]] || fail "persists confirmed mode" "got: $calls"
else
  fail "persists confirmed mode" "expected exit 0"
fi

# 2. Does not persist when apply fails
printf '%s\n' "$initial_json" >"$monitors_file"
: >"$log_file"
if FAKE_MONITORS="$monitors_file" FAIL_APPLY=1 \
  CALL_LOG="$log_file" OMARCHY_MONITOR_MODE_ATTEMPTS=2 OMARCHY_MONITOR_MODE_INTERVAL=0 \
  PATH="$test_bin:$PATH" \
  bash "$ROOT/bin/omarchy-hyprland-monitor-resolution" --monitor HDMI-A-4 2560x1440@59.95 2>/dev/null; then
  fail "fails when apply fails" "expected non-zero exit"
else
  grep -q '^persist:' "$log_file" && fail "does not persist when apply fails" "got: $(cat "$log_file")"
fi

# 3. Does not persist when monitor stays on old mode (failed atomic commit)
printf '%s\n' "$initial_json" >"$monitors_file"
: >"$log_file"
if FAKE_MONITORS="$monitors_file" \
  CALL_LOG="$log_file" OMARCHY_MONITOR_MODE_ATTEMPTS=2 OMARCHY_MONITOR_MODE_INTERVAL=0 \
  PATH="$test_bin:$PATH" \
  bash "$ROOT/bin/omarchy-hyprland-monitor-resolution" --monitor HDMI-A-4 2560x1440@59.95 2>/dev/null; then
  fail "fails when mode never activates" "expected non-zero exit"
else
  grep -q '^persist:' "$log_file" && fail "does not persist unconfirmed mode" "got: $(cat "$log_file")"
fi

echo "monitor-resolution-test: all passed"
