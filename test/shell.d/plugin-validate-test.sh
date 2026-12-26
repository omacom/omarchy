#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# A plugin folder with whatever kinds and entry points the case needs. Every
# entry point named gets a file, so a rejection is about the manifest and not a
# missing QML file.
write_plugin() {
  local name="$1" kinds="$2" entry_points="$3" bar_widget="${4:-null}"
  local dir="$TMPDIR/$name"
  local entry

  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "acme.$name",
  "name": "Acme $name",
  "version": "1.0.0",
  "kinds": $kinds,
  "entryPoints": $entry_points,
  "barWidget": $bar_widget
}
JSON

  while IFS= read -r entry; do
    [[ -n $entry ]] || continue
    touch "$dir/$entry"
  done < <(jq -r '.[]' <<<"$entry_points")

  printf '%s\n' "$dir"
}

validate() {
  OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-plugin-validate" "$1" 2>&1
}

# Every kind the shell knows how to load names the entry point it loads from.
# Declaring the kind without it installs a plugin that does nothing at all.
while IFS=: read -r kind entry_point; do
  dir=$(write_plugin "wants-$kind" "[\"$kind\"]" "{\"$entry_point\": \"Entry.qml\"}")
  validate "$dir" >/dev/null || fail "validate accepts $kind with its $entry_point entry point"
  pass "validate accepts $kind with its $entry_point entry point"

  # Swap in an entry point the kind does not read, so the manifest is otherwise
  # complete and only the promised one is missing.
  other_key="service"
  [[ $entry_point == "service" ]] && other_key="panel"
  dir=$(write_plugin "missing-$kind" "[\"$kind\"]" "{\"$other_key\": \"Entry.qml\"}")
  output=$(validate "$dir") && fail "validate refuses $kind without its $entry_point entry point" "$output"
  grep -qF "kind '$kind' requires an 'entryPoints.$entry_point' to load" <<<"$output" \
    || fail "validate names the entry point $kind is missing" "$output"
  pass "validate refuses $kind without its $entry_point entry point"
done <<'KINDS'
bar:bar
bar-widget:barWidget
menu:menu
overlay:overlay
panel:panel
service:service
KINDS

# A plugin that is both a bar and a widget owes an entry point for each.
dir=$(write_plugin "both" '["bar","bar-widget"]' '{"bar": "Bar.qml", "barWidget": "Widget.qml"}')
validate "$dir" >/dev/null || fail "validate accepts a plugin that satisfies every kind it declares"
pass "validate accepts a plugin that satisfies every kind it declares"

dir=$(write_plugin "half" '["bar","bar-widget"]' '{"bar": "Bar.qml"}')
output=$(validate "$dir") && fail "validate refuses a plugin that satisfies only one of its kinds" "$output"
grep -qF "kind 'bar-widget' requires" <<<"$output" \
  || fail "validate names the unsatisfied kind" "$output"
pass "validate refuses a plugin that satisfies only one of its kinds"

# A widget can choose its default bar section, but no other section name.
for section in left centerBegin center centerEnd tray right; do
  dir=$(write_plugin "defaults-$section" '["bar-widget"]' '{"barWidget": "Widget.qml"}' "{\"defaultSection\": \"$section\"}")
  validate "$dir" >/dev/null || fail "validate accepts $section as a default bar widget section"
  pass "validate accepts $section as a default bar widget section"
done

dir=$(write_plugin "defaults-bottom" '["bar-widget"]' '{"barWidget": "Widget.qml"}' '{"defaultSection": "bottom"}')
output=$(validate "$dir") && fail "validate refuses an invalid default bar widget section" "$output"
grep -qF "'barWidget.defaultSection' must be left, centerBegin, center, centerEnd, tray, or right" <<<"$output" \
  || fail "validate explains the default bar widget section contract" "$output"
pass "validate refuses an invalid default bar widget section"

# A kind the table does not cover is left alone rather than guessed at, so an
# unknown kind is not turned into a demand for an entry point nobody reads.
dir=$(write_plugin "unknown" '["future-thing"]' '{"service": "Entry.qml"}')
validate "$dir" >/dev/null || fail "validate leaves a kind it does not know alone"
pass "validate leaves a kind it does not know alone"

# The check reports the manifest, so a path that does not resolve still gets the
# more specific complaint it had before.
dir="$TMPDIR/ghost"
mkdir -p "$dir"
cat >"$dir/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.ghost",
  "name": "Acme Ghost",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": { "bar": "Missing.qml" }
}
JSON
output=$(validate "$dir") && fail "validate refuses an entry point file that is not there" "$output"
grep -qF "entry point file not found" <<<"$output" \
  || fail "validate reports a missing file as a missing file" "$output"
pass "validate refuses an entry point file that is not there"

# The shell loads whatever lands in the plugin folder, so an update that fails
# validation must never land there, not even until it is rolled back.
upstream="$TMPDIR/upstream"
installed="$TMPDIR/home/.config/omarchy/plugins/acme.widget"
mkdir -p "$upstream" "$TMPDIR/stubs"
printf '#!/bin/bash\n' >"$TMPDIR/stubs/omarchy-shell"
chmod +x "$TMPDIR/stubs/omarchy-shell"
upstream_git() { git -C "$upstream" -c user.name=Test -c user.email=test@example.invalid "$@"; }
printf '%s\n' '{"schemaVersion":1,"id":"acme.widget","name":"W","version":"1","kinds":["bar-widget"],"entryPoints":{"barWidget":"Widget.qml"}}' >"$upstream/manifest.json"
printf 'Item {}\n' >"$upstream/Widget.qml"
upstream_git init -q
upstream_git add .
upstream_git commit -qm good
git clone -q "$upstream" "$installed"
upstream_git rm -q Widget.qml
upstream_git commit -qm bad
output=$(HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes 2>&1) &&
  fail "plugin update refuses a version that fails validation" "$output"
