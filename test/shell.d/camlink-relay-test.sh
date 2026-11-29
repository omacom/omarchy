#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# v4l2-relayd links the configured VIDEOSRC straight to an appsink carrying the
# virtual camera's caps. The Cam Link offers only the mode its HDMI source
# sends, so a source that can't reach those caps fails to negotiate and the
# camera stays black. Stand videotestsrc in for the Cam Link at the modes it
# offers and check that the shipped source delivers frames at the output caps.

if ! command -v gst-launch-1.0 >/dev/null || ! gst-inspect-1.0 --exists videotestsrc; then
  skip "Cam Link relay source negotiates the virtual camera's caps (GStreamer is not installed)"
  exit 0
fi

conf="$ROOT/default/v4l2-relayd/camlink.conf"
VIDEOSRC=$(sed -n 's/^VIDEOSRC="\(.*\)"$/\1/p' "$conf")
FORMAT=$(sed -n 's/^FORMAT=//p' "$conf")
WIDTH=$(sed -n 's/^WIDTH=//p' "$conf")
HEIGHT=$(sed -n 's/^HEIGHT=//p' "$conf")
FRAMERATE=$(sed -n 's/^FRAMERATE=//p' "$conf")

output_caps="video/x-raw,format=$FORMAT,width=$WIDTH,height=$HEIGHT,framerate=$FRAMERATE"
# An I420 or NV12 frame is width x height x 1.5 bytes.
frame_bytes=$(( WIDTH * HEIGHT * 3 / 2 ))

for mode in "YUY2,width=1920,height=1080,framerate=50/1" "NV12,width=3840,height=2160,framerate=25/1"; do
  camera="videotestsrc num-buffers=10 ! video/x-raw,format=$mode"
  source=${VIDEOSRC/v4l2src device=\/dev\/camlink4k/$camera}
  [[ $source != "$VIDEOSRC" ]] || fail "VIDEOSRC starts from the Cam Link device" "$VIDEOSRC"

  # shellcheck disable=SC2086 # the pipeline description is word-split by design
  if ! output=$(timeout 60 gst-launch-1.0 -v $source ! capsfilter caps="$output_caps" ! fakesink sync=false silent=false 2>&1); then
    fail "Cam Link at $mode reaches $output_caps" "$output"
  fi

  frames=$(grep -c "chain .*($frame_bytes bytes" <<<"$output" || true)
  (( frames > 0 )) || fail "Cam Link at $mode delivers ${WIDTH}x$HEIGHT frames" "$output"
  pass "Cam Link at $mode delivers $frames frames at $output_caps"
done
