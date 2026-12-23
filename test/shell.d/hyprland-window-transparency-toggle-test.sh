#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

tmpdir=$(mktemp -d)
cleanup() {
  rm -rf "$tmpdir"
}
trap cleanup EXIT

stub_dir="$tmpdir/bin"
mkdir -p "$stub_dir"

cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$STUB_LOG"
case "$1" in
  activewindow)
    if [[ -n ${STUB_ACTIVEWINDOW+x} ]]; then
      printf '%s\n' "$STUB_ACTIVEWINDOW"
    else
      printf '%s\n' '{"address":"0xabc123"}'
    fi
    ;;
  getprop)
    case "$3" in
      opacity) printf '%s\n' "${STUB_OPACITY:-1}" ;;
      opacity_inactive) printf '%s\n' "${STUB_OPACITY_INACTIVE:-1}" ;;
      opaque) printf '%s\n' "${STUB_OPAQUE:-false}" ;;
    esac
    ;;
  dispatch)
    ;;
esac
EOF
chmod +x "$stub_dir/hyprctl"

run_toggle() {
  : >"$tmpdir/hyprctl.log"
  STUB_LOG="$tmpdir/hyprctl.log" PATH="$stub_dir:$ROOT/bin:$PATH" omarchy-hyprland-window-transparency-toggle
}

# No active window: exits without dispatching.
STUB_ACTIVEWINDOW='{}' run_toggle
! grep -q '^dispatch ' "$tmpdir/hyprctl.log" || fail "no active window does not dispatch"
pass "no active window does not dispatch"

# Fully opaque window (1.000000 with whitespace) opts into transparency in one press.
STUB_OPACITY=' 1.000000 ' STUB_OPACITY_INACTIVE='1.0 ' run_toggle
grep -qx 'dispatch hl.dsp.window.tag({ window = "address:0xabc123", tag = "+transparent" })' "$tmpdir/hyprctl.log" || fail "1.000000 opacity adds transparent tag"
grep -qx 'dispatch hl.dsp.window.set_prop({ window = "address:0xabc123", prop = "opaque", value = "false" })' "$tmpdir/hyprctl.log" || fail "1.000000 opacity clears opaque prop"
! grep -q '^getprop address:0xabc123 opaque$' "$tmpdir/hyprctl.log" || fail "opt-in path skips redundant opaque query"
pass "full opacity opts window in on first press"

# Transparent window with opaque=false becomes opaque.
STUB_OPACITY='0.985' STUB_OPACITY_INACTIVE='0.96' STUB_OPAQUE='false' run_toggle
grep -qx 'dispatch hl.dsp.window.set_prop({ window = "address:0xabc123", prop = "opaque", value = "true" })' "$tmpdir/hyprctl.log" || fail "opaque=false flips to true"
pass "opaque=false flips to true"

# Transparent window with opaque=true becomes transparent.
STUB_OPACITY='0.985' STUB_OPACITY_INACTIVE='0.96' STUB_OPAQUE='true' run_toggle
grep -qx 'dispatch hl.dsp.window.set_prop({ window = "address:0xabc123", prop = "opaque", value = "false" })' "$tmpdir/hyprctl.log" || fail "opaque=true flips to false"
pass "opaque=true flips to false"

# Transparent window with opaque=1 becomes transparent.
STUB_OPACITY='0.985' STUB_OPACITY_INACTIVE='0.96' STUB_OPAQUE='1' run_toggle
grep -qx 'dispatch hl.dsp.window.set_prop({ window = "address:0xabc123", prop = "opaque", value = "false" })' "$tmpdir/hyprctl.log" || fail "opaque=1 flips to false"
pass "opaque=1 flips to false"
