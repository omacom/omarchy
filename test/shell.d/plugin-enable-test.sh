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

# Interactive tests (via PTY):
# 1. Declining --install-packages aborts BEFORE enabling the plugin.
# 2. Accepting the optional interactive prompt installs dependencies BEFORE enablePlugin runs.
if command -v script >/dev/null 2>&1 && script -qec 'true' /dev/null >/dev/null 2>&1; then
  cat >"$TMPDIR/bin/gum" <<'SH'
#!/bin/bash
printf 'gum %s\n' "$1" >>"$OMARCHY_TEST_CALLS"
exit "${TEST_GUM_STATUS:-1}"
SH
  cat >"$TMPDIR/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'pkg-add %s\n' "$*" >>"$OMARCHY_TEST_CALLS"
SH
  cat >"$TMPDIR/bin/omarchy-pkg-aur-add" <<'SH'
#!/bin/bash
printf 'aur-add %s\n' "$*" >>"$OMARCHY_TEST_CALLS"
SH
  cat >"$TMPDIR/bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 0
SH
  chmod +x "$TMPDIR/bin/gum" "$TMPDIR/bin/omarchy-pkg-add" "$TMPDIR/bin/omarchy-pkg-aur-add" "$TMPDIR/bin/omarchy-pkg-present"

  : >"$calls"
  decline_status=0
  decline_out=$(HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" OMARCHY_TEST_CALLS="$calls" TEST_GUM_STATUS=1 \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    script -qec 'omarchy-plugin-enable acme.needs-pkg --install-packages' /dev/null 2>&1) || decline_status=$?
  (( decline_status != 0 )) ||
    fail "declining interactive plugin enable --install-packages must exit non-zero" "$decline_out"
  grep -qxF "gum confirm" "$calls" && grep -qF "package installation declined" <<<"$decline_out" ||
    fail "declining interactive --install-packages must reach gum confirm and report decline" "$decline_out"
  ! grep -qF "shell enablePlugin acme.needs-pkg" "$calls" ||
    fail "declining interactive --install-packages must not enable the plugin" "$(cat "$calls")"
  pass "declining interactive plugin enable --install-packages does not enable the plugin"

  : >"$calls"
  HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" OMARCHY_TEST_CALLS="$calls" TEST_GUM_STATUS=0 \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    script -qec 'omarchy-plugin-enable acme.needs-pkg' /dev/null >/dev/null 2>&1 ||
    fail "accepting interactive optional package install succeeds"
  expected_order=$'gum confirm\npkg-add definitely-missing-repo-pkg\naur-add definitely-missing-aur-pkg\nshell enablePlugin acme.needs-pkg {}'
  [[ $(cat "$calls") == "$expected_order" ]] ||
    fail "interactive plugin enable must install declared packages before enabling the plugin" "$(cat "$calls")"
  pass "interactive plugin enable installs dependencies before loading the plugin in the shell"
else
  skip "usable PTY via script unavailable; skipping interactive plugin enable PTY tests"
fi
