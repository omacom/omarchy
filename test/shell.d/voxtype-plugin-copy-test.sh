#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$test_tmp/config"
src="$test_tmp/packaged/io.voxtype.settings"
mkdir -p "$HOME" "$src/components" "$XDG_CONFIG_HOME/omarchy/plugins"
printf '%s\n' '{"schemaVersion":1,"id":"io.voxtype.settings"}' >"$src/manifest.json"
printf '%s\n' 'import QtQuick' >"$src/components/Panel.qml"
ln -s "$src" "$XDG_CONFIG_HOME/omarchy/plugins/io.voxtype.settings"

OMARCHY_VOXTYPE_PLUGIN_SRC="$src" "$ROOT/bin/omarchy-voxtype-plugin-copy"

dest="$XDG_CONFIG_HOME/omarchy/plugins/io.voxtype.settings"
[[ -d $dest && ! -L $dest ]] || fail "the Voxtype settings plugin is a real directory"
[[ -f $dest/manifest.json && -f $dest/components/Panel.qml ]] ||
  fail "the copied Voxtype plugin keeps its manifest and components"
pass "the packaged Voxtype settings plugin is copied into the user plugin folder"

OMARCHY_VOXTYPE_PLUGIN_SRC="$src" "$ROOT/bin/omarchy-voxtype-plugin-copy"
[[ -d $dest && ! -L $dest ]] || fail "a copied Voxtype plugin stays a real directory"
pass "copying the Voxtype plugin again leaves the real directory in place"

grep -F 'omarchy-voxtype-plugin-copy' "$ROOT/shell/services/PluginRegistry.qml" >/dev/null ||
  fail "the shell copies the Voxtype plugin when it prepares the plugin folder"
pass "the shell copies the Voxtype plugin when it prepares the plugin folder"
