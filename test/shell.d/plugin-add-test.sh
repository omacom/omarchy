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
cat >"$guard_stubs/git" <<STUB
#!/bin/bash
if [[ \$1 == "clone" ]]; then
  touch "$clone_marker"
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

# --- Declared system packages ------------------------------------------------

pkg_stubs="$TMPDIR/pkg-stubs"
pkg_db="$TMPDIR/pkg-installed"
pkg_explicit="$TMPDIR/pkg-explicit"
pkg_calls="$TMPDIR/pkg-calls"
mkdir -p "$pkg_stubs"
cp "$stub_dir/omarchy-shell" "$pkg_stubs/omarchy-shell"
cat >"$pkg_stubs/omarchy-plugin-list" <<'STUB'
#!/bin/bash
echo '[{"id":"acme.deps"},{"id":"acme.other"}]'
STUB
cat >"$pkg_stubs/omarchy-plugin-enable" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$pkg_stubs/omarchy-pkg-missing" <<STUB
#!/bin/bash
for pkg in "\$@"; do
  if ! grep -qxF "\$pkg" "$pkg_db" 2>/dev/null; then
    exit 0
  fi
done
exit 1
STUB
cat >"$pkg_stubs/omarchy-pkg-present" <<STUB
#!/bin/bash
for pkg in "\$@"; do
  if ! grep -qxF "\$pkg" "$pkg_db" 2>/dev/null; then
    exit 1
  fi
done
exit 0
STUB
cat >"$pkg_stubs/omarchy-pkg-defaults" <<'STUB'
#!/bin/bash
printf 'base-omarchy-pkg\n'
STUB
cat >"$pkg_stubs/omarchy-pkg-add" <<STUB
#!/bin/bash
printf 'pkg-add %s\n' "\$*" >>"$pkg_calls"
printf '%s\n' "\$@" >>"$pkg_db"
printf '%s\n' "\$@" >>"$pkg_explicit"
STUB
cat >"$pkg_stubs/omarchy-pkg-aur-add" <<STUB
#!/bin/bash
printf 'aur-add %s\n' "\$*" >>"$pkg_calls"
printf '%s\n' "\$@" >>"$pkg_db"
printf '%s\n' "\$@" >>"$pkg_explicit"
STUB
cat >"$pkg_stubs/pacman" <<STUB
#!/bin/bash
if [[ \$1 == "-Qeq" ]]; then
  cat "$pkg_explicit" 2>/dev/null || true
  exit 0
