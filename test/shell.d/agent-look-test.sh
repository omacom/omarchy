#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$work" PATH="$work:$PATH"

cat >"$work/hyprctl" <<'SH'
#!/bin/bash
echo '[]'
SH
cat >"$work/quickshell" <<'SH'
#!/bin/bash
if [[ -n ${REAL_MAGICK:-} ]]; then
  "$REAL_MAGICK" -size 4x4 xc:blue "${2%/config}/shot.png"
else
  echo shot >"${2%/config}/shot.png"
fi
echo PREVIEW_SAVED 20x20 20x20
SH
cat >"$work/magick" <<'SH'
#!/bin/bash
[[ -z ${REAL_MAGICK:-} ]] || exec "$REAL_MAGICK" "$@"
echo image >"${!#}"
exit "${CONVERT_STATUS:-1}"
SH
printf '#!/bin/bash\nexit 1\n' >"$work/pgrep"
chmod +x "$work"/{hyprctl,quickshell,magick,pgrep}

echo '{"entryPoints":{"barWidget":"Bar.qml"}}' >"$work/manifest.json"
echo original >"$work/widget.png"
if output=$("$ROOT/bin/omarchy-agent-look-plugin" "$work" --out "$work/widget.png" 2>/dev/null); then
  fail "a failed conversion passed the plugin preview"
fi
[[ $output != *"screenshot:"* && $(<"$work/widget.png") == "original" ]] ||
  fail "a failed conversion advertised or replaced the screenshot"
output=$(CONVERT_STATUS=0 "$ROOT/bin/omarchy-agent-look-plugin" "$work" --out "$work/widget.png")
[[ $output == *"screenshot: $work/widget.png"* && $(<"$work/widget.png") == "image" ]] ||
  fail "a completed screenshot was not published"
pass "plugin previews publish only completed conversions"

require_command /usr/bin/magick
REAL_MAGICK=/usr/bin/magick "$ROOT/bin/omarchy-agent-look-plugin" "$work" --out "$work/widget.jpg" >/dev/null
[[ $(/usr/bin/magick identify -format '%m' "$work/widget.jpg") == "JPEG" ]] || fail "JPEG preview contains another format"
pass "plugin previews preserve the requested image format"

cat >"$work/hyprctl" <<'SH'
#!/bin/bash
echo '[{"dpmsStatus":true}]'
SH
cat >"$work/omarchy-screensaver-run" <<'SH'
#!/bin/bash
echo late >"$3/late.png"
echo 2 >"$3/cpu"
echo SCREENSAVER_FPS 60 >&2
SH
chmod +x "$work/omarchy-screensaver-run"
if output=$("$ROOT/bin/omarchy-agent-look-screensaver" medusa 2>/dev/null); then
  fail "a screensaver with only a late picture passed"
fi
[[ $output != *"early:"* ]] || fail "advertised a missing early picture"
pass "screensaver previews require both pictures"
