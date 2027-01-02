#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT
mkdir -p "$TMPDIR/bin"
home="$TMPDIR/home"
calls="$TMPDIR/calls"
for id in alpha.one beta.two; do
  mkdir -p "$home/.config/omarchy/plugins/$id/.git"
done

# git reports every plugin up to date and records which one it was asked about.
cat >"$TMPDIR/bin/git" <<'SH'
#!/bin/bash
[[ $1 == "-C" ]] && printf '%s %s\n' "${2##*/}" "$3" >>"$OMARCHY_TEST_CALLS"
[[ $3 == "rev-parse" ]] && echo same
exit 0
SH
chmod +x "$TMPDIR/bin/git"

run() {
  HOME="$home" OMARCHY_PATH="$ROOT" OMARCHY_TEST_CALLS="$calls" \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" "$@"
}

run omarchy-plugin-hold beta.two >/dev/null
[[ -f $home/.local/state/omarchy/plugins/held/beta.two ]] || fail "hold did not record the plugin"
pass "plugin hold records the plugin"

: >"$calls"
out=$(run omarchy-plugin-update --yes)
grep -q '^alpha.one fetch' "$calls" || fail "update skipped a plugin that is not held"
! grep -q '^beta.two' "$calls" || fail "update touched a held plugin"
grep -Fq 'beta.two is held back' <<<"$out" || fail "update did not say the plugin is held"
pass "plugin update skips a held plugin and says so"

: >"$calls"
run omarchy-plugin-update beta.two --yes >/dev/null
grep -q '^beta.two fetch' "$calls" || fail "update by name did not update a held plugin"
pass "plugin update by name still updates a held plugin"

run omarchy-plugin-unhold beta.two >/dev/null
: >"$calls"
run omarchy-plugin-update --yes >/dev/null
grep -q '^beta.two fetch' "$calls" || fail "unhold did not let the plugin update again"
pass "plugin unhold lets it update again"

# A plugin is held by the id in its manifest, which need not match its folder.
mkdir -p "$home/.config/omarchy/plugins/different-folder/.git"
printf '{"id":"acme.same"}\n' >"$home/.config/omarchy/plugins/different-folder/manifest.json"
run omarchy-plugin-hold acme.same >/dev/null
: >"$calls"
out=$(run omarchy-plugin-update --yes)
! grep -q '^different-folder' "$calls" || fail "update touched a plugin held by its manifest id"
grep -Fq 'acme.same is held back; run: omarchy plugin unhold acme.same' <<<"$out" ||
  fail "update did not name the held plugin by its manifest id" "$out"
pass "plugin update skips a plugin held by its manifest id"

blocked_home="$TMPDIR/blocked-home"
mkdir -p "$blocked_home/.local/state/omarchy/plugins"
: >"$blocked_home/.local/state/omarchy/plugins/held"
if out=$(HOME="$blocked_home" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" omarchy-plugin-hold alpha.one 2>&1); then
  fail "hold succeeded when it could not record the plugin" "$out"
fi
! grep -q '^Held' <<<"$out" || fail "hold reported success when it could not record the plugin" "$out"
pass "plugin hold fails when it cannot record the plugin"

if run omarchy-plugin-hold '../evil' >/dev/null 2>&1; then
  fail "hold accepted a path as a plugin id"
fi
pass "plugin hold rejects ids that are not plugin ids"
