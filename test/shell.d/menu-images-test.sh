#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command flock
require_command setsid
require_command magick
require_command vips
require_command vipsthumbnail

tmp=$(mktemp -d)
lazy_groups=()
cleanup() {
  local status=$? state_dir group running attempt
  trap - EXIT
  # Release every fixture gate, including on an assertion failure. Each lazy
  # invocation owns a private process group, so its detached pool is tracked.
  # Glob the state directories, not the gate files: a gate that does not
  # exist yet cannot match, and its workers would wait out the poll below.
  for state_dir in "$tmp"/lazy-state*/; do
    [[ -d $state_dir ]] || continue
    touch "$state_dir/gate"
  done
  for attempt in {1..500}; do
    running=false
    for group in "${lazy_groups[@]}"; do
      if kill -0 -- "-$group" 2>/dev/null; then running=true; fi
    done
    [[ $running == "true" ]] || break
    sleep 0.02
  done
  for group in "${lazy_groups[@]}"; do
    kill -TERM -- "-$group" 2>/dev/null || true
    wait "$group" 2>/dev/null || true
  done
  rm -rf "$tmp"
  exit "$status"
}
trap cleanup EXIT

cache_home="$tmp/cache"
images="$tmp/images"
stub_bin="$tmp/bin"
mkdir -p "$images" "$stub_bin"

cat >"$stub_bin/vipsthumbnail" <<'EOF'
#!/bin/bash

image="$1"
shift

