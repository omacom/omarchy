#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/base-test.sh"
require_command node
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
export HOME="$test_dir" OPENCODE_CONFIG_DIR="$test_dir/config" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$test_dir/runtime"
mkdir -p "$HOME/.local/state/omarchy/current/theme" "$OPENCODE_CONFIG_DIR" "$XDG_RUNTIME_DIR"
printf '{}\n' >"$HOME/.local/state/omarchy/current/theme/opencode.json"
printf '{"theme":{"name":"custom","mode":"dark"},"plugins":["./herdr-opencode"]}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode"
jq -e '.theme == {name:"custom",mode:"dark"} and .plugins[0] == "./herdr-opencode" and (.plugins | length) == 2' "$OPENCODE_CONFIG_DIR/cli.json" >/dev/null
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
jq -e '.theme == {name:"omarchy",mode:"dark"} and (.plugins | length) == 2' "$OPENCODE_CONFIG_DIR/cli.json" >/dev/null
node --input-type=module <<'JS'
import fs from 'node:fs'
import path from 'node:path'
import assert from 'node:assert/strict'
import { pathToFileURL } from 'node:url'
const plugin = (await import(pathToFileURL(process.env.OPENCODE_CONFIG_DIR + '/omarchy-theme/tui.js'))).default
assert.equal(plugin.id, 'omarchy-theme')
let refreshes = 0
const listener = () => refreshes++
process.on('SIGUSR2', listener)
const cleanup = plugin.setup()
const dir = path.join(process.env.OPENCODE_CONFIG_DIR, 'themes')
// fs.watch plus the plugin's debounce is timing-based; poll for the refresh
// with a generous deadline instead of fixed sleeps that flake on busy CI.
const waitForRefresh = async (want) => {
  const deadline = Date.now() + 5000
  while (refreshes < want && Date.now() < deadline)
    await new Promise(resolve => setTimeout(resolve, 25))
}
fs.writeFileSync(path.join(dir, 'temporary'), '{}')
fs.renameSync(path.join(dir, 'temporary'), path.join(dir, 'omarchy.json'))
await waitForRefresh(1)
// A duplicate refresh would land within the plugin's debounce window after
// the first; give it that long to appear before asserting exactly one.
await new Promise(resolve => setTimeout(resolve, 600))
assert.equal(refreshes, 1, 'atomic replacement triggers one debounced local refresh')
cleanup()
fs.writeFileSync(path.join(dir, 'omarchy.json'), '{}')
await new Promise(resolve => setTimeout(resolve, 400))
assert.equal(refreshes, 1, 'disposed plugin stops watching')
process.off('SIGUSR2', listener)
JS
pass "OpenCode 2 theme activation, opt-out, Herdr preservation and watcher cleanup"

# A symlinked cli.json must stay a symlink so later dotfiles edits reach OpenCode.
dotfiles="$test_dir/dotfiles"
mkdir -p "$dotfiles"
printf '{"theme":{"name":"dotfiles","mode":"light"}}\n' >"$dotfiles/cli.json"
rm "$OPENCODE_CONFIG_DIR/cli.json"
ln -s "$dotfiles/cli.json" "$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
[[ -L $OPENCODE_CONFIG_DIR/cli.json ]] || fail "theme sync must preserve a symlinked cli.json"
jq -e '.theme.name == "omarchy" and .theme.mode == "light"' "$dotfiles/cli.json" >/dev/null
pass "theme sync updates a symlinked cli.json without replacing the link"

rm "$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
jq -e '.theme.name == "omarchy" and (.plugins | length) == 1' "$OPENCODE_CONFIG_DIR/cli.json" >/dev/null
pass "fresh OpenCode 2 activation creates its configuration"

rm "$OPENCODE_CONFIG_DIR/cli.json"
printf '{"theme":"custom","keybinds":{}}\n' >"$OPENCODE_CONFIG_DIR/tui.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
[[ ! -f $OPENCODE_CONFIG_DIR/cli.json ]] || fail "legacy preferences must migrate before cli.json is created"
pass "activation leaves legacy preference migration to OpenCode"

rm "$OPENCODE_CONFIG_DIR/tui.json"
mkdir -p "$HOME/.local/state/opencode"
printf '{"theme":"custom"}\n' >"$HOME/.local/state/opencode/kv.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
[[ ! -f $OPENCODE_CONFIG_DIR/cli.json ]] || fail "legacy state-file preferences must migrate before cli.json is created"
pass "activation leaves legacy state-file preference migration to OpenCode"
rm "$HOME/.local/state/opencode/kv.json"

# cli.json is JSONC: comments and trailing commas are valid there and must
# not abort the sync (or the migration that calls it with --activate).
printf '{\n  // user comment\n  "theme": {"name": "custom", "mode": "dark",},\n  "plugins": ["./herdr-opencode",],\n}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
grep -Fq '"name": "omarchy"' "$OPENCODE_CONFIG_DIR/cli.json" &&
  grep -Fq '"./herdr-opencode","'"$OPENCODE_CONFIG_DIR"'/omarchy-theme"' "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "theme sync accepts a JSONC cli.json" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync accepts a JSONC cli.json with comments and trailing commas"

