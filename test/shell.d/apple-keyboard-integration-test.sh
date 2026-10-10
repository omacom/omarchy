#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

quirk_src="$ROOT/default/libinput/99-omarchy-macbookpro13-3.quirks"

require_command libinput
libinput quirks validate --data-dir "$ROOT/default/libinput"
pass 'libinput accepts the MacBookPro13,3 SPI keyboard quirk'

require_command python3
python3 - "$quirk_src" <<'PY'
import configparser, fnmatch, sys
c = configparser.ConfigParser(interpolation=None)
c.read(sys.argv[1])
s = c['Omarchy MacBookPro13,3 SPI Keyboard']
pattern = s['MatchDMIModalias']
assert fnmatch.fnmatchcase('dmi:bvntest:svnAppleInc.:pnMacBookPro13,3:pvr1:', pattern)
for vendor, model in [('AppleInc.', 'MacBookPro13,2'), ('AppleInc.', 'MacBookPro13,30'), ('Other', 'MacBookPro13,3')]:
    assert not fnmatch.fnmatchcase(f'dmi:bvntest:svn{vendor}:pn{model}:pvr1:', pattern)
assert s['MatchName'] == 'Apple SPI Keyboard'
assert s['MatchUdevType'] == 'keyboard' and s['MatchBus'] == 'spi'
assert int(s['MatchVendor'], 16) == 0
assert s['AttrKeyboardIntegration'] == 'internal'
PY
pass 'quirk matches the observed vendor-zero keyboard and excludes other models'

# Verify idempotent merge into a pre-existing local-overrides.quirks file
# and validate the combined result with libinput.
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
overrides="$tmp_dir/local-overrides.quirks"
cat >"$overrides" <<'EOF'
[Existing User Override]
MatchUdevType=mouse
AttrResolutionHint=1x1
EOF

apply_quirk() {
  if ! grep -qxF '[Omarchy MacBookPro13,3 SPI Keyboard]' "$overrides" 2>/dev/null; then
    {
      [[ ! -s $overrides ]] || printf '\n'
      cat "$quirk_src"
    } >>"$overrides"
  fi
}

apply_quirk
apply_quirk
count=$(grep -cxF '[Omarchy MacBookPro13,3 SPI Keyboard]' "$overrides")
[[ $count == 1 ]] || fail "expected 1 quirk section after repeated merge, got $count"
grep -qxF '[Existing User Override]' "$overrides" || fail 'pre-existing user quirk section was not preserved'
libinput quirks validate --data-dir "$tmp_dir"
pass 'local-overrides.quirks merge is idempotent, preserves user sections, and validates cleanly'

bash -n "$ROOT/install/hardware/apple/fix-spi-keyboard.sh"
bash -n "$ROOT/migrations/1796941309.sh"
pass 'install hook and migration pass bash syntax checks'
