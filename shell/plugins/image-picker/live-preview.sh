#!/bin/bash

# One live background video -> a small looping animated WebP preview for the
# picker. Cached by the row's preview path (keyed by the video's signature).
set -u

video=${1:-}
output=${2:-}
[[ -n $video && -r $video && -n $output ]] || exit 1
[[ -s $output ]] && exit 0

mkdir -p "${output%/*}" || exit 1
lock="$output.lock"
exec {lock_fd}>"$lock" || exit 1
flock -w 30 "$lock_fd" || exit 1
[[ -s $output ]] && exit 0

tmp="$output.$$.webp"
if timeout -k 5 30 ffmpeg -y -v error -ss 0 -t 3 -i "$video" \
    -vf "fps=8,scale=640:360:force_original_aspect_ratio=increase,crop=640:360" \
    -an -c:v libwebp_anim -loop 0 -compression_level 4 -q:v 60 "$tmp" >/dev/null 2>&1 &&
  [[ -s $tmp ]]; then
  mv -f "$tmp" "$output"
  exit 0
fi

rm -f "$tmp"
exit 1