# A read-only cli.json (e.g. symlinked into a Home Manager store profile)
# cannot be written through; skipping it must not fail the sync either.
printf '{"theme":{"name":"custom"}}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
chmod 444 "$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
[[ $(jq -r .theme.name "$OPENCODE_CONFIG_DIR/cli.json") == "custom" ]] ||
  fail "theme sync skips a read-only cli.json without changing it" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
chmod 644 "$OPENCODE_CONFIG_DIR/cli.json"
pass "theme sync skips a read-only cli.json without failing"

printf '{invalid json\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
grep -Fxq '{invalid json' "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "theme sync leaves an unparseable cli.json alone" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync skips an unparseable cli.json without failing"

# A trailing comma followed by a comment is still a trailing comma.
printf '{\n  "theme": {"name": "custom"},\n  "plugins": ["./herdr-opencode", /* keep this */]\n}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
grep -Fq '"name": "omarchy"' "$OPENCODE_CONFIG_DIR/cli.json" &&
  grep -Fq '"./herdr-opencode", /* keep this */' "$OPENCODE_CONFIG_DIR/cli.json" &&
  grep -Fq "$OPENCODE_CONFIG_DIR/omarchy-theme" "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "theme sync activates past a trailing comma and comment" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync activates past a trailing comma followed by a comment"

# An already-registered cli.json is left byte-for-byte alone on later
# switches, comments and commented-out entries included.
printf '{\n  // "plugins": ["./disabled-later"],\n  "theme": {"name": "omarchy"},\n  "plugins": ["./herdr-opencode", "%s/omarchy-theme"]\n}\n' "$OPENCODE_CONFIG_DIR" >"$OPENCODE_CONFIG_DIR/cli.json"
cp "$OPENCODE_CONFIG_DIR/cli.json" "$test_dir/cli.before"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
cmp "$test_dir/cli.before" "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "theme sync leaves an already-registered cli.json untouched" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync preserves comments when cli.json is already registered"

# First registration rewrites are surgical: comments and commented-out
# entries elsewhere in the file survive an activate that changes settings.
printf '{\n  // "plugins": ["./disabled-later"],\n  "theme": {"name": "custom", "mode": "dark"},\n  "plugins": ["./herdr-opencode"] // trailing note\n}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
grep -Fxq '  // "plugins": ["./disabled-later"],' "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "first activation preserves commented-out entries" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
grep -Fq '// trailing note' "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "first activation preserves trailing comments" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
grep -Fq '"name": "omarchy"' "$OPENCODE_CONFIG_DIR/cli.json" &&
  grep -Fq '"mode": "dark"' "$OPENCODE_CONFIG_DIR/cli.json" &&
  grep -Fq '"./herdr-opencode", "'"$OPENCODE_CONFIG_DIR"'/omarchy-theme"' "$OPENCODE_CONFIG_DIR/cli.json" ||
  fail "first activation registers the theme past comments" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "first activation preserves cli.json comments"

# A read-only config directory (e.g. the whole opencode dir symlinked into
# a Home Manager store profile) cannot take the synced files; skipping it
# must not fail the sync or the calling migration.
ro_config="$test_dir/ro-config"
mkdir -p "$ro_config"
chmod 555 "$ro_config"
OPENCODE_CONFIG_DIR="$ro_config" bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
rc=$?
chmod 755 "$ro_config"
(( rc == 0 )) || fail "theme sync skips a read-only config directory without failing"
pass "theme sync skips a read-only config directory without failing"

# A cli.json symlink into a missing directory (dotfiles repo not checked
# out yet) cannot be resolved; skipping it must not fail the sync or the
# calling migration, whose retry could never create that directory.
rm -f "$OPENCODE_CONFIG_DIR/cli.json"
ln -s "$test_dir/not-checked-out/cli.json" "$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
[[ -L $OPENCODE_CONFIG_DIR/cli.json && ! -e $test_dir/not-checked-out/cli.json ]] ||
  fail "theme sync skips a cli.json link into a missing directory" "$(readlink "$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync skips a cli.json link into a missing directory without failing"

# An empty cli.json gains both members without a trailing comma: the
# result must stay strict JSON for jq-based consumers.
rm "$OPENCODE_CONFIG_DIR/cli.json"
printf '{}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
jq -e '.theme == {name:"omarchy"} and (.plugins | length) == 1' "$OPENCODE_CONFIG_DIR/cli.json" >/dev/null ||
  fail "theme sync activates an empty cli.json as strict JSON" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync activates an empty cli.json as strict JSON"

# A legacy string theme is replaced by the omarchy object on activation.
printf '{"theme":"custom"}\n' >"$OPENCODE_CONFIG_DIR/cli.json"
bash "$ROOT/bin/omarchy-theme-set-opencode" --activate
jq -e '.theme == {name:"omarchy"} and (.plugins | length) == 1' "$OPENCODE_CONFIG_DIR/cli.json" >/dev/null ||
  fail "theme sync activates past a string theme" "$(<"$OPENCODE_CONFIG_DIR/cli.json")"
pass "theme sync activates past a string theme"
