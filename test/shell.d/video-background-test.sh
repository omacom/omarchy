#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/backgrounds" "$test_tmp/generator-cache" "$test_tmp/direct-cache"
printf 'not a real video\n' >"$test_tmp/backgrounds/sample.mp4"

cat >"$test_tmp/bin/ffmpegthumbnailer" <<'SH'
#!/bin/bash
while (( $# > 0 )); do
  case "$1" in
    -i) input=$2; shift 2 ;;
    -o) output=$2; shift 2 ;;
    *) shift ;;
  esac
done
printf 'thumbnail for %s\n' "$input" >"$output"
SH
chmod +x "$test_tmp/bin/ffmpegthumbnailer"

# The thumbnailer runs in the sandbox, where it cannot record its own calls.
cat >"$test_tmp/bin/omarchy-decode-sandbox" <<'SH'
#!/bin/bash
[[ -z ${THUMBNAILER_CALLS:-} ]] || printf '%s\n' "$*" >>"$THUMBNAILER_CALLS"
exec "$ROOT/bin/omarchy-decode-sandbox" "$@"
SH
chmod +x "$test_tmp/bin/omarchy-decode-sandbox"

cat >"$test_tmp/bin/md5sum" <<'SH'
#!/bin/bash
if (( $# > 0 )); then
  printf 'unexpected file hash: %s\n' "$*" >>"$MD5_FILE_CALLS"
fi
exec /usr/bin/md5sum "$@"
SH
chmod +x "$test_tmp/bin/md5sum"

md5_file_calls="$test_tmp/md5-file-calls"
PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$test_tmp/generator-cache" MD5_FILE_CALLS="$md5_file_calls" \
  "$ROOT/bin/omarchy-menu-images" --prepare-only "$test_tmp/backgrounds"

generator_thumbnail=$(find "$test_tmp/generator-cache/omarchy/image-selector" -maxdepth 1 -type f -name '*.jpg' -print -quit)
[[ -s $generator_thumbnail ]] || fail "menu image generator creates a video thumbnail"

generator_row=$(XDG_CACHE_HOME="$test_tmp/generator-cache" "$ROOT/shell/plugins/image-picker/list.sh" "$test_tmp/backgrounds")
IFS=$'\t' read -r generator_row_path generator_row_thumbnail <<<"$generator_row"
[[ $generator_row_path == "$test_tmp/backgrounds/sample.mp4" && $generator_row_thumbnail == "$generator_thumbnail" ]] || \
  fail "direct picker consumes the menu image generator thumbnail" "$generator_row"

row=$(PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$test_tmp/direct-cache" MD5_FILE_CALLS="$md5_file_calls" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$test_tmp/backgrounds")

IFS=$'\t' read -r row_path row_thumbnail <<<"$row"
[[ $row_path == "$test_tmp/backgrounds/sample.mp4" && $row_thumbnail == *.jpg && -s $row_thumbnail ]] || \
  fail "image picker lists videos with their cached thumbnail" "$row"
[[ ! -s $md5_file_calls ]] || fail "direct video scans avoid hashing the complete media file" "$(<"$md5_file_calls")"

failed_backgrounds="$test_tmp/failed-backgrounds"
failed_cache="$test_tmp/failed-cache"
mkdir -p "$failed_backgrounds" "$failed_cache"
printf 'broken video\n' >"$failed_backgrounds/broken.mp4"
cat >"$test_tmp/bin/ffmpegthumbnailer" <<'SH'
#!/bin/bash
exit 1
SH

cached_row=$(PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$test_tmp/direct-cache" MD5_FILE_CALLS="$md5_file_calls" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$test_tmp/backgrounds")
[[ $cached_row == "$row" ]] || fail "direct picker reuses its cached video thumbnail" "$cached_row"

failed_rows=$(PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$failed_cache" MD5_FILE_CALLS="$md5_file_calls" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$failed_backgrounds")
[[ -z $failed_rows ]] || fail "direct picker omits a video whose thumbnail fails" "$failed_rows"

failed_marker=$(find "$failed_cache/omarchy/image-selector" -maxdepth 1 -type f -name '*.failed' -print -quit)
[[ -n $failed_marker ]] || fail "direct picker remembers a video the converter rejected"

thumbnailer_calls="$test_tmp/thumbnailer-calls"
cat >"$test_tmp/bin/ffmpegthumbnailer" <<'SH'
#!/bin/bash
exit 1
SH

failed_rows=$(PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$failed_cache" THUMBNAILER_CALLS="$thumbnailer_calls" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$failed_backgrounds")
[[ -z $failed_rows && ! -e $thumbnailer_calls ]] || fail "direct picker skips a rejected video on the next scan" "$(cat "$thumbnailer_calls" 2>/dev/null)"

generator_failed_cache="$test_tmp/generator-failed-cache"
PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$generator_failed_cache" THUMBNAILER_CALLS="$thumbnailer_calls" \
  "$ROOT/bin/omarchy-menu-images" --prepare-only "$failed_backgrounds"
[[ -s $thumbnailer_calls ]] || fail "menu image generator tries a video it has not seen"
generator_marker=$(find "$generator_failed_cache/omarchy/image-selector" -maxdepth 1 -type f -name '*.failed' -print -quit)
[[ -n $generator_marker ]] || fail "menu image generator remembers a video the converter rejected"
rm -f "$thumbnailer_calls"
PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$generator_failed_cache" THUMBNAILER_CALLS="$thumbnailer_calls" \
  "$ROOT/bin/omarchy-menu-images" --prepare-only "$failed_backgrounds"
[[ ! -e $thumbnailer_calls ]] || fail "menu image generator skips a rejected video on the next open" "$(<"$thumbnailer_calls")"

# A repaired file gets a fresh key, so the old marker no longer applies, and
# the rows are not cached over its absence, so an in-place repair that leaves
# the directory's mtime alone is still noticed.
touch -d '2 minutes' "$failed_backgrounds/broken.mp4"
PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$generator_failed_cache" THUMBNAILER_CALLS="$thumbnailer_calls" \
  "$ROOT/bin/omarchy-menu-images" --prepare-only "$failed_backgrounds"
[[ -s $thumbnailer_calls ]] || fail "menu image generator retries a video that changed since it was rejected"

timeout_backgrounds="$test_tmp/timeout-backgrounds"
timeout_cache="$test_tmp/timeout-cache"
mkdir -p "$timeout_backgrounds"
printf 'slow video\n' >"$timeout_backgrounds/slow.mp4"
cat >"$test_tmp/bin/ffmpegthumbnailer" <<'SH'
#!/bin/bash
exit 124
SH
timeout_rows=$(PATH="$test_tmp/bin:$PATH" XDG_CACHE_HOME="$timeout_cache" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$timeout_backgrounds")
[[ -z $timeout_rows ]] || fail "direct picker omits a video whose thumbnail timed out" "$timeout_rows"
timeout_marker=$(find "$timeout_cache/omarchy/image-selector" -maxdepth 1 -type f -name '*.failed' -print -quit)
[[ -z $timeout_marker ]] || fail "a timed out video is left to retry rather than remembered as failed"

# A sandbox that cannot start must not decode, nor condemn the video.
mkdir "$test_tmp/no-sandbox"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/no-sandbox/bwrap"
printf '#!/bin/bash\ntouch "%s"\n' "$test_tmp/decoded" >"$test_tmp/no-sandbox/ffmpegthumbnailer"
chmod +x "$test_tmp/no-sandbox/"*
PATH="$test_tmp/no-sandbox:$test_tmp/bin:$PATH" XDG_CACHE_HOME="$test_tmp/no-sandbox-cache" \
  "$ROOT/shell/plugins/image-picker/list.sh" "$timeout_backgrounds" >/dev/null
PATH="$test_tmp/no-sandbox:$test_tmp/bin:$PATH" XDG_CACHE_HOME="$test_tmp/no-sandbox-cache" \
  "$ROOT/bin/omarchy-menu-images" --prepare-only "$timeout_backgrounds"
[[ ! -e $test_tmp/decoded ]] || fail "a video is not decoded when the sandbox cannot start"
[[ -z $(find "$test_tmp/no-sandbox-cache" -name '*.failed') ]] || fail "a video the sandbox never decoded is left to retry"
pass "a sandbox that cannot start decodes nothing and leaves the video to retry"

# Uncached still images skip legacy content hashing when cache_dir has no
# unmatched thumbnails, legacy content-hash thumbnails still resolve when
# present, and index.tsv lookups preserve backslashes in paths.
still_backgrounds="$test_tmp/still-backgrounds"
still_cache="$test_tmp/still-cache"
mkdir -p "$still_backgrounds" "$still_cache/omarchy/image-selector"
printf 'plain image bytes\n' >"$still_backgrounds/plain.png"
printf 'backslash\\image\n' >"$still_backgrounds/back\\slash.png"

legacy_hash=$(md5sum "$still_backgrounds/plain.png" | cut -d ' ' -f 1)
printf 'legacy thumb\n' >"$still_cache/omarchy/image-selector/$legacy_hash.jpg"

bs_sig=$(stat -Lc '%s:%Y' "$still_backgrounds/back\\slash.png")
printf '%s\t%s\t%s\n' "$still_backgrounds/back\\slash.png" "$bs_sig" "bsindexed" >"$still_cache/omarchy/image-selector/index.tsv"
printf 'indexed thumb\n' >"$still_cache/omarchy/image-selector/bsindexed.jpg"

still_rows=$(XDG_CACHE_HOME="$still_cache" "$ROOT/shell/plugins/image-picker/list.sh" "$still_backgrounds")
grep -Fqx "$still_backgrounds/plain.png"$'\t'"$still_cache/omarchy/image-selector/$legacy_hash.jpg" <<<"$still_rows" ||
  fail "direct picker resolves legacy content-hash thumbnails when present" "$still_rows"
grep -Fqx "$still_backgrounds/back\\slash.png"$'\t'"$still_cache/omarchy/image-selector/bsindexed.jpg" <<<"$still_rows" ||
  fail "direct picker matches index.tsv paths containing backslashes" "$still_rows"

empty_still_cache="$test_tmp/empty-still-cache"
mkdir -p "$empty_still_cache"
empty_still_rows=$(XDG_CACHE_HOME="$empty_still_cache" "$ROOT/shell/plugins/image-picker/list.sh" "$still_backgrounds")
grep -Fqx "$still_backgrounds/plain.png"$'\t'"$still_backgrounds/plain.png" <<<"$empty_still_rows" ||
  fail "direct picker falls back to original still image when cache is empty" "$empty_still_rows"
pass "direct picker handles legacy thumbnails, backslash paths, and empty caches"

# Qt Multimedia ships for building apps; the shell itself plays video through OWE.
if grep -rqs 'import QtMultimedia' "$ROOT/shell"; then
  fail "Qt Multimedia is no longer needed by the shell"
fi

pass "menu image generator creates thumbnails consumed by the picker"
pass "direct picker generates and reuses still thumbnails"
pass "direct picker omits videos whose thumbnails cannot be generated"
pass "a rejected video is remembered so it costs nothing on the next open"
pass "a timed out video is left to retry"

# Staged video background selection, snapshot eligibility, and missing-background
# recovery live in cmd/omarchy-theme/set.go and are covered by
# TestStagedBackgroundSelectionAndVideoSnapshots in cmd/omarchy-theme/theme_test.go.
