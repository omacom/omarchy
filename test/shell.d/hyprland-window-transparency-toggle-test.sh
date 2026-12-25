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
pass "full opacity opts window in on first press"

# Otherwise the compositor flips opaque itself, with no read that could go stale.
STUB_OPACITY='0.985' STUB_OPACITY_INACTIVE='0.96' run_toggle
grep -qx 'dispatch hl.dsp.window.set_prop({ window = "address:0xabc123", prop = "opaque", value = "toggle" })' "$tmpdir/hyprctl.log" || fail "a transparent window toggles opaque"
pass "a transparent window toggles opaque"
