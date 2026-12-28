#!/bin/bash

set -euo pipefail

# Omarchy ships a modprobe drop-in that refuses the vxlan module while the
# public FDB-flush UAF (#10833) has no Arch kernel release carrying the fix.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

conf="$ROOT/etc/modprobe.d/omarchy-vxlan-blacklist.conf"
[[ -f $conf ]] || fail "omarchy-vxlan-blacklist.conf is packaged under etc/modprobe.d"

grep -Eq '^[[:space:]]*blacklist[[:space:]]+vxlan[[:space:]]*$' "$conf" ||
  fail "drop-in blacklists vxlan" "$(cat "$conf")"

grep -Eq '^[[:space:]]*install[[:space:]]+vxlan[[:space:]]+/bin/true[[:space:]]*$' "$conf" ||
  fail "drop-in installs vxlan as /bin/true so explicit modprobe also fails" "$(cat "$conf")"

pass "modprobe drop-in blacklists vxlan"

migration="$ROOT/migrations/1789400100.sh"
[[ -f $migration ]] || fail "a migration installs the vxlan blacklist on existing installs"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
stub_bin="$test_dir/bin"
mkdir -p "$stub_bin" "$test_dir/modprobe.d"
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$stub_bin/omarchy-state" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"${STATE_CALLS:?}"
STUB
chmod +x "$stub_bin"/*

conf_out="$test_dir/modprobe.d/omarchy-vxlan-blacklist.conf"
state_calls="$test_dir/state-calls"
: >"$state_calls"

OMARCHY_VXLAN_BLACKLIST_CONF="$conf_out" OMARCHY_VXLAN_SYSFS="$test_dir/missing-vxlan" \
  STATE_CALLS="$state_calls" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash -euo pipefail "$migration" >/dev/null

cmp -s "$conf" "$conf_out" || fail "migration writes the packaged vxlan blacklist" "$(cat "$conf_out")"
[[ ! -s $state_calls ]] || fail "an unloaded vxlan module does not request a reboot" "$(cat "$state_calls")"

before=$(cat "$conf_out")
mkdir -p "$test_dir/vxlan-loaded"
: >"$state_calls"
OMARCHY_VXLAN_BLACKLIST_CONF="$conf_out" OMARCHY_VXLAN_SYSFS="$test_dir/vxlan-loaded" \
  STATE_CALLS="$state_calls" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash -euo pipefail "$migration" >/dev/null
[[ $(cat "$conf_out") == "$before" ]] || fail "a second migration run leaves the blacklist unchanged"
grep -qx 'set reboot-required' "$state_calls" ||
  fail "a loaded vxlan module requests a reboot" "$(cat "$state_calls")"

pass "migration installs the vxlan blacklist and flags a loaded module for reboot"