fi
printf 'pacman %s\n' "\$*" >>"$pkg_calls"
STUB
cat >"$pkg_stubs/omarchy-sudo-prompt" <<STUB
#!/bin/bash
printf 'sudo-prompt %s\n' "\$*" >>"$pkg_calls"
STUB
cat >"$pkg_stubs/sudo" <<STUB
#!/bin/bash
printf 'sudo %s\n' "\$*" >>"$pkg_calls"
STUB
chmod +x "$pkg_stubs"/*

pkg_repo="$TMPDIR/pkg-repo"
write_plugin "$pkg_repo" "acme.deps" "Deps"
jq '.packages = { "pacman": ["already-there", "repo-only", "shared-pkg", "base-omarchy-pkg"], "aur": ["aur-only"] }' \
  "$pkg_repo/manifest.json" >"$pkg_repo/manifest.json.tmp"
mv "$pkg_repo/manifest.json.tmp" "$pkg_repo/manifest.json"
git -C "$pkg_repo" init -q
git -C "$pkg_repo" add .
git -C "$pkg_repo" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"

pkg_home="$TMPDIR/pkg-home"
ledger="$pkg_home/.local/state/omarchy/plugin-packages"

# Without --enable, add never installs packages and reports missing ones.
rm -rf "$pkg_home" "$pkg_calls"
printf 'already-there\n' >"$pkg_db"
printf 'already-there\n' >"$pkg_explicit"
output=$(HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-add "$pkg_repo" --yes 2>&1) ||
  fail "plugin add without --enable succeeds with declared packages" "$output"
[[ ! -e $pkg_calls ]] || fail "plugin add without --enable must not install packages" "$(cat "$pkg_calls")"
grep -qF "repo-only" <<<"$output" && grep -qF "aur-only" <<<"$output" ||
  fail "plugin add without --enable lists missing declared packages" "$output"
pass "plugin add without --enable skips installation and reports missing declared packages"

# Generic --enable --yes (without --install-packages) NEVER silently runs root/AUR installs.
rm -rf "$pkg_home" "$pkg_calls"
printf 'already-there\n' >"$pkg_db"
printf 'already-there\n' >"$pkg_explicit"
output=$(HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-add "$pkg_repo" --enable --yes 2>&1) ||
  fail "plugin add --enable --yes succeeds without installing packages" "$output"
[[ ! -e $pkg_calls ]] || fail "--enable --yes without --install-packages must not install AUR/repo packages" "$(cat "$pkg_calls")"
grep -qF -- "--install-packages" <<<"$output" ||
  fail "--enable --yes tells caller how to opt into declared package installation" "$output"
pass "plugin add --enable --yes does not silently execute AUR/pacman installs without --install-packages"

# Explicit --enable --install-packages --yes installs only missing packages and records only newly installed ones in the flat ledger.
rm -rf "$pkg_home" "$pkg_calls"
printf 'already-there\n' >"$pkg_db"
printf 'already-there\n' >"$pkg_explicit"
output=$(HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-add "$pkg_repo" --enable --install-packages --yes 2>&1) ||
  fail "plugin add --enable --install-packages --yes installs missing declared packages" "$output"
grep -qxF "pkg-add repo-only shared-pkg base-omarchy-pkg" "$pkg_calls" ||
  fail "plugin add installs only missing pacman packages" "$(cat "$pkg_calls")"
grep -qxF "aur-add aur-only" "$pkg_calls" ||
  fail "plugin add installs missing AUR packages" "$(cat "$pkg_calls")"
[[ -f $ledger ]] || fail "plugin add records newly installed packages in the flat ledger"
! grep -qxF "already-there" "$ledger" ||
  fail "plugin add must not record packages that were already installed" "$(cat "$ledger")"
grep -qxF "repo-only" "$ledger" && grep -qxF "shared-pkg" "$ledger" && grep -qxF "aur-only" "$ledger" ||
  fail "plugin add records all newly installed packages" "$(cat "$ledger")"
pass "plugin add --enable --install-packages installs only missing packages and tracks only newly installed ones"

# Removing the first plugin demotes only unshared non-base plugin-owned packages,
# keeps shared-pkg in the ledger while acme.other still declares it, and protects
# Omarchy base packages (base-omarchy-pkg).
write_plugin "$pkg_home/.config/omarchy/plugins/acme.other" "acme.other" "Other"
jq '.packages = { "pacman": ["shared-pkg"] }' \
  "$pkg_home/.config/omarchy/plugins/acme.other/manifest.json" >"$pkg_home/.config/omarchy/plugins/acme.other/manifest.json.tmp"
mv "$pkg_home/.config/omarchy/plugins/acme.other/manifest.json.tmp" \
  "$pkg_home/.config/omarchy/plugins/acme.other/manifest.json"
rm -f "$pkg_calls"
output=$(HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-remove acme.deps --yes 2>&1) ||
  fail "plugin remove demotes unused plugin-only packages" "$output"
grep -qE '(^|(sudo-prompt|sudo) .*)pacman -D --asdeps -- repo-only aur-only$' "$pkg_calls" ||
  fail "plugin remove marks only unshared non-base plugin-owned packages as --asdeps" "$(cat "$pkg_calls")"
grep -qxF "shared-pkg" "$ledger" ||
  fail "ledger retains shared-pkg until the last plugin declaring it is removed" "$(cat "$ledger")"
! grep -qxF "base-omarchy-pkg" "$ledger" ||
  fail "default Omarchy packages are dropped from the plugin ledger once no plugin declares them" "$(cat "$ledger")"
pass "plugin remove protects shared, pre-existing, and base Omarchy packages"

# A pacman -Qeq error must abort release without wiping tracked ledger entries.
cat >"$pkg_stubs/pacman" <<'STUB'
#!/bin/bash
if [[ $1 == "-Qeq" ]]; then
  echo "error: failed to initialize alpm library" >&2
  exit 1
fi
exit 0
STUB
chmod +x "$pkg_stubs/pacman"
if HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-packages release >/dev/null 2>&1; then
  fail "release must abort when pacman -Qeq fails"
fi
grep -qxF "shared-pkg" "$ledger" ||
  fail "aborted release on pacman -Qeq failure must preserve ledger intact" "$(cat "$ledger" 2>/dev/null || true)"
cat >"$pkg_stubs/pacman" <<STUB
#!/bin/bash
if [[ \$1 == "-Qeq" ]]; then
  cat "$pkg_explicit" 2>/dev/null || true
  exit 0
fi
printf 'pacman %s\n' "\$*" >>"$pkg_calls"
STUB
chmod +x "$pkg_stubs/pacman"
pass "release preserves ledger if pacman -Qeq fails"

# Removing the second plugin (acme.other) now demotes shared-pkg too.
rm -f "$pkg_calls"
output=$(HOME="$pkg_home" XDG_STATE_HOME="$pkg_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-remove acme.other --yes 2>&1) ||
  fail "removing last plugin sharing a package succeeds" "$output"
grep -qE '(^|(sudo-prompt|sudo) .*)pacman -D --asdeps -- shared-pkg$' "$pkg_calls" ||
  fail "removing last plugin demotes shared-pkg as --asdeps" "$(cat "$pkg_calls")"
pass "removing the last plugin declaring a shared package demotes that package too"

# Explicitly requesting a plugin-tracked package through Omarchy package helpers
# (omarchy-pkg-add, omarchy-pkg-aur-add, omarchy-pkg-install, omarchy-pkg-aur-install,
# and omarchy-pkg-add-curated) unclaims it from the ledger so removing the plugin
# later does not demote it, while plugin-driven installs through the real helpers
# still record newly installed packages in the ledger.
real_pkg_stubs="$TMPDIR/real-pkg-stubs"
mkdir -p "$real_pkg_stubs"
real_pkg_db="$TMPDIR/real-pkg-db"
real_pkg_calls="$TMPDIR/real-pkg-calls"
real_show_done="$TMPDIR/real-show-done"

cat >"$real_pkg_stubs/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$real_pkg_stubs/omarchy-plugin-list" <<'STUB'
#!/bin/bash
echo '[{"id":"acme.obs"}]'
STUB
cat >"$real_pkg_stubs/omarchy-plugin-enable" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$real_pkg_stubs/omarchy-pkg-defaults" <<'STUB'
#!/bin/bash
printf 'base-omarchy-pkg\n'
STUB
cat >"$real_pkg_stubs/pacman" <<STUB
#!/bin/bash
if [[ \$1 == "-Qeq" ]]; then
  cat "$real_pkg_db" 2>/dev/null || true
  exit 0
fi
if [[ \$1 == "-Q" ]]; then
  pkg="\${!#}"
  grep -qxF "\$pkg" "$real_pkg_db" 2>/dev/null
  exit \$?
fi
if [[ \$1 == "-Slq" ]]; then
  printf 'repo-kept-tui\nrepo-kept-tui-2\nfailed-tui\n'
  exit 0
fi
if [[ \$1 == "-S" ]]; then
  printf 'pacman %s\n' "\$*" >>"$real_pkg_calls"
  if [[ \${FAIL_PACMAN:-0} == "1" ]]; then
    exit 1
  fi
  for arg in "\$@"; do
    [[ \$arg == -* ]] && continue
    printf '%s\n' "\$arg" >>"$real_pkg_db"
  done
  exit 0
fi
printf 'pacman %s\n' "\$*" >>"$real_pkg_calls"
STUB
cat >"$real_pkg_stubs/sudo" <<'STUB'
#!/bin/bash
if [[ $1 == "/usr/bin/pacman" ]]; then
  shift
  exec pacman "$@"
fi
exec "$@"
STUB
cat >"$real_pkg_stubs/yay" <<STUB
#!/bin/bash
if [[ \$1 == "-Slqa" ]]; then
  printf 'aur-kept-tui\naur-kept-tui-2\nfailed-aur-tui\n'
  exit 0
fi
printf 'yay %s\n' "\$*" >>"$real_pkg_calls"
if [[ \${FAIL_YAY:-0} == "1" ]]; then
  exit 1
fi
for arg in "\$@"; do
  [[ \$arg == -* || \$arg == "omarchy-sudo-prompt" || \$arg == "pkexec" || -z \$arg ]] && continue
  pkg="\${arg#aur/}"
  printf '%s\n' "\$pkg" >>"$real_pkg_db"
done
exit 0
STUB
cat >"$real_pkg_stubs/omarchy-sudo-prompt" <<STUB
#!/bin/bash
printf 'sudo-prompt %s\n' "\$*" >>"$real_pkg_calls"
if [[ \${FAIL_SUDO_PROMPT:-0} == "1" ]]; then
  exit 1
fi
if [[ \$1 == "/usr/bin/pacman" ]]; then
  shift
  exec pacman "\$@"
fi
exit 0
STUB
cat >"$real_pkg_stubs/fzf" <<'STUB'
#!/bin/bash
printf '%s\n' "${FZF_PICK:?}"
STUB
cat >"$real_pkg_stubs/omarchy-show-done" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >"$real_show_done"
STUB
chmod +x "$real_pkg_stubs"/*

unclaim_repo="$TMPDIR/unclaim-repo"
write_plugin "$unclaim_repo" "acme.obs" "OBS Plugin"
jq '.packages = { "pacman": ["repo-only", "repo-kept-cli", "repo-kept-tui", "repo-kept-tui-2", "queued-already", "queued-mixed", "failed-cli", "failed-tui"], "aur": ["aur-only", "aur-kept-cli", "aur-kept-tui", "aur-kept-tui-2", "failed-aur-cli", "failed-aur-tui"] }' \
  "$unclaim_repo/manifest.json" >"$unclaim_repo/manifest.json.tmp"
mv "$unclaim_repo/manifest.json.tmp" "$unclaim_repo/manifest.json"
git -C "$unclaim_repo" init -q
git -C "$unclaim_repo" add .
git -C "$unclaim_repo" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"

unclaim_home="$TMPDIR/unclaim-home"
unclaim_ledger="$unclaim_home/.local/state/omarchy/plugin-packages"
rm -rf "$unclaim_home" "$real_pkg_calls" "$real_show_done"
: >"$real_pkg_db"

# 1. Plugin-driven install through the REAL omarchy-pkg-add and omarchy-pkg-aur-add
# still records newly installed packages in the ledger.
output=$(HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-add "$unclaim_repo" --enable --install-packages --yes </dev/null 2>&1) ||
  fail "plugin add through real pkg-add/pkg-aur-add succeeds" "$output"
for pkg in repo-only repo-kept-cli repo-kept-tui repo-kept-tui-2 queued-already queued-mixed failed-cli failed-tui \
  aur-only aur-kept-cli aur-kept-tui aur-kept-tui-2 failed-aur-cli failed-aur-tui; do
  grep -qxF "$pkg" "$unclaim_ledger" ||
    fail "plugin-driven install through real pkg helpers must record $pkg in ledger" "$(cat "$unclaim_ledger" 2>/dev/null || true)"
done
pass "plugin-driven installs through real omarchy-pkg-add and omarchy-pkg-aur-add stay tracked in ledger"

# 2. Explicitly asking to install already-installed packages via CLI, multi-select TUI, and deferred queue unclaims them.
rm -f "$real_pkg_calls"
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add repo-kept-cli
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-aur-add aur-kept-cli </dev/null
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FZF_PICK=$'repo-kept-tui\nrepo-kept-tui-2' PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-install
[[ $(cat "$real_show_done") == "0" ]] || fail "omarchy-pkg-install forwards exit 0 to omarchy-show-done"
grep -qxF "pacman -S --noconfirm -- repo-kept-tui repo-kept-tui-2" "$real_pkg_calls" ||
  fail "multi-select omarchy-pkg-install passes all packages after -- to pacman" "$(cat "$real_pkg_calls")"
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FZF_PICK=$'aur-kept-tui\naur-kept-tui-2' PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-aur-install
[[ $(cat "$real_show_done") == "0" ]] || fail "omarchy-pkg-aur-install forwards exit 0 to omarchy-show-done"
grep -qxF "yay --sudo omarchy-sudo-prompt --sudoflags  -S --noconfirm -- aur/aur-kept-tui aur/aur-kept-tui-2" "$real_pkg_calls" ||
  fail "multi-select omarchy-pkg-aur-install prefixes every package with aur/ after --" "$(cat "$real_pkg_calls")"

# Deferred queue flush: all-already-installed flush and mixed-missing flush both unclaim queued packages.
defer_queue="$TMPDIR/defer-queue"
printf 'queued-already\n' >"$defer_queue"
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  OMARCHY_PKG_QUEUE_FILE="$defer_queue" PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add
[[ ! -s $defer_queue ]] || fail "all-installed deferred queue flush empties queue"
printf 'queued-mixed\nqueued-new-pkg\n' >"$defer_queue"
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  OMARCHY_PKG_QUEUE_FILE="$defer_queue" PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add
[[ ! -s $defer_queue ]] || fail "mixed deferred queue flush empties queue"

# 3. Failed CLI and TUI installs must NOT unclaim tracked packages.
if HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FAIL_PACMAN=1 PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add failed-cli missing-repo-pkg >/dev/null 2>&1; then
  fail "failed omarchy-pkg-add must exit non-zero"
fi
if HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FAIL_YAY=1 PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-aur-add failed-aur-cli missing-aur-pkg </dev/null >/dev/null 2>&1; then
  fail "failed omarchy-pkg-aur-add must exit non-zero"
fi
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FAIL_SUDO_PROMPT=1 FZF_PICK="failed-tui" PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-install
[[ $(cat "$real_show_done") == "1" ]] || fail "failed omarchy-pkg-install forwards exit 1 to omarchy-show-done"
HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  FAIL_YAY=1 FZF_PICK="failed-aur-tui" PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-aur-install
[[ $(cat "$real_show_done") == "1" ]] || fail "failed omarchy-pkg-aur-install forwards exit 1 to omarchy-show-done"

for kept_pkg in repo-kept-cli repo-kept-tui repo-kept-tui-2 queued-already queued-mixed aur-kept-cli aur-kept-tui aur-kept-tui-2; do
  ! grep -qxF "$kept_pkg" "$unclaim_ledger" ||
    fail "explicitly installed $kept_pkg must be removed from plugin ledger" "$(cat "$unclaim_ledger")"
done
for still_tracked in repo-only failed-cli failed-tui aur-only failed-aur-cli failed-aur-tui; do
  grep -qxF "$still_tracked" "$unclaim_ledger" ||
    fail "failed or untouched install must keep $still_tracked in plugin ledger" "$(cat "$unclaim_ledger")"
done

# 4. Symlinked STATE_DIR is ignored safely without mutating the target.
symlink_target="$TMPDIR/symlink-state-target"
symlink_home="$TMPDIR/symlink-home"
mkdir -p "$symlink_target" "$symlink_home/.local/state"
printf 'keep-me\n' >"$symlink_target/plugin-packages"
ln -s "$symlink_target" "$symlink_home/.local/state/omarchy"
HOME="$symlink_home" XDG_STATE_HOME="$symlink_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-packages unclaim -- keep-me
grep -qxF "keep-me" "$symlink_target/plugin-packages" ||
  fail "unclaim must never follow a symlinked state directory"

# 5. Curated package helper unclaims both already-installed and post-install packages (and not on failure).
if (( EUID != 0 )); then
  cat >"$real_pkg_stubs/pkexec" <<STUB
#!/bin/bash
if [[ \${FAIL_PKEXEC:-0} == "1" ]]; then
  exit 1
fi
for arg in "\$@"; do
  [[ \$arg == -* || \$arg == "/usr/bin/pacman" ]] && continue
  printf '%s\n' "\$arg" >>"$real_pkg_db"
done
exit 0
STUB
  chmod +x "$real_pkg_stubs/pkexec"

  printf 'curated-kept\n' >>"$real_pkg_db"
  printf 'curated-kept\ncurated-post\ncurated-fail\n' >>"$unclaim_ledger"
  HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
    PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add-curated curated-kept </dev/null
  HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
    PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add-curated curated-post </dev/null
  if HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
    FAIL_PKEXEC=1 PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-pkg-add-curated curated-fail </dev/null >/dev/null 2>&1; then
    fail "failed omarchy-pkg-add-curated must exit non-zero"
  fi
  ! grep -qxF "curated-kept" "$unclaim_ledger" && ! grep -qxF "curated-post" "$unclaim_ledger" ||
    fail "omarchy-pkg-add-curated must unclaim already-installed and newly installed packages" "$(cat "$unclaim_ledger")"
  grep -qxF "curated-fail" "$unclaim_ledger" ||
    fail "failed omarchy-pkg-add-curated must keep package in plugin ledger" "$(cat "$unclaim_ledger")"
  # Remove synthetic curated-fail entry before checking plugin removal below.
  HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
    PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-packages unclaim -- curated-fail
else
  skip "omarchy-pkg-add-curated unclaim path requires an unprivileged caller"
fi

# 6. Removing the plugin demotes only the still-tracked packages, never user-claimed ones.
rm -f "$real_pkg_calls"
output=$(HOME="$unclaim_home" XDG_STATE_HOME="$unclaim_home/.local/state" OMARCHY_PATH="$ROOT" \
  PATH="$real_pkg_stubs:$ROOT/bin:$PATH" omarchy-plugin-remove acme.obs --yes 2>&1) ||
  fail "plugin remove after explicit user installs succeeds" "$output"
grep -qE '(^|(sudo-prompt|sudo) .*)pacman -D --asdeps -- repo-only failed-cli failed-tui aur-only failed-aur-cli failed-aur-tui$' "$real_pkg_calls" ||
  fail "plugin remove must demote only remaining plugin-only packages, never user-claimed ones" "$(cat "$real_pkg_calls")"
[[ ! -e $unclaim_ledger ]] || fail "ledger is removed once all tracked packages are released" "$(cat "$unclaim_ledger")"
pass "explicitly installing plugin-tracked packages via Omarchy helpers protects them from plugin removal"
