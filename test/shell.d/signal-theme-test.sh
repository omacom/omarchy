#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# 1. Missing app.asar is a quiet no-op.
"$ROOT/bin/omarchy-theme-patch-signal" --asar "$test_tmp/does-not-exist.asar" ||
  fail "missing app.asar exits cleanly"
pass "missing app.asar is a no-op"

# 2. Build a synthetic ASAR archive with integrity hashes, a sibling file,
#    a symlink, and an unpacked entry, then verify patch / idempotency / unpatch.
asar_path="$test_tmp/app.asar"
orig_main="$test_tmp/orig-main.js"
cat >"$orig_main" <<'JS'
'use strict';
exports.windowConfigSchema = {};
//# sourceURL=bundles:///main.js
JS

python3 - "$asar_path" "$orig_main" <<'PY'
import hashlib, json, struct, sys

asar_path, main_path = sys.argv[1], sys.argv[2]
pkg_bytes = b'{"name":"signal-desktop","main":"bundles/main.js"}\n'
main_bytes = open(main_path, "rb").read()
other_bytes = b"body{color:#fff}\n"

def integrity(data):
  h = hashlib.sha256(data).hexdigest()
  return {"algorithm": "SHA256", "hash": h, "blockSize": 4194304, "blocks": [h]}

header = {
  "files": {
    "package.json": {"size": len(pkg_bytes), "offset": "0", "integrity": integrity(pkg_bytes)},
    "bundles": {
      "files": {
        "main.js": {"size": len(main_bytes), "offset": str(len(pkg_bytes)), "integrity": integrity(main_bytes)},
      }
    },
    "stylesheets": {
      "files": {
        "manifest.css": {
          "size": len(other_bytes),
          "offset": str(len(pkg_bytes) + len(main_bytes)),
          "integrity": integrity(other_bytes),
        }
      }
    },
    "native.node": {"size": 12, "unpacked": True},
    "link.js": {"link": "package.json"},
  }
}

json_bytes = json.dumps(header, separators=(",", ":")).encode("utf-8")
pad = (4 - (len(json_bytes) % 4)) % 4
str_size = 4 + len(json_bytes) + pad
hdr_size = 4 + str_size

with open(asar_path, "wb") as f:
  f.write(struct.pack("<IIII", 4, hdr_size, str_size, len(json_bytes)))
  f.write(json_bytes)
  f.write(b"\x00" * pad)
  f.write(pkg_bytes + main_bytes + other_bytes)
PY

patch_out=$("$ROOT/bin/omarchy-theme-patch-signal" --asar "$asar_path")
[[ $patch_out == "Patched $asar_path" ]] || fail "first patch reports Patched" "$patch_out"

second_out=$("$ROOT/bin/omarchy-theme-patch-signal" --asar "$asar_path")
[[ -z $second_out ]] || fail "second patch is idempotent" "$second_out"

python3 - "$asar_path" "$test_tmp/patched-main.js" <<'PY'
import hashlib, json, struct, sys

asar_path, out_main = sys.argv[1], sys.argv[2]
with open(asar_path, "rb") as f:
  _, hdr_size, _, json_len = struct.unpack("<IIII", f.read(16))
  header = json.loads(f.read(json_len).decode("utf-8"))
  base = 8 + hdr_size

  def verify(node):
    for child in node.get("files", {}).values():
      if "files" in child:
        verify(child)
      elif "offset" in child:
        f.seek(base + int(child["offset"]))
        data = f.read(int(child["size"]))
        assert len(data) == int(child["size"])
        if "integrity" in child:
          h = hashlib.sha256(data).hexdigest()
          assert h == child["integrity"]["hash"]
          assert child["integrity"]["blocks"] == [h]

  verify(header)
  assert header["files"]["native.node"]["unpacked"] is True
  assert header["files"]["link.js"]["link"] == "package.json"

  m = header["files"]["bundles"]["files"]["main.js"]
  f.seek(base + int(m["offset"]))
  main_bytes = f.read(int(m["size"]))
  assert b"// omarchy-signal-theme:start" in main_bytes
  assert main_bytes.endswith(b"\n//# sourceURL=bundles:///main.js\n")
  open(out_main, "wb").write(main_bytes)
PY
pass "patcher updates bundles/main.js with valid ASAR integrity"

