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
printf '%s\n' "$*" >>"$THUMBNAILER_CALLS"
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

# Rust-vs-Bash raw-byte parity for shell/plugins/image-picker/list.sh
_picker_core="$ROOT/cmd/omarchy-image-picker/build/omarchy-image-picker-core"
if [[ ! -x $_picker_core && ! -x $ROOT/bin/omarchy-image-picker-core && ! -x $ROOT/cmd/omarchy-image-picker/target/release/omarchy-image-picker-core ]]; then
  if command -v cargo >/dev/null 2>&1; then
    _picker_dir="$ROOT/cmd/omarchy-image-picker"
    _cargo_build_out=$(cd "$_picker_dir" && cargo build --release --locked --target-dir "$_picker_dir/target" 2>&1) ||
      fail "omarchy-image-picker-core builds with cargo" "$_cargo_build_out"
    [[ -x $_picker_dir/target/release/omarchy-image-picker-core ]] ||
      fail "omarchy-image-picker-core binary is missing after cargo build" "$_cargo_build_out"
    mkdir -p "$_picker_dir/build"
    cp -f "$_picker_dir/target/release/omarchy-image-picker-core" "$_picker_core"
    [[ -x $_picker_core ]] ||
      fail "omarchy-image-picker-core binary is not executable after copy"
  fi
fi