while (( $# > 0 )); do
  if [[ $1 == "--path" ]]; then
    output=${2%%\[*}
    break
  fi
  shift
done

if [[ -f ${VIPSTHUMBNAIL_FAIL_FILE:-} ]] && grep -Fxq "$image" "$VIPSTHUMBNAIL_FAIL_FILE"; then
  exit 1
fi

[[ -z ${VIPSTHUMBNAIL_CALLS_FILE:-} ]] || printf '%s\n' "$image" >>"$VIPSTHUMBNAIL_CALLS_FILE"
[[ -z ${VIPSTHUMBNAIL_DELAY:-} ]] || sleep "$VIPSTHUMBNAIL_DELAY"
printf 'thumbnail' >"$output"
EOF
chmod +x "$stub_bin/vipsthumbnail"

for name in one two three; do
  printf 'image-%s' "$name" >"$images/$name.png"
done

cache_dir="$cache_home/omarchy/image-selector"
mkdir -p "$cache_dir"

stale_tmp=""
live_lock=""
for image in "$images"/*; do
  signature=$(stat -Lc '%s:%Y' "$image")
  hash=$(printf '%s\t%s' "$image" "$signature" | md5sum | cut -d ' ' -f 1)
  mkdir "$cache_dir/$hash-srgb.jpg.lock"
  touch -m -d '10 minutes ago' "$cache_dir/$hash-srgb.jpg.lock"
  stale_tmp="$cache_dir/$hash-srgb.jpg.4242.jpg"
  live_lock="$cache_dir/$hash-srgb.jpg.lock"
done
printf 'partial' >"$stale_tmp"

cache_key=srgb-$(printf '%s' "$images" | md5sum | cut -d ' ' -f 1)
printf '%s\t%s' "$images/one.png" "$cache_dir/missing.jpg" >"$cache_dir/$cache_key.rows"
printf 'v2\n%s:%s\n' "$images" "$(stat -Lc '%Y' "$images")" >"$cache_dir/$cache_key.signature"
printf 'v1\n%s:%s\n' "$images" "$(stat -Lc '%Y' "$images")" >"$cache_dir/$cache_key.fast-signature"

PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

(( $(find "$cache_dir" -maxdepth 1 -name '*.jpg' -type f | wc -l) == 3 )) ||
  fail "image menu recovers thumbnails from stranded locks"
(( $(awk 'END { print NR }' "$cache_dir/$cache_key.rows") == 3 )) ||
  fail "image menu rebuilds every row after cache invalidation"
[[ $(head -n 1 "$cache_dir/$cache_key.signature") == "v4" ]] ||
  fail "image menu invalidates stale row caches"
[[ ! -e $stale_tmp ]] ||
  fail "image menu clears partial thumbnails left by killed generators"
pass "image menu recovers stranded locks and stale rows"

rm -rf "$cache_home"
mkdir -p "$cache_dir"
mkdir "$live_lock"

PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

(( $(find "$cache_dir" -maxdepth 1 -name '*.jpg' -type f | wc -l) == 2 )) ||
  fail "image menu skips a thumbnail whose fresh legacy lock may still be owned"
[[ -d $live_lock ]] ||
  fail "image menu leaves a fresh legacy lock directory alone"
[[ ! -e $cache_dir/$cache_key.rows ]] ||
  fail "image menu does not cache rows while a legacy generator holds a lock"
pass "image menu respects a live legacy generator's lock"

rm -rf "$cache_home"
mkdir -p "$cache_home"
printf '%s\n' "$images/two.png" >"$tmp/failures"

PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" VIPSTHUMBNAIL_FAIL_FILE="$tmp/failures" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

cache_dir="$cache_home/omarchy/image-selector"
[[ ! -e $cache_dir/$cache_key.rows ]] || fail "image menu does not cache incomplete rows"
[[ ! -e $cache_dir/$cache_key.signature ]] || fail "image menu does not sign incomplete rows"
[[ ! -e $cache_dir/$cache_key.fast-signature ]] || fail "image menu does not fast-cache incomplete rows"
pass "image menu leaves failed thumbnail batches uncached"

rm "$tmp/failures"
PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

(( $(find "$cache_dir" -maxdepth 1 -name '*.jpg' -type f | wc -l) == 3 )) ||
  fail "image menu retries a previously failed thumbnail"
(( $(awk 'END { print NR }' "$cache_dir/$cache_key.rows") == 3 )) ||
  fail "image menu caches every row after retry"
pass "image menu completes and caches a later retry"

rm -rf "$cache_home"
mkdir -p "$cache_home"
: >"$tmp/calls"

# The delay keeps both runs inside the generation window so the locks are
# actually contended rather than the second run arriving after the first.
pids=()
for run in 1 2; do
  PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
    VIPSTHUMBNAIL_CALLS_FILE="$tmp/calls" VIPSTHUMBNAIL_DELAY=0.25 \
    "$ROOT/bin/omarchy-menu-images" --cache-only "$images" &
  pids+=($!)
done
for pid in "${pids[@]}"; do
  wait "$pid" || fail "concurrent image menu runs exit cleanly"
done

(( $(wc -l <"$tmp/calls") == 3 )) || fail "image menu serializes concurrent thumbnail generators"

rm -f "$cache_dir"/*.jpg
rm -f "$cache_dir/$cache_key.rows" "$cache_dir/$cache_key.signature" "$cache_dir/$cache_key.fast-signature"
PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" VIPSTHUMBNAIL_CALLS_FILE="$tmp/calls" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

(( $(wc -l <"$tmp/calls") == 6 )) || fail "image menu releases thumbnail locks after generation"
pass "image menu owns locks for exactly one generator lifetime"

rm -rf "$cache_home"
mkdir -p "$cache_home"
rows=$(PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --print-rows "$images")

(( $(wc -l <<<"$rows") == 3 )) || fail "image menu prints one row per image"
while IFS=$'\t' read -r row_image row_thumbnail; do
  [[ $row_image == "$images"/* && -f $row_thumbnail ]] ||
    fail "image menu prints each image with its generated thumbnail"
done <<<"$rows"
pass "image menu prints its rows for the shell to hold"

# An editor saving in place changes the file but not its directory's mtime.
[[ -f $cache_dir/$cache_key.rows && -f $cache_dir/$cache_key.fast-signature ]] ||
  fail "image menu caches the rows it prints"
touch -r "$images" "$tmp/images-mtime"
printf 'image-one-saved-in-place' >"$images/one.png"
touch -r "$tmp/images-mtime" "$images"
signature=$(stat -Lc '%s:%Y' "$images/one.png")
hash=$(printf '%s\t%s' "$images/one.png" "$signature" | md5sum | cut -d ' ' -f 1)
rows=$(PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --print-rows "$images")

grep -Fxq "$images/one.png"$'\t'"$cache_dir/$hash-srgb.jpg" <<<"$rows" ||
  fail "image menu regenerates the thumbnail of an image overwritten in place"
pass "image menu notices an image overwritten in place"

color_images="$tmp/color-images"
color_cache="$tmp/color-cache"
color_thumbnail_dir="$color_cache/omarchy/image-selector"
tagged="$color_images/tagged.jpg"
mkdir -p "$color_images" "$color_thumbnail_dir"
magick -size 300x200 xc:'#ba4532' "$tmp/srgb.png"
vips icc_transform "$tmp/srgb.png" "$tagged" p3 --input-profile srgb
signature=$(stat -Lc '%s:%Y' "$tagged")
hash=$(printf '%s\t%s' "$tagged" "$signature" | md5sum | cut -d ' ' -f 1)
magick "$tagged" -strip "$color_thumbnail_dir/$hash.jpg"

legacy_key=$(printf '%s' "$color_images" | md5sum | cut -d ' ' -f 1)
exec {legacy_pool_lock}>"$color_thumbnail_dir/$legacy_key.rows.thumbnails.lock"
flock "$legacy_pool_lock"
# A legacy invocation can also take a relative directory named srgb first.
legacy_pair_key=$(printf 'srgb\n%s' "$color_images" | md5sum | cut -d ' ' -f 1)
exec {legacy_pair_lock}>"$color_thumbnail_dir/$legacy_pair_key.rows.thumbnails.lock"
flock "$legacy_pair_lock"
setsid env XDG_CACHE_HOME="$color_cache" timeout --foreground 10 \
  flock -F "$tmp/color-pool" "$ROOT/bin/omarchy-menu-images" --lazy-thumbnails --print-rows "$color_images" \
  {legacy_pool_lock}>&- {legacy_pair_lock}>&- >"$tmp/color-lazy-rows" &
color_group=$!
lazy_groups+=("$color_group")
wait "$color_group" || fail "image menu opens while a legacy thumbnail pool is active"
# The detached pool inherits the lock until its last converter exits.
flock -w 30 "$tmp/color-pool" true || fail "thumbnail pool did not exit"
exec {legacy_pool_lock}>&- {legacy_pair_lock}>&-
[[ -s $color_thumbnail_dir/$hash-srgb.jpg ]] ||
  fail "the legacy thumbnail pool does not hold back color-managed jobs"

rows=$(XDG_CACHE_HOME="$color_cache" "$ROOT/bin/omarchy-menu-images" --print-rows "$color_images")
thumbnail=${rows#*$'\t'}
color_error=$(magick "$thumbnail" -format '%[fx:abs(255*r-186)+abs(255*g-69)+abs(255*b-50)]' info:)
awk -v error="$color_error" 'BEGIN { exit !(error <= 7) }' ||
  fail "image menu generates a color-correct thumbnail even when an old one exists" "$color_error"
picker_rows=$(XDG_CACHE_HOME="$color_cache" "$ROOT/shell/plugins/image-picker/list.sh" "$color_images")
[[ $picker_rows == "$rows" ]] || fail "direct picker reuses the color-correct thumbnail"
pass "both pickers use sRGB thumbnails for tagged still images"

mkdir "$tmp/linear"
magick -size 100x100 xc:'#808080' -set gamma 1 -define png:exclude-chunk=all -define png:include-chunk=gAMA "PNG24:$tmp/linear/gray.png"
rows=$(XDG_CACHE_HOME="$color_cache" "$ROOT/bin/omarchy-menu-images" --print-rows "$tmp/linear")
gray=$(magick "${rows#*$'\t'}" -format '%[fx:round(255*r)]' info:)
(( gray >= 186 && gray <= 190 )) || fail "linear PNG thumbnails match the displayed gray" "$gray"
pass "image menu converts linear PNGs without an ICC profile"

bg_home="$tmp/bg-home"
bg_bin="$tmp/bg-bin"
mkdir -p "$bg_home/.local/state/omarchy/current/theme/backgrounds" "$bg_bin"
printf 'plain\n' >"$bg_home/.local/state/omarchy/current/theme.name"
for command in omarchy-shell omarchy-notification-send; do
  cat >"$bg_bin/$command" <<'EOF'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$BG_CALLS"
EOF
done
chmod +x "$bg_bin/"*
status=0
HOME="$bg_home" OMARCHY_PATH="$ROOT" PATH="$bg_bin:$ROOT/bin:$PATH" XDG_CACHE_HOME="$cache_home" BG_CALLS="$tmp/bg-calls" \
  "$ROOT/bin/omarchy-theme-bg-switcher" >/dev/null 2>&1 || status=$?
if (( status == 3 )) && grep -q 'No background was found for theme' "$tmp/bg-calls" && ! grep -q 'image-selector open' "$tmp/bg-calls"; then
  pass "background switcher with no backgrounds says so instead of opening an empty picker"
else
  fail "background switcher with no backgrounds says so instead of opening an empty picker" "exit $status: $(cat "$tmp/bg-calls" 2>/dev/null)"
fi

# --print-rows lets the shell preload backgrounds without notifying on an empty
# theme and prints the resolved row list when images exist.
: >"$tmp/bg-calls"
empty_rows=$(HOME="$bg_home" OMARCHY_PATH="$ROOT" PATH="$bg_bin:$ROOT/bin:$PATH" XDG_CACHE_HOME="$cache_home" BG_CALLS="$tmp/bg-calls" \
  "$ROOT/bin/omarchy-theme-bg-switcher" --print-rows)
if [[ -z $empty_rows && ! -s $tmp/bg-calls ]]; then
  pass "background switcher --print-rows prints nothing silently when no backgrounds exist"
else
  fail "background switcher --print-rows prints nothing silently when no backgrounds exist" "rows=$empty_rows calls=$(cat "$tmp/bg-calls" 2>/dev/null)"
fi

printf 'bg' >"$bg_home/.local/state/omarchy/current/theme/backgrounds/wall.png"
bg_rows=$(HOME="$bg_home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-theme-bg-switcher" --print-rows)
grep -q "$bg_home/.local/state/omarchy/current/theme/backgrounds/wall.png" <<<"$bg_rows" ||
  fail "background switcher --print-rows prints the current theme's backgrounds" "$bg_rows"
pass "background switcher --print-rows prints the current theme's backgrounds"

# Cancelling the picker completes the request with an empty selection file and
# must exit 1 with no output so callers do not treat cancellation as a choice.
cat >"$stub_bin/omarchy-shell" <<'EOF'
#!/bin/bash
if [[ ${1:-} == "image-selector" && ${2:-} == "open" ]]; then
  : >"$7"
  printf 'ok\n'
  exit 0
fi
exit 1
EOF
chmod +x "$stub_bin/omarchy-shell"

status=0
output=$(PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" "$images") || status=$?
(( status == 1 )) || fail "cancelled image menu exits 1" "got status $status"
[[ -z $output ]] || fail "cancelled image menu prints nothing" "got: $output"
pass "cancelled image menu exits 1 with no output"

# Block converters behind a gate: printing lazy rows must neither await them
# nor start one process per image. Repeated refreshes share one worker pool.
lazy_images="$tmp/lazy-images"
lazy_state="$tmp/lazy-state"
mkdir -p "$lazy_images" "$lazy_state"
for (( i = 0; i < 40; i++ )); do
  printf 'image' >"$lazy_images/$i.png"
done
printf '0\n' >"$lazy_state/active"
printf '0\n' >"$lazy_state/peak"
cat >"$stub_bin/nproc" <<'EOF'
#!/bin/bash
echo "${FAKE_CORES:-2}"
EOF
cat >"$stub_bin/vipsthumbnail" <<'EOF'
#!/bin/bash
while (( $# > 0 )); do
  if [[ $1 == "--path" ]]; then output=${2%%\[*}; break; fi
  shift
done
exec 9>"$LAZY_STATE/lock"
priority=$(ps -o ni= -p "$$")
(( priority >= 10 )) || : >"$LAZY_STATE/priority-failed"
[[ $(ionice -p "$$") == "idle" ]] || : >"$LAZY_STATE/priority-failed"
flock 9
active=$(<"$LAZY_STATE/active")
active=$((active + 1))
printf '%s\n' "$active" >"$LAZY_STATE/active"
(( active <= $(<"$LAZY_STATE/peak") )) || printf '%s\n' "$active" >"$LAZY_STATE/peak"
flock -u 9
while [[ ! -f $LAZY_STATE/gate ]]; do sleep 0.02; done
printf 'thumbnail' >"$output"
flock 9
active=$(<"$LAZY_STATE/active")
printf '%s\n' "$((active - 1))" >"$LAZY_STATE/active"
echo done >>"$LAZY_STATE/completed"
EOF
chmod +x "$stub_bin/nproc" "$stub_bin/vipsthumbnail"

lazy_rows() {
  setsid env PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$tmp/lazy-cache-$cores" LAZY_STATE="$lazy_state" FAKE_CORES="$cores" \
    timeout --foreground 10 "$ROOT/bin/omarchy-menu-images" --lazy-thumbnails --print-rows "$lazy_images" >"$lazy_state/rows" &
  local group=$!
  lazy_groups+=("$group")
  wait "$group" || fail "lazy image menu returns rows without waiting for its pool"
  rows=$(<"$lazy_state/rows")
}

# The stub updates active, peak, and completed under $lazy_state/lock, so
# readers take the same lock to avoid empty mid-write reads or a stale peak.
read_lazy_counts() {
  local lock_fd
  exec {lock_fd}>"$lazy_state/lock"
  flock "$lock_fd"
  active=$(<"$lazy_state/active")
  peak=$(<"$lazy_state/peak")
  completed=0
  [[ ! -f $lazy_state/completed ]] || completed=$(wc -l <"$lazy_state/completed")
  exec {lock_fd}>&-
}

for cores in 1 2 8; do
  rm -f "$lazy_images/new.png"
  printf 'image' >"$lazy_images/0.png"
  lazy_state="$tmp/lazy-state-$cores"
  mkdir -p "$lazy_state"
  printf '0\n' >"$lazy_state/active"
  printf '0\n' >"$lazy_state/peak"
  expected_workers=1
  (( cores < 4 )) || expected_workers=2
  for run in 1 2; do
    lazy_rows
    (( $(wc -l <<<"$rows") == 40 )) || fail "lazy image menu returns all rows before conversion"
  done
  for attempt in {1..100}; do
    read_lazy_counts
    (( active == expected_workers )) && break
    sleep 0.02
  done
  read_lazy_counts
  (( active == expected_workers && peak == expected_workers )) ||
    fail "lazy image menu bounds repeated refreshes to $expected_workers workers on $cores cores"
  [[ ! -e $lazy_state/completed ]] || fail "lazy image menu does not wait for conversion"
  [[ ! -e $lazy_state/priority-failed ]] || fail "lazy image menu reserves CPU and I/O priority for the UI"
  pass "lazy image menu opens with at most $expected_workers workers on $cores cores"

  # This job did not exist in the pool's first batch. A contended refresh must
  # retain it, along with a replacement for an image changed during conversion.
  printf 'new-image' >"$lazy_images/new.png"
  printf 'changed-image-with-new-size' >"$lazy_images/0.png"
  lazy_rows
  (( $(wc -l <<<"$rows") == 41 )) || fail "contended refresh returns the added image"
  for changed in new 0; do
    signature=$(stat -Lc '%s:%Y' "$lazy_images/$changed.png")
    hash=$(printf '%s\t%s' "$lazy_images/$changed.png" "$signature" | md5sum | cut -d ' ' -f 1)
    [[ ! -e $tmp/lazy-cache-$cores/omarchy/image-selector/$hash-srgb.jpg ]] ||
      fail "contended refresh does not start another converter pool"
  done

  changed_thumbnails=()
  for changed in new 0; do
    signature=$(stat -Lc '%s:%Y' "$lazy_images/$changed.png")
    hash=$(printf '%s\t%s' "$lazy_images/$changed.png" "$signature" | md5sum | cut -d ' ' -f 1)
    changed_thumbnails+=("$tmp/lazy-cache-$cores/omarchy/image-selector/$hash-srgb.jpg")
  done

  # The stub logs a conversion before generate_thumbnail moves its output into
  # place, so wait for the thumbnails themselves, not only the count.
  touch "$lazy_state/gate"
  for attempt in {1..500}; do
    read_lazy_counts
    if (( completed == 42 )) && [[ -f ${changed_thumbnails[0]} && -f ${changed_thumbnails[1]} ]]; then
      break
    fi
    sleep 0.02
  done
  read_lazy_counts
  (( completed == 42 && peak == expected_workers )) ||
    fail "lazy image menu completes the queue after its parent and queue path are gone"
  for thumbnail in "${changed_thumbnails[@]}"; do
    [[ -f $thumbnail ]] || fail "lazy image menu retains new and changed jobs while its pool is busy"
  done
  pass "lazy image menu workers finish every queued thumbnail after the caller exits"
done
