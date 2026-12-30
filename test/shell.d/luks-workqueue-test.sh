#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command cryptsetup
require_command python3

/usr/bin/python3 -B -m unittest discover -s "$ROOT/test/shell.d" -p "test_luks_workqueue.py" -v ||
  fail "luks_workqueue unit tests failed"
pass "luks_workqueue persists dm-crypt workqueue bypass flags cleanly"

# Verify migration sudo-authorization policy under an unprivileged account.
mig_tmp=$(mktemp -d)
trap 'rm -rf "$mig_tmp"' EXIT

stub_bin="$mig_tmp/bin"
fake_omarchy="$mig_tmp/omarchy"
mkdir -p "$stub_bin" "$fake_omarchy/install/helpers"
chmod 755 "$mig_tmp" "$stub_bin" "$fake_omarchy" "$fake_omarchy/install" "$fake_omarchy/install/helpers"

cat >"$stub_bin/id" <<'EOF'
#!/bin/bash
echo "wheel users"
EOF
cat >"$stub_bin/systemd-detect-virt" <<'EOF'
#!/bin/bash
if [[ ${1:-} == "--chroot" ]]; then
  exit 1
fi
echo "none"
EOF
cat >"$stub_bin/sudo" <<'EOF'
#!/bin/bash
exit 1
EOF
cat >"$stub_bin/omarchy-state" <<'EOF'
#!/bin/bash
exit 0
EOF
cat >"$fake_omarchy/install/helpers/luks_workqueue.py" <<'EOF'
import sys
if sys.argv[1:] == ["--eligible"]:
    print("/dev/mapper/root")
EOF
chmod 755 "$stub_bin"/* "$fake_omarchy/install/helpers/luks_workqueue.py"

run_migration_unpriv() {
  local update_logged=$1
  if (( EUID == 0 )); then
    su -s /bin/bash nobody -c "env -i PATH=\"$stub_bin:/usr/bin:/bin\" OMARCHY_PATH=\"$fake_omarchy\" OMARCHY_UPDATE_LOGGED=\"$update_logged\" bash -euo pipefail \"$ROOT/migrations/1798080259.sh\""
  else
    env -i PATH="$stub_bin:/usr/bin:/bin" OMARCHY_PATH="$fake_omarchy" OMARCHY_UPDATE_LOGGED="$update_logged" \
      bash -euo pipefail "$ROOT/migrations/1798080259.sh"
  fi
}

rc=0
out=$(run_migration_unpriv "" 2>&1) || rc=$?
if (( rc == 75 )) && [[ $out == *"Waiting for sudo authorization"* ]]; then
  pass "migration defers with exit 75 outside omarchy update when sudo is not cached"
else
  fail "migration defers with exit 75 outside omarchy update when sudo is not cached" "rc=$rc out=$out"
fi

rc=0
out=$(run_migration_unpriv "1" 2>&1) || rc=$?
if (( rc == 0 )) && [[ $out == *"Skipping dm-crypt workqueue update"* ]]; then
  pass "migration skips cleanly during omarchy update when sudo cannot cache tickets"
else
  fail "migration skips cleanly during omarchy update when sudo cannot cache tickets" "rc=$rc out=$out"
fi
