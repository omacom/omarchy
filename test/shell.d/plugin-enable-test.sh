#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT
mkdir -p "$TMPDIR/home" "$TMPDIR/bin"
calls="$TMPDIR/calls"

cat >"$TMPDIR/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_CALLS"
printf 'ok\n'
SH
chmod +x "$TMPDIR/bin/omarchy-shell"

run_enable() {
  HOME="$TMPDIR/home" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_TEST_CALLS="$calls" \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    omarchy-plugin-enable "$@"
}

run_enable omarchy.active-window --section right >/dev/null
grep -Fqx 'shell enablePlugin omarchy.active-window {"section":"right"}' "$calls" ||
  fail "plugin enable did not combine activation and placement"
pass "plugin enable combines activation and placement in one shell mutation"

run_enable omarchy.clock --before omarchy.weather >/dev/null
grep -Fqx 'shell enablePlugin omarchy.clock {"before":"omarchy.weather"}' "$calls" ||
  fail "plugin enable did not preserve relative placement"
pass "plugin enable forwards relative placement"

run_enable omarchy.dropbox >/dev/null
grep -Fqx 'shell enablePlugin omarchy.dropbox {}' "$calls" ||
  fail "plugin enable did not use manifest-default placement"
pass "plugin enable leaves default placement to the registry"

if run_enable omarchy.bar --section right >/dev/null 2>&1; then
  fail "plugin enable accepted placement for a full bar"
fi
pass "plugin enable rejects placement for full bars"

mkdir -p "$TMPDIR/home/.config/omarchy/plugins/acme.needs-pkg"
cat >"$TMPDIR/home/.config/omarchy/plugins/acme.needs-pkg/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.needs-pkg",
  "name": "Needs Pkg",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "packages": { "pacman": ["definitely-missing-repo-pkg"], "aur": ["definitely-missing-aur-pkg"] }
}
JSON
cat >"$TMPDIR/bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$TMPDIR/bin/omarchy-pkg-missing"
warn_out=$(run_enable acme.needs-pkg 2>&1) || fail "plugin enable succeeds while warning about missing packages" "$warn_out"
grep -qF "definitely-missing-repo-pkg" <<<"$warn_out" && grep -qF "definitely-missing-aur-pkg" <<<"$warn_out" ||
  fail "plugin enable warns about missing declared repo and AUR packages" "$warn_out"
pass "plugin enable warns about missing declared packages without blocking"

# --install-packages without --yes non-interactively must refuse BEFORE enabling the plugin.
: >"$calls"
if run_enable acme.needs-pkg --install-packages >/dev/null 2>&1; then
  fail "non-interactive plugin enable --install-packages without --yes must fail"
fi
! grep -qF "shell enablePlugin acme.needs-pkg" "$calls" ||
  fail "plugin enable --install-packages must not enable the plugin when package installation is refused" "$(cat "$calls")"
pass "plugin enable --install-packages refuses before enabling when package installation cannot proceed"
