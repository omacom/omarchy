#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "plugin registry contract test"
require_command inotifywait

qml_fixture_scratch
plugins_dir="$QML_FIXTURE_TMP/home/.config/omarchy/plugins"
hold="$QML_FIXTURE_TMP/hold-watcher"

write_manifest() { # dir id name
  mkdir -p "$1"
  printf '{"schemaVersion":1,"id":"%s","name":"%s","version":"1.0.0","kinds":["service"],"entryPoints":{"service":"Service.qml"}}\n' \
    "$2" "$3" >"$1/manifest.json"
}
write_manifest "$plugins_dir/acme.plain" acme.plain Before

# The real inotifywait, except that it doesn't start while $hold exists.
cat >"$QML_FIXTURE_TMP/bin/inotifywait" <<STUB
#!/bin/bash
if [[ -e "$hold" ]]; then
  touch "$hold.waiting"
  while [[ -e "$hold" ]]; do sleep 0.05; done
fi
exec "$(command -v inotifywait)" "\$@"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/inotifywait"

run_qml_fixture plugin-registry "plugin registry contract checks pass" services Commons

# The fixture's registry is still running, with its watcher on the scratch plugins
# directory. Link plugins into it and edit them where they really live, beside a
# link the watcher can't read.
mkdir -p "$QML_FIXTURE_TMP/checkout" "$plugins_dir/.sources/inside"
mkdir -m 000 "$QML_FIXTURE_TMP/unreadable"
ln -s "$QML_FIXTURE_TMP/unreadable" "$plugins_dir/acme.unreadable"

changes() {
  grep -c "local plugin changed: $1\$" "$QML_FIXTURE_LOG" || true
}

check_edits() {
  local target=$1 id="acme.${1##*/}" before
  for _ in {1..50}; do
    pgrep -f "inotifywait.* $plugins_dir/$id " >/dev/null && break
    sleep 0.1
  done

  # The watcher shows up just before its watches do, so keep editing for a moment.
  before=$(changes "$id")
  for _ in {1..30}; do
    printf 'edited\n' >"$target/Model.js"
    sleep 0.1
    (( $(changes "$id") > before )) && break
  done
  (( $(changes "$id") > before )) || fail "editing linked plugin $id is reported" "$(<"$QML_FIXTURE_LOG")"
  pass "editing linked plugin $id is reported"
}

for target in "$QML_FIXTURE_TMP/checkout" "$plugins_dir/.sources/inside"; do
  ln -s "$target" "$plugins_dir/acme.${target##*/}"
  check_edits "$target"
done

# Linking a plugin replaces the watcher. Hold the new one back until the scan for
# the link is over, so only a scan after its watches are up can see the edit.
scanned_since_link() {
  awk -v want=" $1( |\$)" '/local plugin changed: acme.held$/ { linked = 1; next }
    linked && /plugins scanned:/ && $0 ~ want { found = 1 }
    END { exit !found }' "$QML_FIXTURE_LOG"
}

write_manifest "$QML_FIXTURE_TMP/held" acme.held Held
touch "$hold"
ln -s "$QML_FIXTURE_TMP/held" "$plugins_dir/acme.held"
for _ in {1..100}; do
  [[ -e $hold.waiting ]] && scanned_since_link "acme.held=Held" && break
  sleep 0.1
done
[[ -e $hold.waiting ]] && scanned_since_link "acme.held=Held" ||
  fail "linking a plugin scans it and replaces the watcher" "$(<"$QML_FIXTURE_LOG")"

write_manifest "$plugins_dir/acme.plain" acme.plain After
rm "$hold"
for _ in {1..100}; do
  scanned_since_link "acme.plain=After" && break
  sleep 0.1
done
scanned_since_link "acme.plain=After" ||
  fail "a manifest changed while the watcher restarts is picked up" "$(<"$QML_FIXTURE_LOG")"
pass "a manifest changed while the watcher restarts is picked up"

# A second link can arrive after the watcher chose its paths but before it started.
rm "$hold.waiting"
touch "$hold"
mv "$plugins_dir/acme.held" "$QML_FIXTURE_TMP/removed"
for _ in {1..100}; do
  [[ -e $hold.waiting ]] && break
  sleep 0.1
done
[[ -e $hold.waiting ]] || fail "removing a plugin replaces the watcher"
mkdir "$QML_FIXTURE_TMP/late"
ln -s "$QML_FIXTURE_TMP/late" "$plugins_dir/acme.late"
rm "$hold"
check_edits "$QML_FIXTURE_TMP/late"