if command -v node >/dev/null 2>&1; then
  node --check "$test_tmp/patched-main.js" || fail "patched bundles/main.js is valid JavaScript"
  pass "patched bundles/main.js is valid JavaScript"

  # 3. Verify the injected loader keeps a window tracked when signal.css is
  #    initially missing and applies CSS once a later theme switch writes it.
  loader_home="$test_tmp/loader-home"
  mkdir -p "$loader_home/.local/state/omarchy/current/theme"
  HOME="$loader_home" node - "$test_tmp/patched-main.js" <<'NODE' || fail "loader keeps window tracked after missing signal.css"
const EventEmitter = require('events');
const fs = require('fs');
const Module = require('module');
const path = require('path');

const app = new EventEmitter();
const inserted = [];
const removed = [];
let seq = 0;

const origLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === 'electron') return { app };
  return origLoad.apply(this, arguments);
};

require(process.argv[2]);

const wc = new EventEmitter();
wc.isDestroyed = () => false;
wc.insertCSS = async (css) => {
  const key = `k${++seq}`;
  inserted.push({ key, css });
  return key;
};
wc.removeInsertedCSS = async (key) => {
  removed.push(key);
};

app.emit('browser-window-created', {}, { webContents: wc });
wc.emit('dom-ready');

setTimeout(() => {
  const dir = path.join(process.env.HOME, '.local', 'state', 'omarchy', 'current');
  fs.writeFileSync(path.join(dir, 'theme', 'signal.css'), ':root{--x:1}');
  fs.writeFileSync(path.join(dir, 'theme.generation'), 'gen-1\n');
  setTimeout(() => {
    if (inserted.length !== 1 || inserted[0].css !== ':root{--x:1}') {
      console.error('Expected CSS to apply after missing initial file:', inserted);
      process.exit(1);
    }
    process.exit(0);
  }, 150);
}, 50);
NODE
  pass "loader keeps window tracked when signal.css is missing at startup"
else
  skip "node not installed; skipping the patched script's syntax and loader checks"
fi

unpatch_out=$("$ROOT/bin/omarchy-theme-patch-signal" --asar "$asar_path" --unpatch)
[[ $unpatch_out == "Unpatched $asar_path" ]] || fail "unpatch reports Unpatched" "$unpatch_out"

python3 - "$asar_path" "$orig_main" <<'PY'
import json, struct, sys

asar_path, orig_main = sys.argv[1], sys.argv[2]
with open(asar_path, "rb") as f:
  _, hdr_size, _, json_len = struct.unpack("<IIII", f.read(16))
  header = json.loads(f.read(json_len).decode("utf-8"))
  m = header["files"]["bundles"]["files"]["main.js"]
  f.seek(8 + hdr_size + int(m["offset"]))
  restored = f.read(int(m["size"]))
assert restored == open(orig_main, "rb").read()
PY
pass "unpatch restores original bundles/main.js byte-for-byte"

# A Signal release that moves its main script is left alone with a note, so
# the pacman hook does not end an update with a traceback.
sed -i 's/"main\.js"/"mian.js"/' "$asar_path"
cp "$asar_path" "$test_tmp/moved.asar"
moved_out=$("$ROOT/bin/omarchy-theme-patch-signal" --asar "$asar_path" 2>&1) || fail "an unknown Signal layout is skipped" "$moved_out"
[[ $moved_out == "Signal is not themed: "* && $moved_out != *$'\n'* ]] || fail "an unknown Signal layout is skipped with one line" "$moved_out"
cmp -s "$asar_path" "$test_tmp/moved.asar" || fail "an unknown Signal layout is left untouched"
pass "an unknown Signal layout is skipped, untouched"

# 4. signal.css.tpl renders cleanly with no unresolved placeholders.
home="$test_tmp/home"
next="$home/.local/state/omarchy/current/next-theme"
mkdir -p "$next"
cp "$ROOT/themes/tokyo-night/colors.toml" "$next/colors.toml"

HOME="$home" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-templates"

[[ -f $next/signal.css ]] || fail "omarchy-theme-set-templates generates signal.css"
! grep -q '{{' "$next/signal.css" || fail "signal.css has no unresolved template placeholders"
grep -q 'color-scheme: dark;' "$next/signal.css" || fail "signal.css resolves theme mode"
pass "signal.css.tpl renders cleanly via omarchy-theme-set-templates"
