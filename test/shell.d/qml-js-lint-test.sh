#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

biome_bin=""
if command -v biome >/dev/null 2>&1; then
  biome_bin=$(command -v biome)
fi

if [[ -z $biome_bin ]]; then
  if [[ ${OMARCHY_REQUIRE_BIOME:-} == "1" ]]; then
    fail "biome is installed (expected biome on PATH)"
  fi
  skip "biome not installed on this host"
  exit 0
fi

js_list=$(find "$ROOT/shell" -name '*.js' -type f | sort)
[[ -n $js_list ]] || fail "shell JS files exist under $ROOT/shell"
mapfile -t js_files <<<"$js_list"

# Mirror shell/**/*.js into a staging tree with QML-only .pragma/.import header
# directives rewritten in place so Biome parses them while preserving exact line
# numbers.
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

python3 - "$ROOT" "$stage" "${js_files[@]}" <<'PY'
import os, re, sys

root = sys.argv[1]
stage = sys.argv[2]

PRAGMA_RE = re.compile(r"^(\s*)\.pragma\b.*$")
IMPORT_RE = re.compile(
  r"^(\s*)\.import\s+(?:\"[^\"]+\"|'[^']+'|[A-Za-z0-9_.]+(?:\s+[0-9.]+)?)\s+as\s+([A-Za-z_$][A-Za-z0-9_$]*)\s*;?\s*$"
)

for src in sys.argv[3:]:
  rel = os.path.relpath(src, root)
  dst = os.path.join(stage, rel)
  os.makedirs(os.path.dirname(dst), exist_ok=True)
  with open(src, "r", encoding="utf-8") as fh:
    lines = fh.readlines()
  out = []
  for line in lines:
    nl = "\n" if line.endswith("\n") else ""
    body = line[:-1] if nl else line
    m_imp = IMPORT_RE.match(body)
    if m_imp:
      indent, alias = m_imp.group(1), m_imp.group(2)
      out.append(f"{indent}/* qml .import */ const {alias} = globalThis.{alias};{nl}")
    elif PRAGMA_RE.match(body):
      out.append(f"// {body}{nl}")
    else:
      out.append(line)
  with open(dst, "w", encoding="utf-8") as fh:
    fh.writelines(out)
PY

rc=0
output=$("$biome_bin" lint --config-path="$ROOT/shell" --diagnostic-level=error --max-diagnostics=100 "$stage/shell" 2>&1) || rc=$?
if (( rc == 0 )); then
  pass "all ${#js_files[@]} shell JS files pass biome lint"
else
  printf '%s\n' "${output//"$stage/"/}" >&2
  fail "shell JS files pass biome lint"
fi
