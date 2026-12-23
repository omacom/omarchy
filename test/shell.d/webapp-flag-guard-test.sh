#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

launcher="$ROOT/bin/omarchy-launch-webapp"
migration="$ROOT/migrations/1790062793.sh"
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

stub_bin="$test_dir/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-cmd-default-browser" <<'STUB'
#!/bin/bash
echo chromium.desktop
STUB
# Force the direct-handoff path to decline so the launch always takes the
# fallback exec, where the setsid stub below records what would reach the
# browser. The guard under test runs before either path, so this only fixes
# which path the forwarding assertions observe.
cat >"$stub_bin/omarchy-cmd-browser-handoff" <<'STUB'
#!/bin/bash
exit 1
STUB
# The dispatch is recorded rather than performed, so the assertions are about
# what would reach the browser.
cat >"$stub_bin/setsid" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"${DISPATCH:?}"
STUB
# Only reached when no browser resolves; the message, not the notification, is
# what the assertions read.
cat >"$stub_bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$stub_bin/omarchy-i18n" <<'STUB'
#!/bin/bash
printf '%s\n' "$1"
STUB
chmod +x "$stub_bin"/*

# The launcher reads the browser's Exec= from the XDG data dirs, so give it a
# fixture of its own. Without one the test would depend on what this machine
# has installed: with no Chromium-based browser the launcher exits before the
# forwarding assertions can see anything, and every refusal below would pass
# for the missing browser rather than for the switch.
xdg_dir="$test_dir/xdg"
mkdir -p "$xdg_dir/applications"
cat >"$xdg_dir/applications/chromium.desktop" <<'ENTRY'
[Desktop Entry]
Name=Chromium
Exec=/fake/bin/chromium %U
Type=Application
ENTRY

# A machine with no Chromium-based browser at all.
empty_xdg="$test_dir/xdg-empty"
mkdir -p "$empty_xdg/applications"

dispatch="$test_dir/dispatch"

launch() {
  rm -f "$dispatch"
  : >"$dispatch"
  DISPATCH="$dispatch" PATH="$stub_bin:$PATH" \
    XDG_DATA_HOME="${XDG_ROOT:-$xdg_dir}" XDG_DATA_DIRS="${XDG_ROOT:-$xdg_dir}" \
    bash "$launcher" "$@" 2>"$test_dir/err" && return 0
  return 1
}

# Chromium's POSIX parser accepts one or two dashes and an optional "=value",
# and trims surrounding ASCII whitespace before reading the switch name. Every
# spelling that reaches it as a session-wide downgrade has to be refused.
for spelling in \
  "--ignore-certificate-errors" \
  "-ignore-certificate-errors" \
  "--no-sandbox=1" \
  " --ignore-certificate-errors" \
  "--ignore-certificate-errors " \
  "  -no-sandbox  "; do
  if launch https://example.com "$spelling"; then
    fail "launcher refuses $(printf '%q' "$spelling")" "$(cat "$dispatch")"
  fi
  grep -q "refusing" "$test_dir/err" ||
    fail "launcher explains why it refused $(printf '%q' "$spelling")" "$(cat "$test_dir/err")"
done
pass "launcher refuses every spelling of a session-wide switch, including whitespace-padded"

# A different switch that merely shares a prefix is not the refused one.
launch https://example.com "--ignore-certificate-errors-spki-list=abc" ||
  fail "launcher forwards a differently-named switch" "$(cat "$test_dir/err")"
grep -q -- "--ignore-certificate-errors-spki-list=abc" "$dispatch" ||
  fail "launcher forwards a differently-named switch unchanged" "$(cat "$dispatch")"
pass "launcher forwards a switch that only shares a prefix"

# Whitespace is trimmed for the comparison only; the argument itself is passed
# through exactly as given.
launch https://example.com " --window-size=800,600" ||
  fail "launcher forwards an unrelated padded argument" "$(cat "$test_dir/err")"
grep -qF -- " --window-size=800,600" "$dispatch" ||
  fail "launcher forwards an unrelated argument byte-for-byte" "$(cat "$dispatch")"
pass "launcher forwards unrelated arguments unchanged"

# A launch pinned to its own profile directory is not the session-wide case
# this guard exists for, and two callers depend on it: the recipe in
# manual/19-web-apps.md for keeping work sign-ins separate, and
# omarchy-network-captive-portal, which signs in inside a throwaway profile.
# Refusing --user-data-dir stopped both before they opened a window.
launch https://teams.cloud.microsoft/ --user-data-dir=/tmp/work-browser-profile ||
  fail "launcher forwards the manual's work-profile launcher" "$(cat "$test_dir/err")"
grep -qF -- "--user-data-dir=/tmp/work-browser-profile" "$dispatch" ||
  fail "launcher forwards --user-data-dir unchanged" "$(cat "$dispatch")"
pass "launcher forwards a launch pinned to its own profile"

# The captive portal's whole argument list, as bin/omarchy-network-captive-portal
# sends it: every one of these has to reach the browser.
portal_profile="$test_dir/portal-profile"
launch "http://portal.example" \
  "--user-data-dir=$portal_profile" \
  --no-proxy-server \
  --disable-extensions \
  --no-first-run \
  --no-default-browser-check \
  --password-store=basic \
  --disable-features=HttpsUpgrades ||
  fail "launcher forwards the captive-portal launch" "$(cat "$test_dir/err")"
for portal_arg in "--user-data-dir=$portal_profile" --no-proxy-server --disable-extensions \
  --no-first-run --no-default-browser-check --password-store=basic --disable-features=HttpsUpgrades; do
  grep -qF -- "$portal_arg" "$dispatch" ||
    fail "launcher forwards the captive portal's $portal_arg" "$(cat "$dispatch")"
done
pass "launcher forwards the captive portal's isolated-profile launch"

# What was forwarded reached the browser the fixture resolved, so the
# assertions above are about this test's launcher, not this machine's.
grep -qF -- "/fake/bin/chromium" "$dispatch" ||
  fail "launcher dispatches to the browser resolved from the XDG data dirs" "$(cat "$dispatch")"
pass "launcher dispatches to the browser resolved from the XDG data dirs"

# The guard reads only the arguments, so it runs before the browser is
# resolved. On a machine with no Chromium-based browser a session-wide switch
# is still refused, and refused for itself rather than for the missing browser.
XDG_ROOT="$empty_xdg"
if launch https://example.com --ignore-certificate-errors; then
  fail "launcher refuses a session-wide switch with no browser installed" "$(cat "$dispatch")"
fi
grep -q "refusing" "$test_dir/err" ||
  fail "launcher refuses for the switch, not for the missing browser" "$(cat "$test_dir/err")"
pass "launcher refuses a session-wide switch before it looks for a browser"

# The missing-browser path itself is unchanged: an ordinary launch there still
# says a web app needs a Chromium-based browser.
if launch https://example.com; then
  fail "launcher reports a missing browser" "$(cat "$dispatch")"
fi
grep -q "need a Chromium-based browser" "$test_dir/err" ||
  fail "launcher keeps its missing-browser message" "$(cat "$test_dir/err")"
pass "launcher keeps its missing-browser message"
unset XDG_ROOT

# --- the migration repairs only the entry it inspected ---

desktop_dir="$test_dir/home/.local/share/applications"
mkdir -p "$desktop_dir"
desktop="$desktop_dir/Sunshine Admin.desktop"

write_desktop() {
  cat >"$desktop" <<DESKTOP
[Desktop Entry]
Name=Sunshine Admin
Exec=omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors
Type=Application
Actions=Documentation;

[Desktop Action Documentation]
Name=Documentation
Exec=omarchy-launch-webapp https://docs.lizardbyte.dev/projects/sunshine/
DESKTOP
}

write_desktop
# The installer creates the shortcut executable (omarchy-webapp-install chmod +x),
# so model that and assert the repair keeps the exact mode. The old mv-from-mktemp
# plus chmod +x forced it to 0700, dropping group/other bits.
chmod 0755 "$desktop"
mode_before=$(stat -c %a "$desktop")
HOME="$test_dir/home" bash "$migration" >/dev/null 2>&1

mode_after=$(stat -c %a "$desktop")
[[ $mode_after == "$mode_before" ]] ||
  fail "migration preserves the shortcut's file mode" "before=$mode_before after=$mode_after"
pass "migration preserves the shortcut's file mode ($mode_after)"

# The atomic-rename repair stages a temp beside the original; it must not leave
# one behind on success.
shopt -s nullglob
leftover=("$desktop_dir/Sunshine Admin.desktop."*)
shopt -u nullglob
(( ${#leftover[@]} == 0 )) ||
  fail "migration leaves no staging temp behind" "${leftover[*]}"
pass "migration leaves no staging temp behind"

grep -qxF "Exec=omarchy-launch-webapp https://localhost:47990" "$desktop" ||
  fail "migration strips the flag from the entry's own Exec line" "$(cat "$desktop")"
pass "migration strips the flag from the entry's own Exec line"

grep -qxF "Exec=omarchy-launch-webapp https://docs.lizardbyte.dev/projects/sunshine/" "$desktop" ||
  fail "migration leaves a desktop action's Exec line alone" "$(cat "$desktop")"
pass "migration leaves a desktop action's Exec line alone"

# Rerunning must not change a file it has already repaired.
before=$(cat "$desktop")
HOME="$test_dir/home" bash "$migration" >/dev/null 2>&1
[[ $before == "$(cat "$desktop")" ]] ||
  fail "migration is idempotent" "$(diff <(printf '%s' "$before") "$desktop" || true)"
pass "migration is idempotent"

# The repair replaces the file, so anything the user or an administrator set on
# it beyond the mode has to come along: a POSIX ACL is the case that costs
# access when it is dropped.
if ! command -v setfacl >/dev/null || ! command -v getfacl >/dev/null; then
  skip "migration preserves an ACL on the shortcut (no setfacl)"
else
  write_desktop
  chmod 0755 "$desktop"
  if ! setfacl -m u:"$(id -un)":rw- "$desktop" 2>/dev/null; then
    skip "migration preserves an ACL on the shortcut (filesystem refuses ACLs)"
  else
    acl_before=$(getfacl -pc "$desktop" 2>/dev/null)
    HOME="$test_dir/home" bash "$migration" >/dev/null 2>&1
    acl_after=$(getfacl -pc "$desktop" 2>/dev/null)
    [[ $acl_before == "$acl_after" ]] ||
      fail "migration preserves an ACL on the shortcut" "$(diff <(printf '%s' "$acl_before") <(printf '%s' "$acl_after") || true)"
    grep -qxF "Exec=omarchy-launch-webapp https://localhost:47990" "$desktop" ||
      fail "migration still repairs a shortcut carrying an ACL" "$(cat "$desktop")"
    pass "migration preserves an ACL on the shortcut"
  fi
fi

# The installer's shortcut is writable, but a user or a deployment may have made
# theirs read-only. Copying the mode onto the stage before writing it made the
# stage read-only too, and the repair failed on a file it was meant to fix.
write_desktop
chmod 0444 "$desktop"
HOME="$test_dir/home" bash "$migration" >/dev/null 2>&1
grep -qxF "Exec=omarchy-launch-webapp https://localhost:47990" "$desktop" ||
  fail "migration repairs a read-only shortcut" "$(cat "$desktop")"
[[ $(stat -c %a "$desktop") == 444 ]] ||
  fail "migration leaves a read-only shortcut read-only" "$(stat -c %a "$desktop")"
pass "migration repairs a read-only shortcut and keeps it read-only"
chmod 0755 "$desktop"
