#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
REGISTRY="$ROOT/shell/services/PluginRegistry.qml"
OMARCHY_BAR="$ROOT/bin/omarchy-bar"

[[ -f "$REGISTRY" ]] || { echo "FAIL: missing $REGISTRY"; exit 1; }
[[ -f "$OMARCHY_BAR" ]] || { echo "FAIL: missing $OMARCHY_BAR"; exit 1; }

grep -q 'config.bar.previousId = currentBar' "$REGISTRY" || {
  echo "FAIL: PluginRegistry.setEnabled must save config.bar.previousId"
  exit 1
}

grep -q 'delete config.bar.previousId' "$REGISTRY" || {
  echo "FAIL: PluginRegistry.setEnabled must clear config.bar.previousId when disabling active bar"
  exit 1
}

grep -q 'installedPlugins\[previousBar\]' "$REGISTRY" || {
  echo "FAIL: PluginRegistry.setEnabled must check that previousBar is still installed"
  exit 1
}

grep -q '\.bar\.previousId = \.bar\.id' "$OMARCHY_BAR" || {
  echo "FAIL: bin/omarchy-bar cmd_use must record .bar.previousId"
  exit 1
}

bash -n "$OMARCHY_BAR" || {
  echo "FAIL: bin/omarchy-bar has a shell syntax error"
  exit 1
}

echo "PASS: bar.previousId is saved and restored in PluginRegistry and omarchy-bar"
