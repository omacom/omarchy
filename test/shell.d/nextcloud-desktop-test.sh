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

# Installing Nextcloud after the migration already ran still applies the
# platform theme: omarchy-pkg-add runs the helper once the package lands,
# and omarchy-refresh-applications keeps it applied for the user's session.
hook_bin="$test_tmp/hook-bin"
mkdir -p "$hook_bin"
printf '#!/bin/bash\nprintf "helper\\n" >>"%s/hook-calls"\n' "$test_tmp" >"$hook_bin/omarchy-nextcloud-desktop"
printf '#!/bin/bash\necho global\n' >"$hook_bin/omarchy-region"
printf '#!/bin/bash\nexit 0\n' >"$hook_bin/update-desktop-database"
cat >"$hook_bin/pacman" <<'SH'
#!/bin/bash
if [[ $1 == -Q ]]; then
  pkg="${!#}"
  grep -qxF "$pkg" "$TEST_TMP/installed" 2>/dev/null
  exit $?
fi
if [[ $1 == -S ]]; then
  for arg in "$@"; do
    [[ $arg == -* ]] && continue
    echo "$arg" >>"$TEST_TMP/installed"
  done
fi
SH
printf '#!/bin/bash\nexec "$@"\n' >"$hook_bin/sudo"
chmod +x "$hook_bin"/*

: >"$test_tmp/installed"
rm -f "$test_tmp/hook-calls"
if (( EUID != 0 )); then
  HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/share" OMARCHY_PATH="$ROOT" TEST_TMP="$test_tmp" \
    PATH="$hook_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-pkg-add" nextcloud-client jq ||
    fail "installing nextcloud-client through pkg-add succeeds"
  [[ $(grep -c helper "$test_tmp/hook-calls") == 1 ]] ||
    fail "installing nextcloud-client runs the launcher helper once" "$(cat "$test_tmp/hook-calls" 2>/dev/null)"

  rm -f "$test_tmp/hook-calls"
  HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/share" OMARCHY_PATH="$ROOT" TEST_TMP="$test_tmp" \
    PATH="$hook_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-pkg-add" jq ||
    fail "installing another package succeeds"
  [[ ! -e $test_tmp/hook-calls ]] ||
    fail "installing another package runs no launcher helper" "$(cat "$test_tmp/hook-calls")"
  pass "pkg-add applies the platform theme when Nextcloud is installed later"

  rm -f "$test_tmp/hook-calls"
  HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/share" OMARCHY_PATH="$ROOT" TEST_TMP="$test_tmp" \
    PATH="$hook_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-refresh-applications" ||
    fail "refreshing applications succeeds" "$(cat "$test_tmp/hook-calls" 2>/dev/null)"
  [[ $(grep -c helper "$test_tmp/hook-calls") == 1 ]] ||
    fail "refreshing applications runs the launcher helper once" "$(cat "$test_tmp/hook-calls" 2>/dev/null)"
  pass "refreshing applications keeps the platform theme applied"
else
  skip "pkg-add runs as root here, where the helper waits for the user's session"
fi

