#!/bin/bash

set -euo pipefail

source "$(cd "$(dirname "$0")" && pwd)/base-test.sh"

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

# Fresh config seeding creates Downloads/LocalSend and sets tray defaults.
HOME="$WORKDIR/home1" XDG_DATA_HOME="$WORKDIR/home1/.local/share" XDG_DOWNLOAD_DIR="$WORKDIR/home1/Downloads" \
  "$ROOT/bin/omarchy-localsend-daemon" --init-config

prefs1="$WORKDIR/home1/.local/share/org.localsend.localsend_app/shared_preferences.json"
[[ -f $prefs1 ]] || fail "omarchy-localsend-daemon did not create shared_preferences.json"
[[ -d "$WORKDIR/home1/Downloads/LocalSend" ]] || fail "omarchy-localsend-daemon did not create LocalSend downloads directory"

dest1="$(jq -r '.["flutter.ls_destination"]' "$prefs1")"
[[ $dest1 == "$WORKDIR/home1/Downloads/LocalSend" ]] || fail "unexpected default destination: $dest1"
[[ $(jq -r '.["flutter.ls_minimize_to_tray"]' "$prefs1") == "true" ]] || fail "minimize_to_tray should default to true"
[[ $(jq -r '.["flutter.ls_auto_start_launch_minimized"]' "$prefs1") == "true" ]] || fail "auto_start_launch_minimized should default to true"

# Existing user preferences are preserved rather than overwritten.
mkdir -p "$WORKDIR/home2/.local/share/org.localsend.localsend_app"
prefs2="$WORKDIR/home2/.local/share/org.localsend.localsend_app/shared_preferences.json"
cat > "$prefs2" <<EOF
{
  "flutter.ls_destination": "$WORKDIR/home2/Pictures/LocalSend",
  "flutter.ls_minimize_to_tray": false,
  "flutter.ls_alias": "Custom Alias"
}
EOF

HOME="$WORKDIR/home2" XDG_DATA_HOME="$WORKDIR/home2/.local/share" XDG_DOWNLOAD_DIR="$WORKDIR/home2/Downloads" \
  "$ROOT/bin/omarchy-localsend-daemon" --init-config

[[ $(jq -r '.["flutter.ls_destination"]' "$prefs2") == "$WORKDIR/home2/Pictures/LocalSend" ]] ||
  fail "existing ls_destination must be preserved"
[[ $(jq -r '.["flutter.ls_minimize_to_tray"]' "$prefs2") == "false" ]] ||
  fail "existing ls_minimize_to_tray must be preserved"
[[ $(jq -r '.["flutter.ls_auto_start_launch_minimized"]' "$prefs2") == "true" ]] ||
  fail "missing ls_auto_start_launch_minimized should be seeded"
[[ $(jq -r '.["flutter.ls_alias"]' "$prefs2") == "Custom Alias" ]] ||
  fail "unrelated preferences must be preserved"

# An unavailable custom destination must not block daemon startup.
mkdir -p "$WORKDIR/home3/.local/share/org.localsend.localsend_app" "$WORKDIR/unwritable"
chmod 0500 "$WORKDIR/unwritable"
prefs3="$WORKDIR/home3/.local/share/org.localsend.localsend_app/shared_preferences.json"
cat > "$prefs3" <<EOF
{
  "flutter.ls_destination": "$WORKDIR/unwritable/LocalSend"
}
EOF

HOME="$WORKDIR/home3" XDG_DATA_HOME="$WORKDIR/home3/.local/share" XDG_DOWNLOAD_DIR="$WORKDIR/home3/Downloads" \
  "$ROOT/bin/omarchy-localsend-daemon" --init-config

[[ $(jq -r '.["flutter.ls_destination"]' "$prefs3") == "$WORKDIR/unwritable/LocalSend" ]] ||
  fail "unavailable custom destination must be preserved without failing"

echo "PASS: localsend daemon"
