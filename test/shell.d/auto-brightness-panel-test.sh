#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell unavailable; skipping the automatic brightness panel lifecycle"
  exit 0
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/config" "$work/bin" "$work/home"
mkdir -m 700 "$work/runtime"
cp "$SHELL_TEST_DIR/fixtures/auto-brightness/shell.qml" "$work/config/shell.qml"
ln -s "$ROOT/shell/plugins/panels/monitor" "$work/config/monitor"
printf 'false\n' >"$work/enabled"
printf 'true\n' >"$work/supported"

cat >"$work/bin/omarchy-brightness-auto" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >>"$WORK/calls"
case "$1" in
status)
  read -r supported <"$WORK/supported"
  read -r enabled <"$WORK/enabled"
  printf '{"supported":%s,"enabled":%s,"active":%s}\n' "$supported" "$enabled" "$enabled"
  ;;
on) printf 'true\n' >"$WORK/enabled" ;;
off) printf 'false\n' >"$WORK/enabled" ;;
esac
SH
printf '#!/bin/bash\nprintf "false\\n" >"$WORK/supported"\n' >"$work/bin/unplug-sensor"
chmod +x "$work/bin"/*

env -u WAYLAND_DISPLAY -u DISPLAY WORK="$work" PATH="$work/bin:$PATH" HOME="$work/home" XDG_RUNTIME_DIR="$work/runtime" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_STYLE_OVERRIDE= QT_QUICK_BACKEND=software \
  timeout 15 quickshell -p "$work/config" --no-color >"$work/log" 2>&1 || true
grep -q 'AUTO_BRIGHTNESS_PASS' "$work/log" || {
  cat "$work/log" >&2
  fail "the Display panel follows and switches automatic brightness"
}
[[ $(head -n 1 "$work/calls") == "status" && $(grep -Fxc on "$work/calls") == 1 && $(grep -Fxc off "$work/calls") == 1 ]] ||
  fail "a second click while the switch is busy does nothing" "$(cat "$work/calls")"
pass "the Display panel follows and switches automatic brightness"
