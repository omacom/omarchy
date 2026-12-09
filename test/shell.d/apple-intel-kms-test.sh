#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

script="$ROOT/install/hardware/apple/fix-intel-kms.sh"
[[ -f $script ]] || fail "apple intel kms install script exists"
grep -Fq 'MODULES+=(i915)' "$script" || fail "apple intel kms loads i915 early"
grep -Fq 'fix-intel-kms.sh' "$ROOT/install/hardware/all.sh" ||
  fail "hardware install runs apple intel kms"
pass "apple intel early KMS install is wired"

migration="$ROOT/migrations/1790599768.sh"
[[ -f $migration ]] || fail "migration enables apple intel kms on existing installs"

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
export FIXTURE="$fixture"
export PATH="$fixture/bin:$PATH"
mkdir -p "$fixture/bin" "$fixture/repo/bin" "$fixture/repo/migrations"

# Redirect only system paths; the migration runner and migration logic stay real.
sed -e "s|/etc/|$fixture/etc/|g" \
  -e "s|/var/lib/omarchy/|$fixture/var/lib/omarchy/|g" \
  "$migration" > "$fixture/repo/migrations/1790599768.sh"
sed -e "s|/etc/|$fixture/etc/|g" \
  "$script" > "$fixture/install.sh"
helper="$fixture/repo/bin/omarchy-hw-apple-intel-only-graphics"
sed "s|/sys/class/dmi/id/sys_vendor|$fixture/sys_vendor|g" \
  "$ROOT/bin/omarchy-hw-apple-intel-only-graphics" > "$helper"
chmod +x "$helper"

cat > "$fixture/bin/sudo" <<'STUB'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$*" >> "$FIXTURE/privileged.log"
"$@"
STUB
cat > "$fixture/bin/lspci" <<'STUB'
#!/bin/bash
[[ ! -f $FIXTURE/pci_failed ]] || exit 1
[[ $* == "-Dn" ]] || exit 2
cat "$FIXTURE/pci_numeric"
STUB
cat > "$fixture/bin/limine-mkinitcpio" <<'STUB'
#!/bin/bash
printf 'rebuild\n' >> "$FIXTURE/rebuild.log"
[[ ! -f $FIXTURE/fail_rebuild ]]
STUB
cat > "$fixture/bin/omarchy-cmd-present" <<'STUB'
#!/bin/bash
[[ ! -f $FIXTURE/command_missing ]]
STUB
cat > "$fixture/bin/omarchy-notification-dismiss" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$fixture/bin/"*

machine_marker="$fixture/var/lib/omarchy/migrations/1790599768"
user_marker="$fixture/state/1790599768.sh"
mkinit_dropin="$fixture/etc/mkinitcpio.conf.d/apple-intel-kms.conf"
limine_dropin="$fixture/etc/limine-entry-tool.d/apple-intel-edp.conf"

reset_fixture() {
  rm -rf "$fixture/etc" "$fixture/var" "$fixture/state"
  rm -f "$fixture/privileged.log" "$fixture/rebuild.log" "$fixture/fail_rebuild" "$fixture/command_missing"
  rm -f "$fixture/pci_failed"
  printf 'Apple Inc.\n' > "$fixture/sys_vendor"
  printf '0000:00:02.0 0300: 8086:0d26 (rev 0a)\n0000:00:1b.0 0403: 8086:8c20\n' > "$fixture/pci_numeric"
}

run_migrate() {
  HOME="$fixture/home" OMARCHY_PATH="$fixture/repo" OMARCHY_MIGRATION_STATE="$fixture/state" \
    bash "$ROOT/bin/omarchy-migrate" > "$fixture/migrate.log" 2>&1
}

assert_rebuilds() {
  local count
  count=$(wc -l < "$fixture/rebuild.log")
  (( count == $1 )) || fail "$2" "$(cat "$fixture/migrate.log")"
  pass "$2"
}

reset_fixture
touch "$fixture/fail_rebuild"
if run_migrate; then
  fail "failed rebuild keeps migration pending"
