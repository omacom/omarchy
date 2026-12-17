#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

CONF=${CHROMIUM_TMPFILES_CONF:-$ROOT/etc/tmpfiles.d/omarchy-chromium.conf}

if ! command -v systemd-tmpfiles >/dev/null 2>&1; then
  skip "systemd-tmpfiles not installed; skipping chromium tmpfiles cleanup"
  exit 0
fi

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

root=$scratch/root
mkdir -p "$root/tmp/com.google.Chrome.XYZ" "$root/tmp/org.chromium.Chromium.XYZ"
touch "$root/tmp/.com.google.Chrome.abc123" \
  "$root/tmp/com.google.Chrome.XYZ/SingletonCookie" \
  "$root/tmp/org.chromium.Chromium.XYZ/SingletonCookie"

# Age 0 makes everything old enough to clean, so only the x lines decide.
printf 'd /tmp 1777 root root 0\n' >"$scratch/age.conf"

systemd-tmpfiles --root="$root" --clean "$scratch/age.conf" "$CONF" ||
  fail "systemd-tmpfiles cleans the scratch root"

[[ ! -e $root/tmp/.com.google.Chrome.abc123 ]] ||
  fail "abandoned Chrome temp file ages out of /tmp"
pass "abandoned Chrome temp file ages out of /tmp"

[[ -e $root/tmp/com.google.Chrome.XYZ/SingletonCookie ]] ||
  fail "Chrome singleton directory survives cleanup"
pass "Chrome singleton directory survives cleanup"

[[ -e $root/tmp/org.chromium.Chromium.XYZ/SingletonCookie ]] ||
  fail "Chromium singleton directory survives cleanup"
pass "Chromium singleton directory survives cleanup"
