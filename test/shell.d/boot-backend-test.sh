#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-backend names the loader whose boot images Omarchy keeps: the
# switch's phase once there is one, omarchy-boot-systemd on a machine installed
# with systemd-boot, and Limine's entry tool otherwise.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/sys" "$tmp/store"
# Only the tools the script uses, so this machine's own boot loader stays out.
for tool in bash cat sed tail; do
  ln -s "$(command -v "$tool")" "$tmp/sys/$tool"
done
ln -s "$ROOT/bin/omarchy-cmd-present" "$tmp/sys/omarchy-cmd-present"
# Not an Apple Silicon Mac, until the Mac case below says otherwise.
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
chmod +x "$tmp/bin/omarchy-hw-aarch64-apple"

backend() {
  env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" \
    OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" "$@" | paste -sd' ' -
}

[[ $(backend) == none ]] || fail "a machine with no boot tooling has none" "$(backend)"

printf '#!/bin/bash\n' >"$tmp/bin/limine-entry-tool"
chmod +x "$tmp/bin/limine-entry-tool"
[[ $(backend) == limine ]] || fail "a Limine machine has limine" "$(backend)"
pass "a machine with Limine's entry tool and no switch boots Limine"

echo 'phase=trial' >"$tmp/store/state"
[[ $(backend) == limine && $(backend --managed) == "limine systemd-boot" ]] ||
  fail "a switch on trial keeps both loaders current" "$(backend) / $(backend --managed)"
echo 'phase=promoted' >"$tmp/store/state"
[[ $(backend) == systemd-boot && $(backend --managed) == "limine systemd-boot" ]] ||
  fail "a promoted switch boots systemd-boot and keeps Limine, its fallback, current" "$(backend) / $(backend --managed)"
echo 'phase=active' >"$tmp/store/state"
[[ $(backend) == systemd-boot && $(backend --managed) == systemd-boot ]] || fail "a finished switch boots systemd-boot"
pass "the switch's phase decides while there is one"

rm "$tmp/store/state"

# An Apple Silicon Mac has Limine's tools from its boot package, and boots
# Limine only once it carries the gate marker.
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
chmod +x "$tmp/bin/omarchy-hw-aarch64-apple"
[[ $(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend) == none ]] ||
  fail "a Mac that has not activated Limine has none" "$(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend)"
touch "$tmp/limine.enabled"
[[ $(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend) == limine ]] ||
  fail "a Mac that activated Limine has limine" "$(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend)"

ln -s "$ROOT/bin/omarchy-boot-backend" "$tmp/bin/omarchy-boot-backend"
cat >"$tmp/bin/sudo" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$SUDO_LOG"
STUB
chmod +x "$tmp/bin/sudo"

refresh_limine() {
  PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" \
    OMARCHY_LIMINE_GATE="$1" OMARCHY_PATH="$ROOT" SUDO_LOG="$tmp/sudo.log" \
    "$ROOT/bin/omarchy-refresh-limine" >/dev/null
}

refresh_limine "$tmp/inactive"
[[ ! -s $tmp/sudo.log ]] || fail "Limine refresh leaves boot files alone before activation" "$(cat "$tmp/sudo.log")"
refresh_limine "$tmp/limine.enabled"
grep -Fxq 'limine-update' "$tmp/sudo.log" || fail "Limine refresh updates the active loader"
pass "Limine refresh only updates the active loader"

printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
pass "an Apple Silicon Mac boots Limine only once it activated it"

rm "$tmp/bin/limine-entry-tool"
touch "$tmp/marker"
[[ $(backend) == systemd-boot ]] || fail "a machine installed with systemd-boot boots it, store or not" "$(backend)"
pass "omarchy-boot-systemd marks a machine installed with systemd-boot"
