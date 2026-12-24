#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_DATA_HOME="$test_tmp/share"
mkdir -p "$HOME" "$XDG_DATA_HOME" "$test_tmp/apps"

src="$test_tmp/apps/com.nextcloud.desktopclient.nextcloud.desktop"
cat >"$src" <<'EOF'
[Desktop Entry]
Name=Nextcloud
Exec=nextcloud
Icon=Nextcloud
Type=Application
EOF

# Point the helper at the fixture desktop file by shadowing the system paths
# through a patched copy.
helper="$test_tmp/omarchy-nextcloud-desktop"
sed "s|/usr/local/share/applications|$test_tmp/apps|g; s|/usr/share/applications|$test_tmp/apps|g" \
  "$ROOT/bin/omarchy-nextcloud-desktop" >"$helper"
chmod +x "$helper"

"$helper"
dest="$XDG_DATA_HOME/applications/com.nextcloud.desktopclient.nextcloud.desktop"
[[ -f $dest ]] || fail "the Nextcloud desktop override is written under XDG_DATA_HOME"
grep -Fx 'Exec=env QT_QPA_PLATFORMTHEME=gtk3 nextcloud' "$dest" >/dev/null ||
  fail "the Nextcloud launcher starts with the GTK platform theme"
pass "Nextcloud starts with a platform theme that reports a dark colour scheme"

"$helper"
[[ $(grep -c 'QT_QPA_PLATFORMTHEME=gtk3' "$dest") -eq 1 ]] ||
  fail "rewriting the Nextcloud launcher does not stack the platform theme"
pass "rewriting the Nextcloud launcher keeps a single GTK platform theme"

printf '[Desktop Entry]\nExec=nextcloud --background\nHidden=true\n' >"$dest"
"$helper"
grep -Fx 'Exec=env QT_QPA_PLATFORMTHEME=gtk3 nextcloud --background' "$dest" >/dev/null &&
  grep -Fx 'Hidden=true' "$dest" >/dev/null ||
  fail "a customized launcher keeps its arguments and settings" "$(cat "$dest")"
pass "a customized launcher keeps its arguments and settings"

cp "$dest" "$test_tmp/original"
mkdir "$test_tmp/bin"
printf '#!/bin/bash\necho partial\nexit 1\n' >"$test_tmp/bin/awk"
chmod +x "$test_tmp/bin/awk"
PATH="$test_tmp/bin:$PATH" "$helper" && fail "a failed rewrite must be reported"
cmp "$test_tmp/original" "$dest" || fail "a failed rewrite damaged the launcher"
pass "a failed rewrite leaves the customized launcher intact"