if [[ -x $ROOT/bin/omarchy-image-picker-core || -x $_picker_core || -x $ROOT/cmd/omarchy-image-picker/target/release/omarchy-image-picker-core ]]; then
  parity_d1="$test_tmp/parity/dir one"
  parity_d2="$test_tmp/parity/dir two"
  parity_d3="$test_tmp/parity/dir three"
  parity_empty="$test_tmp/parity/empty"
  parity_sub="$parity_d1/nested"
  parity_target="$test_tmp/parity/targets"
  parity_cache="$test_tmp/parity-cache"
  parity_cache_dir="$parity_cache/omarchy/image-selector"
  mkdir -p "$parity_d1" "$parity_d2" "$parity_d3" "$parity_empty" "$parity_sub" "$parity_target" "$parity_cache_dir"

  printf 'img1\n' >"$parity_d1/a_1.jpg"
  printf 'img2\n' >"$parity_d1/a-2.jpg"
  printf 'img3\n' >"$parity_d1/B.JPG"
  printf 'img4\n' >"$parity_d1/my wall paper.png"
  printf 'img5\n' >"$parity_d1/it's \"quoted\".JPEG"
  printf 'img6\n' >"$parity_d1/.hidden.webp"
  printf 'img7\n' >"$parity_d1/back\\slash.png"
  printf 'ignore\n' >"$parity_d1/notes.txt"
  printf 'ignore\n' >"$parity_d1/noext"
  printf 'nested\n' >"$parity_sub/should-skip.png"
  printf 'target\n' >"$parity_target/real.gif"
  ln -s "$parity_target/real.gif" "$parity_d1/linked.gif"
  ln -s "$parity_target/does-not-exist.png" "$parity_d1/broken.png"
  ln -s "$parity_sub" "$parity_d1/dir-link.png"

  printf 'img8\n' >"$parity_d2/zebra.bmp"
  printf 'vid1\n' >"$parity_d2/clip.MP4"
  printf 'vid2\n' >"$parity_d2/rejected.webm"
  printf 'img9\n' >"$parity_d3/double.png"

  # Seed index.tsv, legacy content-hash thumbnail, cached video thumbnail, and failed video marker.
  p_legacy_hash=$(md5sum "$parity_d1/my wall paper.png" | cut -d ' ' -f 1)
  printf 'legacy\n' >"$parity_cache_dir/$p_legacy_hash.jpg"

  p_bs_sig=$(stat -Lc '%s:%Y' "$parity_d1/back\\slash.png")
  p_d3_sig=$(stat -Lc '%s:%Y' "$parity_d3/double.png")
  printf '%s\t%s\t%s\n%s\t%s\t%s\n' \
    "$parity_d1/back\\slash.png" "$p_bs_sig" "parityidx" \
    "$parity_d3//double.png" "$p_d3_sig" "paritydouble" \
    >"$parity_cache_dir/index.tsv"
  printf 'indexed\n' >"$parity_cache_dir/parityidx.jpg"
  printf 'indexed-double\n' >"$parity_cache_dir/paritydouble.jpg"

  p_vid_sig=$(stat -Lc '%s:%Y' "$parity_d2/clip.MP4")
  p_vid_hash=$(printf '%s\t%s' "$parity_d2/clip.MP4" "$p_vid_sig" | md5sum | cut -d ' ' -f 1)
  printf 'vidthumb\n' >"$parity_cache_dir/$p_vid_hash.jpg"

  p_bad_sig=$(stat -Lc '%s:%Y' "$parity_d2/rejected.webm")
  p_bad_hash=$(printf '%s\t%s' "$parity_d2/rejected.webm" "$p_bad_sig" | md5sum | cut -d ' ' -f 1)
  : >"$parity_cache_dir/$p_bad_hash.jpg.failed"

  parity_dirs=$(printf '%s/\n\n%s\n%s\n%s//\n%s/missing' "$parity_d1" "$parity_empty" "$parity_d2" "$parity_d3" "$test_tmp/parity")

  # Verify fast path executes without python3 and matches bash fallback byte-for-byte.
  no_py_bin="$test_tmp/no-py-bin"
  mkdir -p "$no_py_bin"
  printf '#!/bin/bash\nexit 99\n' >"$no_py_bin/python3"
  chmod +x "$no_py_bin/python3"

  OMARCHY_IMAGE_PICKER_DISABLE_RUST=1 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_dirs" >"$test_tmp/parity-bash.out"
  OMARCHY_IMAGE_PICKER_DISABLE_RUST=0 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    PATH="$no_py_bin:$PATH" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_dirs" >"$test_tmp/parity-rust.out"
  cmp -s "$test_tmp/parity-bash.out" "$test_tmp/parity-rust.out" ||
    fail "Rust fast-path matches Bash fallback byte-for-byte (default locale)" "$(diff -u "$test_tmp/parity-bash.out" "$test_tmp/parity-rust.out" || true)"

  LC_ALL=C OMARCHY_IMAGE_PICKER_DISABLE_RUST=1 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_dirs" >"$test_tmp/parity-bash-c.out"
  LC_ALL=C OMARCHY_IMAGE_PICKER_DISABLE_RUST=0 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    PATH="$no_py_bin:$PATH" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_dirs" >"$test_tmp/parity-rust-c.out"
  cmp -s "$test_tmp/parity-bash-c.out" "$test_tmp/parity-rust-c.out" ||
    fail "Rust fast-path matches Bash fallback byte-for-byte (LC_ALL=C)" "$(diff -u "$test_tmp/parity-bash-c.out" "$test_tmp/parity-rust-c.out" || true)"

  # Empty directory parity.
  OMARCHY_IMAGE_PICKER_DISABLE_RUST=1 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_empty" >"$test_tmp/parity-bash-empty.out"
  OMARCHY_IMAGE_PICKER_DISABLE_RUST=0 OMARCHY_PATH="$ROOT" XDG_CACHE_HOME="$parity_cache" \
    PATH="$no_py_bin:$PATH" \
    "$ROOT/shell/plugins/image-picker/list.sh" "$parity_empty" >"$test_tmp/parity-rust-empty.out"
  cmp -s "$test_tmp/parity-bash-empty.out" "$test_tmp/parity-rust-empty.out" ||
    fail "Rust fast-path matches Bash fallback byte-for-byte on empty directory"

  pass "Rust fast-path matches Bash fallback byte-for-byte across realistic fixtures"
else
  skip "omarchy-image-picker-core parity (no Rust binary or cargo available)"
fi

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
