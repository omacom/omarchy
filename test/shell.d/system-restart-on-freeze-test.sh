#!/bin/bash
#
# omarchy-system-restart-on-freeze writes a sysctl.d drop-in that turns a kernel
# soft lockup into a panic and a panic into a restart, applies it at once, and
# removes it again. sudo and sysctl are stubbed; the drop-in is real.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
mkdir -p "$tmp_dir/bin"
cat >"$tmp_dir/bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$tmp_dir/bin/sysctl" <<'STUB'
#!/bin/bash
echo "sysctl $*" >>"${CALLS:?}"
[[ $1 == -n ]] && echo 0
exit 0
STUB
chmod +x "$tmp_dir/bin"/*

freeze() {
  PATH="$tmp_dir/bin:$ROOT/bin:$PATH" CALLS="$tmp_dir/calls" OMARCHY_SYSCTL_DIR="$tmp_dir/sysctl.d" \
    "$ROOT/bin/omarchy-system-restart-on-freeze" "$@"
}
conf="$tmp_dir/sysctl.d/90-omarchy-restart-on-freeze.conf"

[[ $(freeze status) == Off* ]] || fail "off by default"
freeze on >/dev/null
grep -qx 'kernel.softlockup_panic = 1' "$conf" && grep -qx 'kernel.panic = 10' "$conf" ||
  fail "on writes the lockup and panic settings" "$(cat "$conf" 2>/dev/null)"
grep -q "sysctl -q -p $conf" "$tmp_dir/calls" || fail "on applies the settings now, not only after a reboot"
[[ $(freeze status) == On* ]] || fail "status reads on"
pass "on makes a frozen kernel restart the computer, from now on"

rm -f "$tmp_dir/calls"
freeze off >/dev/null
[[ ! -e $conf ]] || fail "off removes the drop-in"
grep -q 'sysctl -q -w kernel.softlockup_panic=0 kernel.panic=0' "$tmp_dir/calls" || fail "off restores the kernel's defaults now"
rm -f "$tmp_dir/calls"
freeze off >/dev/null
[[ ! -e $tmp_dir/calls ]] || fail "off again changes nothing"
pass "off puts the kernel's defaults back"
