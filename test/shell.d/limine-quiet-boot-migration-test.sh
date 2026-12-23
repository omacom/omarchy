#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Fake sudo so the migration runs directly against temp files without elevation.
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/sudo" <<'EOF'
#!/bin/bash
exec "$@"
EOF
chmod +x "$test_tmp/bin/sudo"

run_migration() {
  local conf="$1"
  PATH="$test_tmp/bin:$PATH" OMARCHY_LIMINE_CONF="$conf" bash "$ROOT/migrations/1791898365.sh"
}

# Single-boot config without timeout or quiet gets timeout: 1 and quiet: yes.
conf="$test_tmp/single.conf"
cat >"$conf" <<'EOF'
default_entry: 2
/+Omarchy
  //linux-omarchy
  protocol: efi
  path: boot():/EFI/Linux/omarchy_linux-omarchy.efi
EOF
run_migration "$conf" >/dev/null
grep -q '^timeout: 1$' "$conf" && grep -q '^quiet: yes$' "$conf" ||
  fail "single-boot config gets timeout: 1 and quiet: yes"
pass "single-boot config gets timeout: 1 and quiet: yes"

# Running the migration twice is idempotent.
before=$(cat "$conf")
run_migration "$conf" >/dev/null
[[ $(cat "$conf") == "$before" ]] || fail "running the migration twice changes nothing"
pass "migration is idempotent on single-boot config"

# Dual-boot config with Windows entry is left untouched.
conf="$test_tmp/dual-windows.conf"
cat >"$conf" <<'EOF'
default_entry: 2
/+Omarchy
  //linux-omarchy
  protocol: efi
  path: boot():/EFI/Linux/omarchy_linux-omarchy.efi
/Windows
  protocol: efi
  path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
EOF
before=$(cat "$conf")
run_migration "$conf" >/dev/null
[[ $(cat "$conf") == "$before" ]] || fail "dual-boot config with Windows is left unchanged"
pass "dual-boot config with Windows is left unchanged"

# Dual-boot config with another Linux distro entry is left untouched.
conf="$test_tmp/dual-linux.conf"
cat >"$conf" <<'EOF'
/+Omarchy
  //linux-omarchy
  protocol: efi
/+Other Linux
  //linux
  protocol: efi
EOF
before=$(cat "$conf")
run_migration "$conf" >/dev/null
[[ $(cat "$conf") == "$before" ]] || fail "dual-boot config with another OS entry is left unchanged"
pass "dual-boot config with another OS entry is left unchanged"

# Custom active timeout preserves timeout and does not add quiet: yes.
conf="$test_tmp/custom-timeout.conf"
cat >"$conf" <<'EOF'
timeout: 5
default_entry: 2
/+Omarchy
  //linux-omarchy
  protocol: efi
EOF
run_migration "$conf" >/dev/null
grep -q '^timeout: 5$' "$conf" && ! grep -q '^quiet:' "$conf" ||
  fail "custom timeout is preserved without adding quiet: yes"
pass "custom timeout is preserved without adding quiet: yes"

# Commented #quiet: line is respected.
conf="$test_tmp/commented-quiet.conf"
cat >"$conf" <<'EOF'
#timeout: 5
#quiet: no
/+Omarchy
  //linux-omarchy
  protocol: efi
EOF
run_migration "$conf" >/dev/null
grep -q '^timeout: 1$' "$conf" && ! grep -q '^quiet: yes$' "$conf" ||
  fail "commented quiet line is not overridden with quiet: yes"
pass "commented quiet line is not overridden with quiet: yes"
