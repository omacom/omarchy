#!/bin/bash

# omarchy:exclusive - the fixture opens a fullscreen window, which would take
# the focus from any test sharing the compositor.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "notification pictures"
if ! command -v dbus-run-session >/dev/null 2>&1 || ! command -v gdbus >/dev/null 2>&1; then
  skip "dbus-run-session or gdbus not installed; skipping notification pictures"
  exit 0
fi

qml_fixture_scratch

# Keep the fixture's notification server off the desktop session bus, on one
# that starts no services: a portal would outlive the fixture and hold mounts
# in the runtime directory.
cat >"$QML_FIXTURE_TMP/bus.conf" <<'CONF'
<!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN" "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
<busconfig>
  <type>session</type>
  <listen>unix:tmpdir=/tmp</listen>
  <policy context="default">
    <allow send_destination="*" eavesdrop="true"/>
    <allow eavesdrop="true"/>
    <allow own="*"/>
  </policy>
</busconfig>
CONF
quickshell() { exec dbus-run-session --config-file="$QML_FIXTURE_TMP/bus.conf" -- quickshell "$@"; }

# The sender's file is gone before the restart, as Chromium's is.
image="$QML_FIXTURE_TMP/sent.svg"
printf '<svg xmlns="http://www.w3.org/2000/svg" width="512" height="256"><rect width="512" height="256" fill="red"/></svg>' >"$image"
OMARCHY_NOTIFICATION_TEST_IMAGE="$image" run_qml_fixture notification-pictures "a card keeps its picture through a restart, in history and under a fullscreen window" Ui Commons
