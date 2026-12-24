#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "plugin registry contract test"

run_qml_fixture plugin-registry "plugin registry contract checks pass" services Commons

# The fixture's registry is still running, with its watcher on the scratch plugins
# directory. Link plugins into it and edit them where they really live, beside a
# link the watcher can't read.
require_command inotifywait
plugins_dir="$QML_FIXTURE_TMP/home/.config/omarchy/plugins"
mkdir -p "$QML_FIXTURE_TMP/checkout" "$plugins_dir/.sources/inside"
mkdir -m 000 "$QML_FIXTURE_TMP/unreadable"
ln -s "$QML_FIXTURE_TMP/unreadable" "$plugins_dir/acme.unreadable"

changes() {
  grep -c "local plugin changed: $1\$" "$QML_FIXTURE_LOG" || true
}

for target in "$QML_FIXTURE_TMP/checkout" "$plugins_dir/.sources/inside"; do
  id="acme.${target##*/}"
  ln -s "$target" "$plugins_dir/$id"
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
done