[[ $(git -C "$installed" reflog | wc -l) == 1 && -f $installed/Widget.qml ]] ||
  fail "a rejected update never reaches the plugin folder" "$output"
# export-ignore only affects git archive, so it must not hide a file from the check.
printf 'Widget.qml export-ignore\n' >"$upstream/.gitattributes"
printf 'Item { visible: false }\n' >"$upstream/Widget.qml"
upstream_git add .
upstream_git commit -qm fixed
output=$(HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes 2>&1) ||
  fail "plugin update accepts a valid version" "$output"
grep -q visible "$installed/Widget.qml" || fail "a valid update is installed" "$output"
pass "an update is validated before it reaches the plugin folder"

# A release of data files alone changes no code, but the shell reloads a plugin
# when its manifest.json changes, so the update marks it, without making git
# report a local change or refuse the next update.
before=$(stat -c %Z "$installed/manifest.json")
sleep 1.1
printf '{}\n' >"$upstream/data.json"
upstream_git add .
upstream_git commit -qm data
output=$(HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes 2>&1) ||
  fail "plugin update installs a release of data files" "$output"
[[ -f $installed/data.json && $(stat -c %Z "$installed/manifest.json") != "$before" ]] ||
  fail "a data-only update marks the plugin for reload" "$output"
[[ -z $(git -C "$installed" status --porcelain) ]] || fail "a data-only update leaves no local change" "$output"
upstream_git commit -q --allow-empty -m next
printf '{"a":1}\n' >"$upstream/data.json"
upstream_git commit -qam data2
HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes >/dev/null 2>&1 ||
  fail "the update after a data-only update goes through"
pass "a data-only update marks the plugin for reload and leaves git clean"

next="$TMPDIR/home/.config/omarchy/plugins/acme.zulu"
git clone -q "$upstream" "$next"

# When the update cannot be checked, say so and keep the installed version.
printf '{"b":2}\n' >"$upstream/data.json"
upstream_git commit -qam data3
head_before=$(git -C "$installed" rev-parse HEAD)
output=$(HOME="$TMPDIR/home" TMPDIR="$TMPDIR/missing" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes 2>&1) &&
  fail "plugin update fails without a temporary folder" "$output"
grep -qF "temporary folder" <<<"$output" && ! grep -qF "failed validation" <<<"$output" ||
  fail "plugin update says why it could not check the update" "$output"
[[ $(git -C "$installed" rev-parse HEAD) == "$head_before" ]] || fail "no temporary folder keeps the installed version" "$output"
real_git=$(command -v git)
printf '#!/bin/bash\n[[ " $* " == *" checkout-index "* ]] && exit 1\nexec %s "$@"\n' "$real_git" >"$TMPDIR/stubs/git"
chmod +x "$TMPDIR/stubs/git"
output=$(HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes 2>&1) &&
  fail "plugin update fails when the update cannot be unpacked" "$output"
grep -qF "cannot unpack" <<<"$output" && ! grep -qF "failed validation" <<<"$output" ||
  fail "plugin update says it could not unpack the update" "$output"
[[ $(git -C "$installed" rev-parse HEAD) == "$head_before" ]] || fail "an unpack failure keeps the installed version" "$output"
rm "$TMPDIR/stubs/git"
pass "an update that cannot be checked says so and keeps the installed version"

# Give the updater its own foreground group for Ctrl-C during the first validation.
cat >"$TMPDIR/stubs/omarchy-plugin-validate" <<'STUB'
#!/bin/bash
if mkdir "$HOME/interrupted" 2>/dev/null; then
  kill -INT 0
fi
STUB
chmod +x "$TMPDIR/stubs/omarchy-plugin-validate"
rc=0
HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" setsid -w env --default-signal=INT omarchy-plugin-update --yes >"$TMPDIR/interrupt.log" 2>&1 || rc=$?
[[ $rc == 130 && $(git -C "$installed" rev-parse HEAD) == "$head_before" && $(git -C "$next" rev-parse HEAD) == "$head_before" ]] ||
  fail "interrupting validation stops all plugin updates" "$(cat "$TMPDIR/interrupt.log")"
rm "$TMPDIR/stubs/omarchy-plugin-validate"
pass "interrupting validation stops all plugin updates"

# An incoming tracked file must not overwrite runtime data Git ignores.
echo 'state.json' >>"$installed/.git/info/exclude"
echo 'local' >"$installed/state.json"
echo 'default' >"$upstream/state.json"
upstream_git add state.json
upstream_git commit -qm 'Ship initial state'
HOME="$TMPDIR/home" PATH="$TMPDIR/stubs:$ROOT/bin:$PATH" omarchy-plugin-update acme.widget --yes >/dev/null 2>&1 &&
  fail "plugin update accepted a collision with ignored state"
[[ $(<"$installed/state.json") == "local" ]] || fail "the update overwrote ignored plugin state"
pass "plugin update protects ignored local data"
