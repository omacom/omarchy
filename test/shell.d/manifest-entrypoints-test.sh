#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "manifest entrypoint load test"
require_command python3

qml_fixture_scratch
manifest_entries=$(CLONE_DIR="$QML_FIXTURE_TMP/home/.config/omarchy/plugins/tester.menu" python3 <<'PY'
import base64
import json
import os
import shutil
from pathlib import Path

root = Path(os.environ["ROOT"])
entries = []

kind_entry_points = {
  "bar": "bar",
  "bar-widget": "barWidget",
  "menu": "menu",
  "overlay": "overlay",
  "panel": "panel",
  "service": "service",
}

# A cloned menu must load without any of the built-in plugin's siblings.
plugins = root / "shell/plugins"
clone = shutil.copytree(plugins / "menu", Path(os.environ["CLONE_DIR"]))
manifests = sorted(plugins.glob("**/manifest.json")) + sorted(plugins.glob("**/*.manifest.json"))
for manifest_path in manifests + [clone / "manifest.json"]:
  manifest = json.loads(manifest_path.read_text())
  if manifest_path.parent == clone:
    manifest["omarchy"] = {"clonedFrom": manifest["id"]}
    manifest["id"] = clone.name
  for kind in manifest.get("kinds", []):
    entry_key = kind_entry_points.get(kind)
    entry_point = manifest.get("entryPoints", {}).get(entry_key)
    if not entry_point:
      continue
    entry_path = manifest_path.parent / entry_point
    entries.append({
      "id": manifest["id"],
      "kind": kind,
      "entryKey": entry_key,
      "entryPoint": entry_point,
      "url": entry_path.resolve().as_uri(),
      "manifest": manifest,
    })

print(base64.b64encode(json.dumps(entries).encode()).decode())
PY
)

OMARCHY_QML_MANIFESTS="$manifest_entries" \
  run_qml_fixture manifest-entrypoints "manifest entrypoints load" Ui Commons
