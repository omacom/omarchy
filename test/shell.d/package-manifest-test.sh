#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

ROOT="$ROOT" python3 <<'PY'
import os
import re
import sys
from pathlib import Path

root = Path(os.environ["ROOT"])
manifest_path = root / "default/package-manifest.tsv"
if not manifest_path.is_file():
  print(f"missing manifest: {manifest_path}", file=sys.stderr)
  sys.exit(1)

valid_packages = {"omarchy", "omarchy-settings", "-"}
valid_classes = {"packaged", "conditional"}
mode_re = re.compile(r"^[0-7]{4}$")

errors = []
seen_sources = {}
seen_dests = {}
rows = []

for lineno, raw in enumerate(manifest_path.read_text().splitlines(), 1):
  stripped = raw.strip()
  if not stripped or stripped.startswith("#"):
    continue
  fields = raw.split("\t")
  if len(fields) != 5:
    errors.append(f"line {lineno}: expected 5 tab-separated columns, got {len(fields)}: {raw!r}")
    continue

  source, package, dest, mode, cls = fields
  if not source or source.startswith("/") or ".." in Path(source).parts:
    errors.append(f"line {lineno}: invalid source path: {source!r}")
  elif not (root / source).is_file():
    errors.append(f"line {lineno}: source file does not exist: {source}")

  if source in seen_sources:
    errors.append(f"line {lineno}: duplicate source {source} (first seen on line {seen_sources[source]})")
  else:
    seen_sources[source] = lineno

  if cls not in valid_classes:
    errors.append(f"line {lineno}: invalid class {cls!r} (expected one of {sorted(valid_classes)})")

  if package not in valid_packages:
    errors.append(f"line {lineno}: invalid package {package!r} (expected one of {sorted(valid_packages)})")
  elif cls == "packaged" and package == "-":
    errors.append(f"line {lineno}: packaged entry {source} must name a package (omarchy or omarchy-settings)")
  elif cls == "conditional" and package != "-":
    errors.append(f"line {lineno}: conditional entry {source} must use '-' for package, got {package!r}")

  if cls == "packaged" and not dest.startswith("/"):
    errors.append(f"line {lineno}: packaged entry {source} must have an absolute dest, got {dest!r}")
  elif cls == "conditional" and not (dest.startswith("/") or dest.startswith("~/")):
    errors.append(f"line {lineno}: conditional entry {source} must have an absolute or ~/ dest, got {dest!r}")

  if dest in seen_dests:
    errors.append(f"line {lineno}: duplicate dest {dest} (first seen on line {seen_dests[dest]})")
  else:
    seen_dests[dest] = lineno

  if not mode_re.match(mode):
    errors.append(f"line {lineno}: invalid octal mode {mode!r} for {source}")

  rows.append((lineno, source, package, dest, mode, cls))

if not rows:
  errors.append("manifest contains no entries")

# Every live system file in these audited trees must be explicitly declared so
# new units, sleep hooks, initcpio hooks, libalpm hooks, or polkit policies
# cannot silently land under default/ without a packaging decision.
audited_dirs = (
  "default/systemd/user",
  "default/systemd/system",
  "default/systemd/system-sleep",
  "default/initcpio",
  "default/libalpm/hooks",
  "default/polkit",
)
for rel_dir in audited_dirs:
  dir_path = root / rel_dir
  if not dir_path.is_dir():
    errors.append(f"audited directory missing: {rel_dir}")
    continue
  for file_path in sorted(p for p in dir_path.rglob("*") if p.is_file()):
    rel = file_path.relative_to(root).as_posix()
    if rel not in seen_sources:
      errors.append(f"undeclared live system file: {rel} (add to default/package-manifest.tsv)")

if errors:
  print("\n".join(errors), file=sys.stderr)
  sys.exit(1)
PY
pass "default/package-manifest.tsv schema, paths, and audited tree coverage are valid"

if find_omarchy_pkgs; then
  ROOT="$ROOT" OMARCHY_PKGS_ROOT="$OMARCHY_PKGS_ROOT" python3 <<'PY'
import os
import re
import sys
from pathlib import Path

root = Path(os.environ["ROOT"])
pkgs_root = Path(os.environ["OMARCHY_PKGS_ROOT"])
manifest_path = root / "default/package-manifest.tsv"

pkgbuild_targets = {
  "omarchy": [
    pkgs_root / "omarchy/PKGBUILD",
    pkgs_root / "omarchy-dev/PKGBUILD",
  ],
  "omarchy-settings": [
    pkgs_root / "omarchy-settings/PKGBUILD",
    pkgs_root / "omarchy-settings-dev/PKGBUILD",
  ],
}

pkgbuild_texts = {}
errors = []
for pkg, paths in pkgbuild_targets.items():
  for path in paths:
    if not path.is_file():
      errors.append(f"missing PKGBUILD for parity check: {path}")
    else:
      pkgbuild_texts[path] = path.read_text()

def pkgbuild_installs(text, source, dest):
  # Direct explicit install referencing both source and destination.
  if source in text and dest in text:
    return True
  # Manifest-driven loop in PKGBUILD (consumes default/package-manifest.tsv).
  if "default/package-manifest.tsv" in text:
    return True
  # Globbed polkit policies: default/polkit/*.policy -> /usr/share/polkit-1/actions/
  if source.startswith("default/polkit/") and source.endswith(".policy"):
    if "default/polkit/*.policy" in text and "/usr/share/polkit-1/actions" in text:
      return True
  return False

for lineno, raw in enumerate(manifest_path.read_text().splitlines(), 1):
  stripped = raw.strip()
  if not stripped or stripped.startswith("#"):
    continue
  source, package, dest, mode, cls = raw.split("\t")
  if cls == "packaged":
    for pb_path in pkgbuild_targets[package]:
      text = pkgbuild_texts.get(pb_path)
      if text is None:
        continue
      if not pkgbuild_installs(text, source, dest):
        errors.append(
          f"{pb_path.relative_to(pkgs_root.parent)}: missing packaged file "
          f"{source} -> {dest} (mode {mode}, manifest line {lineno})"
        )
  elif cls == "conditional":
    # Hardware/feature-gated files must not be installed globally by omarchy-settings.
    for pb_path in pkgbuild_targets["omarchy-settings"]:
      text = pkgbuild_texts.get(pb_path)
      if text is None:
        continue
      if re.search(r"install\b[^\n]*" + re.escape(source), text):
        errors.append(
          f"{pb_path.relative_to(pkgs_root.parent)}: installs conditional file "
          f"{source} globally (manifest line {lineno})"
        )

if errors:
  print("\n".join(errors), file=sys.stderr)
  sys.exit(1)
PY
  pass "default/package-manifest.tsv matches stable and -dev PKGBUILDs in omarchy-pkgs"
else
  skip "omarchy-pkgs PKGBUILD parity check: needs the omarchy-pkgs checkout; set OMARCHY_PKGS_PATH to it"
fi
