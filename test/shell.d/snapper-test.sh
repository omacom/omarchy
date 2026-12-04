#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

template="$ROOT/default/snapper/root"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"

cat >"$fake_bin/snapper" <<'STUB'
#!/bin/bash
printf 'snapper %s\n' "$*" >>"$TEST_LOG"
STUB
chmod +x "$fake_bin/snapper"

cat >"$fake_bin/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_LOG"
STUB
chmod +x "$fake_bin/systemctl"

cat >"$fake_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
echo "${BOOT_BACKEND:-limine}"
STUB
chmod +x "$fake_bin/omarchy-boot-backend"

configure() {
  TEST_LOG="$test_tmp/calls.log" \
  PATH="$fake_bin:$PATH" \
  OMARCHY_SNAPPER_CONFIGURE_TEST=1 \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_SNAPPER_CONFIG_PATH="$test_tmp/etc/snapper/configs/root" \
  OMARCHY_SNAPPER_CONF_PATH="$test_tmp/etc/conf.d/snapper" \
    "$BASH" -euo pipefail "$ROOT/install/config/snapper.sh" >/dev/null
}

configure

cmp -s "$template" "$test_tmp/etc/snapper/configs/root" || fail "snapshot configure installs the Omarchy Snapper template"
grep -Fx 'SNAPPER_CONFIGS="root"' "$test_tmp/etc/conf.d/snapper" >/dev/null || fail "snapshot configure writes /etc/conf.d/snapper"
grep -Fx 'systemctl disable --now snapper-timeline.timer' "$test_tmp/calls.log" >/dev/null || fail "snapshot configure disables timeline snapshots"
grep -Fx 'systemctl enable --now snapper-cleanup.timer limine-snapper-sync.service' "$test_tmp/calls.log" >/dev/null || fail "snapshot configure enables cleanup and Limine snapshot sync"
pass "snapshot configure normalizes Snapper policy and services"

: >"$test_tmp/calls.log"
BOOT_BACKEND=systemd-boot configure
grep -Fx 'systemctl enable --now snapper-cleanup.timer' "$test_tmp/calls.log" >/dev/null ||
  fail "on systemd-boot, snapshot configure enables cleanup without Limine snapshot sync" "$(cat "$test_tmp/calls.log")"
pass "on systemd-boot, Limine snapshot sync stays off"

# When snapper is not installed (e.g. non-Btrfs installs), skip cleanly instead of aborting system setup.
guard_bin="$test_tmp/guard-bin"
mkdir -p "$guard_bin"
ln -s "$ROOT/bin/omarchy-cmd-missing" "$guard_bin/omarchy-cmd-missing"
ln -s /usr/bin/dirname "$guard_bin/dirname"
ln -s /usr/bin/mkdir "$guard_bin/mkdir"
ln -s /usr/bin/install "$guard_bin/install"
ln -s /usr/bin/chmod "$guard_bin/chmod"
cp "$fake_bin/systemctl" "$guard_bin/systemctl"
cp "$fake_bin/omarchy-boot-backend" "$guard_bin/omarchy-boot-backend"
cat >"$guard_bin/findmnt" <<'STUB'
#!/bin/bash
printf '%s\n' "${ROOT_FSTYPE:-btrfs}"
STUB
chmod +x "$guard_bin/findmnt"

run_guard() {
  local case_dir="$1" root_fs="$2"
  : >"$test_tmp/calls.log"
  TEST_LOG="$test_tmp/calls.log" \
  ROOT_FSTYPE="$root_fs" \
  PATH="$guard_bin" \
  OMARCHY_SNAPPER_CONFIGURE_TEST=0 \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_SNAPPER_CONFIG_PATH="$test_tmp/$case_dir/etc/snapper/configs/root" \
  OMARCHY_SNAPPER_CONF_PATH="$test_tmp/$case_dir/etc/conf.d/snapper" \
    "$BASH" -euo pipefail "$ROOT/install/config/snapper.sh" >/dev/null
}

run_guard "missing-snapper" "btrfs"
[[ ! -e "$test_tmp/missing-snapper/etc/snapper/configs/root" ]] || fail "missing snapper does not write a Snapper config"
[[ ! -s "$test_tmp/calls.log" ]] || fail "missing snapper does not enable Snapper services" "$(cat "$test_tmp/calls.log")"
pass "missing snapper skips configuration cleanly"

cp "$fake_bin/snapper" "$guard_bin/snapper"

run_guard "non-btrfs" "ext4"
[[ ! -e "$test_tmp/non-btrfs/etc/snapper/configs/root" ]] || fail "non-Btrfs root does not write a Snapper config"
[[ ! -s "$test_tmp/calls.log" ]] || fail "non-Btrfs root does not call snapper or systemctl" "$(cat "$test_tmp/calls.log")"
pass "non-Btrfs root skips Snapper configuration cleanly"

run_guard "btrfs-root" "btrfs"
cmp -s "$template" "$test_tmp/btrfs-root/etc/snapper/configs/root" || fail "Btrfs root installs the Omarchy Snapper template"
grep -Fx 'snapper --no-dbus -c root create-config /' "$test_tmp/calls.log" >/dev/null ||
  fail "Btrfs root runs snapper create-config" "$(cat "$test_tmp/calls.log")"
pass "Btrfs root with snapper installed runs Snapper configuration"
