#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin"
export RELEASE="$tmp_dir/release" LAUNCH_LOG="$tmp_dir/launch"

# Stands in for the release: an AppImage that only knows how to extract itself.
cat >"$RELEASE" <<'SCRIPT'
#!/bin/bash
[[ $1 == "--appimage-extract" ]] || exit 1
icons=squashfs-root/usr/share/icons/hicolor/512x512/apps
mkdir -p "$icons"
touch "$icons/le-chat-desktop.png"
printf '[Desktop Entry]\nType=Application\nName=Vibe\nExec=AppRun %%U\nX-AppImage-Version=9.8.7\n' >squashfs-root/ai.mistral.lechat.desktop.desktop
SCRIPT

cat >"$tmp_dir/bin/curl" <<'SCRIPT'
#!/bin/bash
url="" out=""
while (($#)); do
  case $1 in
  -o) out=$2; shift ;;
  https://*) url=$1 ;;
  esac
  shift
done
case $url in
*/latest-linux.yml) printf 'version: 9.8.7\npath: %s\nsha512: %s\n' "$FEED_FILE" "$FEED_SHA512" >"$out" ;;
*/vibe-9.8.7-x86_64-linux.AppImage) cp "$RELEASE" "$out" ;;
*) exit 22 ;;
esac
SCRIPT
printf '#!/bin/bash\nexit 0\n' | tee "$tmp_dir/bin/omarchy-pkg-add-curated" "$tmp_dir/bin/omarchy-hw-x86" >/dev/null
printf '#!/bin/bash\necho "$*" >"$LAUNCH_LOG.part"\nmv "$LAUNCH_LOG.part" "$LAUNCH_LOG"\n' >"$tmp_dir/bin/omarchy-launch-app"
chmod +x "$tmp_dir/bin/"*
export PATH="$tmp_dir/bin:$PATH"

export HOME="$tmp_dir/home"
app_dir="$HOME/.local/share/vibe-desktop"
launcher="$HOME/.local/share/applications/ai.mistral.lechat.desktop.desktop"
export FEED_FILE=vibe-9.8.7-x86_64-linux.AppImage
release_sha512=$(openssl dgst -sha512 -binary "$RELEASE" | base64 -w0)

if FEED_SHA512=wrong "$ROOT/bin/omarchy-install-ai-vibe" >/dev/null 2>&1; then
  fail "Vibe install refuses a download that does not match its checksum"
fi
[[ -z $(ls -A "$app_dir") && ! -e $launcher ]] || fail "Vibe install leaves nothing behind after a bad download" "$(ls -A "$app_dir")"
pass "Vibe install refuses a download that does not match its checksum and leaves nothing behind"

if FEED_FILE=../other.AppImage FEED_SHA512=$release_sha512 "$ROOT/bin/omarchy-install-ai-vibe" >/dev/null 2>&1; then
  fail "Vibe install refuses a feed naming an unexpected file"
fi
pass "Vibe install refuses a feed naming an unexpected file"

FEED_SHA512=$release_sha512 "$ROOT/bin/omarchy-install-ai-vibe" >/dev/null
[[ -x $app_dir/Vibe.AppImage ]] || fail "Vibe installs under a name without a version, which its updater keeps"
grep -qxF "Exec=\"$app_dir/Vibe.AppImage\" %U" "$launcher" || fail "Vibe's launcher starts the installed AppImage" "$(cat "$launcher")"
pass "Vibe's launcher starts the installed AppImage"

# The id ends in .desktop itself, so gtk-launch only finds it by its file name.
for _ in {1..50}; do
  [[ -e $LAUNCH_LOG ]] && break
  sleep 0.1
done
[[ $(<"$LAUNCH_LOG") == "-- gtk-launch ${launcher##*/}" ]] || fail "Vibe install opens the launcher it wrote" "$(<"$LAUNCH_LOG")"
pass "Vibe install opens the launcher it wrote"