fi
[[ -f $mkinit_dropin && ! -e $limine_dropin ]] || fail "failed rebuild leaves only the i915 drop-in"
[[ ! -e $machine_marker && ! -e $user_marker ]] || fail "failed rebuild leaves both completion markers absent"
assert_rebuilds 1 "first migration attempts rebuild and fails"
rm "$fixture/fail_rebuild"
run_migrate
assert_rebuilds 2 "retry rebuilds with the i915 drop-in already present"
[[ -f $machine_marker && -f $user_marker ]] || fail "successful retry creates both completion markers"
pass "successful retry creates both completion markers"
run_migrate
assert_rebuilds 2 "completed migration skips rebuilding"
rm "$user_marker"
run_migrate
assert_rebuilds 2 "machine success marker skips rebuilding for another user"

reset_fixture
run_migrate
rm "$user_marker" "$mkinit_dropin"
touch "$fixture/fail_rebuild"
if run_migrate; then
  fail "recreating $mkinit_dropin requires a successful rebuild"
fi
[[ -f $mkinit_dropin && ! -e $limine_dropin ]] || fail "only the i915 drop-in is recreated before rebuilding"
[[ ! -e $machine_marker && ! -e $user_marker ]] || fail "recreated drop-in invalidates completion markers"
assert_rebuilds 2 "recreated drop-in triggers rebuild despite previous success"
rm "$fixture/fail_rebuild"
run_migrate
assert_rebuilds 3 "failed rebuild after recreating a drop-in is retried"
[[ -f $machine_marker && -f $user_marker ]] || fail "successful retry after recreating a drop-in records completion"

reset_fixture
mkdir -p "$(dirname "$mkinit_dropin")" "$(dirname "$limine_dropin")"
printf 'custom mkinitcpio settings\n' > "$mkinit_dropin"
printf 'custom limine settings\n' > "$limine_dropin"
cp "$mkinit_dropin" "$fixture/expected-mkinit"
cp "$limine_dropin" "$fixture/expected-limine"
run_migrate
assert_rebuilds 1 "existing i915 drop-in without success marker still rebuilds"
cmp -s "$mkinit_dropin" "$fixture/expected-mkinit" || fail "existing mkinitcpio drop-in is preserved"
cmp -s "$limine_dropin" "$fixture/expected-limine" || fail "existing limine drop-in is preserved"
pass "existing drop-ins remain unchanged"

reset_fixture
touch "$fixture/command_missing"
run_migrate
[[ ! -e $machine_marker && ! -e $fixture/rebuild.log ]] || fail "unavailable rebuild command records no machine success"
pass "unavailable rebuild command records no machine success"

run_install() {
  OMARCHY_PATH="$fixture/repo" bash -euo pipefail -c 'source "$FIXTURE/install.sh"'
}

reset_fixture
run_install
[[ -f $mkinit_dropin && ! -e $limine_dropin ]] || fail "Intel-only install writes only the i915 drop-in"
pass "Intel-only install writes only the i915 drop-in"

for hardware in non-apple non-intel intel-amd-gmux intel-nvidia no-display pci-failed; do
  reset_fixture
  case $hardware in
    non-apple)
      printf 'Other vendor\n' > "$fixture/sys_vendor"
      ;;
    non-intel)
      printf '0000:00:02.0 0300: 1002:1234\n' > "$fixture/pci_numeric"
      ;;
    intel-amd-gmux)
      # MacBookPro11,5: the eDP panel is on the AMD R9 M370X, not on i915.
      printf '0000:01:00.0 0300: 1002:6821\n' >> "$fixture/pci_numeric"
      ;;
    intel-nvidia)
      printf '0000:01:00.0 0302: 10de:0fe9\n' >> "$fixture/pci_numeric"
      ;;
    no-display)
      printf '0000:00:1b.0 0403: 8086:8c20\n' > "$fixture/pci_numeric"
      ;;
    pci-failed)
      touch "$fixture/pci_failed"
      ;;
  esac

  run_migrate
  [[ ! -e $fixture/privileged.log && ! -e $machine_marker && ! -e $fixture/rebuild.log ]] ||
    fail "$hardware migration performs no privileged work"
  pass "$hardware migration performs no privileged work"

  run_install
  [[ ! -e $fixture/etc ]] || fail "$hardware install writes no drop-ins"
  pass "$hardware install writes no drop-ins"
done
