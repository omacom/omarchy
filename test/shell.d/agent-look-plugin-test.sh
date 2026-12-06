#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/plugin"
mkdir -m 700 "$test_tmp/session"
touch "$test_tmp/session/quickshell"
printf '%s\n' '{"entryPoints":{"barWidget":"Widget.qml"}}' >"$test_tmp/plugin/manifest.json"

cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
[[ $* == 'monitors -j' ]] || exit 1
printf '%s\n' '[{"dpmsStatus": false}]'
SH

cat >"$test_tmp/bin/quickshell" <<'SH'
#!/bin/bash
set -eu
if ! mkdir -p "$XDG_RUNTIME_DIR/quickshell"; then
  echo "PREVIEW_ERROR could not initialize Quickshell under XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR"
  exit 1
fi
if [[ $QT_QPA_PLATFORM != "offscreen" || $XDG_RUNTIME_DIR != /* ||
      ! -O $XDG_RUNTIME_DIR || $(stat -c '%a' -- "$XDG_RUNTIME_DIR") != "700" ]]; then
  echo "PREVIEW_ERROR offscreen Quickshell did not get a private runtime directory"
  exit 1
fi
printf '%s\n' "$XDG_RUNTIME_DIR" >"$OMARCHY_TEST_PREVIEW_RUNTIME"
printf 'preview\n' >"$2/../shot.png"
echo "PREVIEW_SAVED 42x24 42x24"
SH

cat >"$test_tmp/bin/magick" <<'SH'
#!/bin/bash
cp -- "$1" "${@: -1}"
SH
chmod +x "$test_tmp/bin/"*

description="offscreen plugin preview works when Quickshell cannot use the inherited runtime directory"
if ! output=$(PATH="$test_tmp/bin:$PATH" TMPDIR="$test_tmp" XDG_RUNTIME_DIR="$test_tmp/session" \
  OMARCHY_TEST_PREVIEW_RUNTIME="$test_tmp/preview-runtime" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" --out "$test_tmp/preview.png" 2>&1); then
  fail "$description" "$output"
fi
[[ -s $test_tmp/preview.png ]] || fail "$description" "preview image was not written"
[[ -f $test_tmp/session/quickshell ]] || fail "$description" "inherited runtime directory was modified"
preview_runtime=$(<"$test_tmp/preview-runtime")
[[ -n $preview_runtime && ! -e $preview_runtime ]] ||
  fail "$description" "preview runtime directory was not cleaned up: $preview_runtime"
pass "$description"
