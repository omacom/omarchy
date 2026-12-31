#!/bin/bash

render_svg_thumbnail() (
  set -o pipefail
  local original=$1
  if [[ -L $original ]]; then original=$(readlink -e -- "$original") || return 1; fi
  timeout --kill-after=2 30 rsvg-convert --width 1536 --height 864 --keep-aspect-ratio -- "$original" |
    env VIPS_CONCURRENCY=1 timeout --kill-after=2 30 vipsthumbnail stdin --size 1536x864 --smartcrop=centre --path "$2[Q=82,strip]"
)

is_video_path() {
  [[ ${1,,} =~ \.(mp4|m4v|mov|webm|mkv|avi)$ ]]
}

generate_thumbnail() {
  local image="$1"
  local thumbnail="$2"
  local lock="$thumbnail.lock"
  local lock_fd
  local tmp="$thumbnail.$$.jpg"
  local thumbnail_command

  # Older releases used directories as locks, which could survive a killed
  # generator and block this thumbnail forever. Only reap aged ones, so a
  # legacy generator still running through an upgrade keeps its lock.
  if [[ -d $lock ]] && (( $(date +%s) - $(stat -c '%Y' "$lock" 2>/dev/null || date +%s) > 120 )); then
    rmdir "$lock" 2>/dev/null
  fi

  exec {lock_fd}>"$lock" || return
  flock -w 30 "$lock_fd" || return

  # A generator killed mid-write leaves its partial $thumbnail.<pid>.jpg
  # behind. Only the lock holder writes these, so any found now are stale.
  rm -f "$thumbnail".*.jpg

  [[ -f $thumbnail ]] && return

  # Callers fan out one generator per file, so keep each image conversion
  # single-threaded. ffmpegthumbnailer provides a still preview for videos.
  if is_video_path "$image"; then
    # Videos are generated before the picker opens, so one unreadable or
    # stalled file must not hold it shut. A failed run drops the row.
    thumbnail_command=(timeout -k 5 10 ffmpegthumbnailer -i "$image" -o "$tmp" -s 1536 -q 8)
  elif [[ ${image,,} == *.svg ]]; then
    # Give librsvg the original pathname as the base for relative resources.
    # Bound the raster before handing it to the same crop and JPEG encoder.
    thumbnail_command=(render_svg_thumbnail "$image" "$tmp")
  else
    thumbnail_command=(env VIPS_CONCURRENCY=1 timeout --kill-after=2 30 vipsthumbnail "$image" --size 1536x864 --smartcrop=centre --path "$tmp[Q=82,strip]")
  fi

  # Close the lock fd for the converter: an orphaned or hung child must not
  # keep holding the lock after this shell is killed.
  if "${thumbnail_command[@]}" {lock_fd}>&-; then
    mv -f "$tmp" "$thumbnail"
  else
    status=$?
    rm -f "$tmp" "$thumbnail"
    # Remember a video the converter rejected, so it costs nothing on the next
    # open. The key covers size and mtime, so a repaired file starts clean. A
    # timeout is left to retry: the machine may only have been busy.
    if is_video_path "$image" && (( status != 124 && status != 137 )); then
      : >"$thumbnail.failed"
    fi
  fi
}
