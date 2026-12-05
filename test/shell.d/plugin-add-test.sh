#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

write_plugin() {
  local dir="$1"
  local id="$2"
  local name="$3"

  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "$id",
  "name": "$name",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "barWidget": {
    "displayName": "$name",
    "category": "Test",
    "allowMultiple": false
  }
}
JSON
  printf 'import QtQuick\nItem {}\n' >"$dir/Widget.qml"
}

stub_dir="$TMPDIR/stubs"
mkdir -p "$stub_dir"
cat >"$stub_dir/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$stub_dir/omarchy-shell"

test_home="$TMPDIR/home"
write_plugin "$test_home/.config/omarchy/plugins/different-folder" "acme.same" "Installed"

incoming="$TMPDIR/incoming"
write_plugin "$incoming" "acme.same" "Incoming"
git -C "$incoming" init -q
git -C "$incoming" add .
git -C "$incoming" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"

output=$(HOME="$test_home" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" \
  omarchy-plugin-add "$incoming" --yes 2>&1) &&
  fail "plugin add accepts an id already installed under another directory" "$output"
grep -qF "plugin id 'acme.same' is already used by" <<<"$output" ||
  fail "plugin add explains the installed id collision" "$output"
[[ ! -e $test_home/.config/omarchy/plugins/acme.same ]] ||
  fail "plugin add leaves a target behind after refusing a duplicate id"
pass "plugin add refuses an installed manifest id regardless of directory name"

# --- Placement ---------------------------------------------------------------
#
# A placement flag enables the plugin where it says, with no prompt and no
# separate enable call by the caller. Stubs stand in for the shell: the list
# names the plugin at once, and enable records the arguments it was given.

placement_stubs="$TMPDIR/placement-stubs"
mkdir -p "$placement_stubs"
cp "$stub_dir/omarchy-shell" "$placement_stubs/omarchy-shell"
cat >"$placement_stubs/omarchy-plugin-list" <<'STUB'
#!/bin/bash
echo '[{"id":"acme.placed"}]'
STUB
enable_log="$TMPDIR/enable-args"
cat >"$placement_stubs/omarchy-plugin-enable" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >"$enable_log"
STUB
chmod +x "$placement_stubs"/*

placed="$TMPDIR/placed"
write_plugin "$placed" "acme.placed" "Placed"
git -C "$placed" init -q
git -C "$placed" add .
git -C "$placed" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"

placement_home="$TMPDIR/placement-home"
add_placed() {
  rm -rf "$placement_home" "$enable_log"
  HOME="$placement_home" OMARCHY_PATH="$ROOT" PATH="$placement_stubs:$ROOT/bin:$PATH" \
    omarchy-plugin-add "$placed" "$@" 2>&1
}

output=$(add_placed --section tray --yes) ||
  fail "plugin add enables a plugin into a named section" "$output"
[[ $(<"$enable_log") == "acme.placed --section tray" ]] ||
  fail "plugin add passes --section to enable, implying --enable" "$(<"$enable_log")"
pass "plugin add --section enables the plugin in that section"

output=$(add_placed --enable --after omarchy.clock --yes) ||
  fail "plugin add enables a plugin beside a widget" "$output"
[[ $(<"$enable_log") == "acme.placed --after omarchy.clock" ]] ||
  fail "plugin add passes --after to enable" "$(<"$enable_log")"
pass "plugin add passes a relative placement to enable"

output=$(add_placed --yes) || fail "plugin add without a placement" "$output"
[[ ! -e $enable_log ]] || fail "plugin add --yes without a placement leaves the plugin disabled"
pass "plugin add --yes without a placement still lands disabled"

for bad in "--section nowhere" "--index first" "--before a --after b" "--section"; do
  # shellcheck disable=SC2086 # each case is a list of arguments
  output=$(add_placed $bad --yes) &&
    fail "plugin add refuses a bad placement: $bad" "$output"
  [[ ! -e $placement_home/.config/omarchy/plugins/acme.placed ]] ||
    fail "plugin add cloned before refusing a bad placement: $bad"
done
pass "plugin add refuses a bad placement before cloning"

# --- URL transport-helper guard -------------------------------------------
#
# The guard refuses git transport helpers (`<name>::…`) and option-shaped URLs
# before `git clone` runs, matching omarchy-theme-install. A git stub records
# whether clone was reached, so the guard is exercised with no network: reaching
# the stub proves a URL passed the guard; not reaching it proves the guard
# rejected the URL first.

guard_stubs="$TMPDIR/guard-stubs"
mkdir -p "$guard_stubs"
cat >"$guard_stubs/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$guard_stubs/omarchy-shell"

clone_marker="$TMPDIR/git-clone-reached"
cat >"$guard_stubs/git" <<'STUB'
#!/bin/bash
if [[ $1 == "ls-remote" && $2 == "--get-url" ]]; then
  url=${!#}
  if [[ -n ${OMARCHY_TEST_REWRITE_FROM-} && $url == "$OMARCHY_TEST_REWRITE_FROM"* ]]; then
    url="$OMARCHY_TEST_REWRITE_TO${url#"$OMARCHY_TEST_REWRITE_FROM"}"
  fi
  printf '%s\n' "$url"
  exit 0
fi
if [[ $1 == "clone" ]]; then
  printf '%s\n' "$*" >"$OMARCHY_TEST_CLONE_MARKER"
  exit 1
fi
exit 0
STUB
chmod +x "$guard_stubs/git"

# A gum stub that answers `gum input` with a caller-chosen value, so a test can
# drive any URL through the interactive prompt path.
cat >"$guard_stubs/gum" <<'STUB'
#!/bin/bash
if [[ $1 == "input" ]]; then
  printf '%s\n' "$GUM_INPUT_VALUE"
fi
STUB
chmod +x "$guard_stubs/gum"

add_url() {
  HOME="$test_home" OMARCHY_PATH="$ROOT" PATH="$guard_stubs:$ROOT/bin:$PATH" \
    OMARCHY_TEST_CLONE_MARKER="$clone_marker" \
    OMARCHY_TEST_REWRITE_FROM="${OMARCHY_TEST_REWRITE_FROM-}" \
    OMARCHY_TEST_REWRITE_TO="${OMARCHY_TEST_REWRITE_TO-}" \
    omarchy-plugin-add "$1" --yes 2>&1
}

# Transport helpers reach the guard, are named as such, and never reach clone.
for bad in "ext::sh -c touch /tmp/omarchy-guard-test" "fd::17"; do
  rm -f "$clone_marker"
  output=$(add_url "$bad") &&
    fail "plugin add rejects a transport-helper URL: $bad" "$output"
  grep -qF "names a git option or transport helper" <<<"$output" ||
    fail "plugin add names the transport-helper rejection: $bad" "$output"
  [[ ! -e $clone_marker ]] ||
    fail "plugin add reached git clone for a transport-helper URL: $bad"
done
pass "plugin add rejects transport-helper URLs before cloning"

# The `://` spelling of the same thing: git resolves git-remote-<scheme> for any
# scheme it does not implement itself, so `ext::` and `ext://` reach the same
# helper and both have to be refused.
for bad in "ext://sh -c id" "gcrypt://example.com/x"; do
  rm -f "$clone_marker"
  output=$(add_url "$bad") &&
    fail "plugin add rejects a transport-scheme URL: $bad" "$output"
  grep -qF "which Omarchy does not clone from" <<<"$output" ||
    fail "plugin add names the transport-scheme rejection: $bad" "$output"
  [[ ! -e $clone_marker ]] ||
    fail "plugin add reached git clone for a transport-scheme URL: $bad"
done
pass "plugin add rejects transport-scheme URLs before cloning"

# Git implements these transports itself, but they do not authenticate the
# server (git://) or protect the fetched objects in transit (HTTP/FTP). Plugin
# QML executes with the desktop user's authority, so these must be refused even
# though the generic helper recognizes them as Git transports.
for bad in \
  "git://example.com/acme/repo.git" \
  "http://example.com/acme/repo.git" \
  "ftp://example.com/acme/repo.git"; do
  rm -f "$clone_marker"
  output=$(add_url "$bad") &&
    fail "plugin add rejects an unauthenticated network URL: $bad" "$output"
  grep -qF "network transport is not authenticated" <<<"$output" ||
    fail "plugin add explains the unauthenticated network URL: $bad" "$output"
  [[ ! -e $clone_marker ]] ||
    fail "plugin add reached git clone for an unauthenticated URL: $bad"
done
pass "plugin add rejects unauthenticated network transports before cloning"

rm -f "$clone_marker"
output=$(OMARCHY_TEST_REWRITE_FROM="https://secure-looking.example/" \
  OMARCHY_TEST_REWRITE_TO="git://plain.example/" \
  add_url "https://secure-looking.example/acme/repo.git") &&
  fail "plugin add rejects an HTTPS argument rewritten to git://" "$output"
grep -qF "network transport is not authenticated" <<<"$output" ||
  fail "plugin add explains the rewritten unauthenticated destination" "$output"
[[ ! -e $clone_marker ]] ||
  fail "plugin add reached clone after an authenticated URL rewrote to git://" "$(cat "$clone_marker")"

rm -f "$clone_marker"
OMARCHY_TEST_REWRITE_FROM="trusted:" OMARCHY_TEST_REWRITE_TO="https://secure.example/" \
  add_url "trusted:acme/repo.git" >/dev/null || true
grep -Fq 'clone -- https://secure.example/acme/repo.git ' "$clone_marker" ||
  fail "plugin add clones the effective URL it checked" "$(cat "$clone_marker" 2>/dev/null)"

pass "plugin add validates and clones the same effective URL"

# Option-shaped URLs on argv are refused before clone — by the option parser
# (`-*` falls to "unknown add option"), not the guard. The guard's own
# leading-dash arm is only reachable through the interactive gum prompt and is
# exercised separately below.
for bad in "-oProxyCommand=x" "--upload-pack=x"; do
  rm -f "$clone_marker"
  output=$(add_url "$bad") &&
    fail "plugin add rejects an option-shaped URL: $bad" "$output"
  [[ ! -e $clone_marker ]] ||
    fail "plugin add reached git clone for an option-shaped URL: $bad"
done
pass "plugin add rejects option-shaped URLs before cloning"

# The guard's leading-dash arm is only reachable through `gum input`: argv
# dashes die in the option parser first. interactive() requires a TTY on stdin
# and stdout, so run this one case on a pty via util-linux `script -qec` (the
# suite's existing pty idiom); gum itself is stubbed, so no rendering happens.
# Probe script's util-linux syntax first and skip cleanly where it is missing.
if script -qec true /dev/null >/dev/null 2>&1; then
  rm -f "$clone_marker"
  status=0
  raw=$(GUM_INPUT_VALUE="-oProxyCommand=x" HOME="$test_home" OMARCHY_PATH="$ROOT" \
    PATH="$guard_stubs:$ROOT/bin:$PATH" \
    script -qec "omarchy-plugin-add --yes" /dev/null) || status=$?
  output=$(tr -d '\r' <<<"$raw")
  (( status != 0 )) ||
    fail "plugin add rejects an option-shaped URL from the gum prompt" "$output"
  grep -qF "names a git option or transport helper" <<<"$output" ||
    fail "plugin add names the guard rejection for the gum-prompt URL" "$output"
  [[ ! -e $clone_marker ]] ||
    fail "plugin add reached git clone for an option-shaped gum-prompt URL"
  pass "plugin add guard rejects an option-shaped URL from the interactive prompt"
else
  skip "script -qec unavailable; skipping the interactive gum-prompt guard case"
fi

# Legitimate URL forms pass the guard and reach git clone (stubbed, no network).
for good in \
  "https://github.com/acme/omarchy-weather.git" \
  "git@github.com:acme/repo.git" \
  "ssh://git@github.com/acme/repo.git" \
  "git@[2001:db8::1]:org/repo.git"; do
  rm -f "$clone_marker"
  output=$(add_url "$good") || true
  ! grep -qF "names a git option or transport helper" <<<"$output" ||
    fail "plugin add wrongly rejected a legitimate URL: $good" "$output"
  [[ -e $clone_marker ]] ||
    fail "plugin add did not reach git clone for a legitimate URL: $good" "$output"
done
pass "plugin add lets legitimate git URLs reach git clone"
