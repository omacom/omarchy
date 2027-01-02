#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command flock
require_command setsid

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

require_command magick
require_command vipsthumbnail
mkdir -p "$tmp/ramp"
magick -size 1536x864 gradient:'#101010-#181818' -depth 16 "$tmp/ramp/dark.png"
ramp_row=$(XDG_CACHE_HOME="$tmp/ramp-cache" "$ROOT/bin/omarchy-menu-images" --print-rows "$tmp/ramp")
ramp_thumb=${ramp_row#*$'\t'}
[[ -f $ramp_thumb ]] || fail "image menu creates a dark gradient thumbnail"
# A rounded ramp has constant scanlines. Dithering should leave some
# variation within most rows, even after encoding.
magick "$ramp_thumb" -depth 8 gray:- | python3 -c '
import sys
rows = list(iter(lambda: sys.stdin.buffer.read(1536), b""))
assert len(rows) == 864 and sum(min(row) != max(row) for row in rows) > 432
' || fail "image menu preserves grain in smooth dark gradients"
[[ $(XDG_CACHE_HOME="$tmp/ramp-cache" "$ROOT/shell/plugins/image-picker/list.sh" "$tmp/ramp") == "$ramp_row" ]] ||
  fail "direct picker finds the generated still thumbnail"
pass "image menu preserves grain in smooth dark gradients"

mkdir -p "$tmp/alpha"
magick -size 512x864 xc:none xc:'#ffffff80' xc:white +append "$tmp/alpha/stripes.png"
alpha_row=$(XDG_CACHE_HOME="$tmp/alpha-cache" "$ROOT/bin/omarchy-menu-images" --print-rows "$tmp/alpha")
alpha_thumb=${alpha_row#*$'\t'}
# The Q95 fallback also flattens onto black, hiding a failed dither pass.
(( $(magick identify -format '%Q' "$alpha_thumb") == 100 )) ||
  fail "image menu dithers the transparent preview"
samples=$(magick "$alpha_thumb" -sample '3x1!' -depth 8 gray:- | od -An -tu1)
read -r clear half opaque <<<"$samples"
(( clear < 5 && half > 123 && half < 133 && opaque > 250 )) ||
  fail "image menu flattens transparency onto black"
pass "image menu flattens transparency onto black"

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
# An unsupported file on the second pass must keep its first preview.
ln -s /usr/bin/false "$stub_bin/magick"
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
  mkdir "$cache_dir/$hash.v5.jpg.lock"
  touch -m -d '10 minutes ago' "$cache_dir/$hash.v5.jpg.lock"
  stale_tmp="$cache_dir/$hash.v5.jpg.4242.jpg"
  live_lock="$cache_dir/$hash.v5.jpg.lock"
done
printf 'partial' >"$stale_tmp"

cache_key=v5-$(printf '%s' "$images" | md5sum | cut -d ' ' -f 1)
printf '%s\t%s' "$images/one.png" "$cache_dir/missing.jpg" >"$cache_dir/$cache_key.rows"
printf 'v2\n%s:%s\n' "$images" "$(stat -Lc '%Y' "$images")" >"$cache_dir/$cache_key.signature"
printf 'v1\n%s:%s\n' "$images" "$(stat -Lc '%Y' "$images")" >"$cache_dir/$cache_key.fast-signature"

PATH="$stub_bin:$PATH" XDG_CACHE_HOME="$cache_home" \
  "$ROOT/bin/omarchy-menu-images" --cache-only "$images"

(( $(find "$cache_dir" -maxdepth 1 -name '*.jpg' -type f | wc -l) == 3 )) ||
  fail "image menu recovers thumbnails from stranded locks"
(( $(awk 'END { print NR }' "$cache_dir/$cache_key.rows") == 3 )) ||
  fail "image menu rebuilds every row after cache invalidation"
[[ $(head -n 1 "$cache_dir/$cache_key.signature") == "v5" ]] ||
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

grep -Fxq "$images/one.png"$'\t'"$cache_dir/$hash.v5.jpg" <<<"$rows" ||
  fail "image menu regenerates the thumbnail of an image overwritten in place"
pass "image menu notices an image overwritten in place"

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
  # An old pool still running through an upgrade would encode new jobs at Q82.
  legacy_cache="$tmp/lazy-cache-$cores/omarchy/image-selector"
  mkdir -p "$legacy_cache"
  legacy_key=$(printf '%s' "$lazy_images" | md5sum | cut -d ' ' -f 1)
  exec {legacy_fd}>"$legacy_cache/$legacy_key.rows.thumbnails.lock"
  flock "$legacy_fd"
  for run in 1 2; do
    lazy_rows
    (( $(wc -l <<<"$rows") == 40 )) || fail "lazy image menu returns all rows before conversion"
  done
  for attempt in {1..100}; do
    read_lazy_counts
    (( active == expected_workers )) && break
    sleep 0.02
  done
  exec {legacy_fd}>&-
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
    [[ ! -e $tmp/lazy-cache-$cores/omarchy/image-selector/$hash.v5.jpg ]] ||
      fail "contended refresh does not start another converter pool"
  done

  changed_thumbnails=()
  for changed in new 0; do
    signature=$(stat -Lc '%s:%Y' "$lazy_images/$changed.png")
    hash=$(printf '%s\t%s' "$lazy_images/$changed.png" "$signature" | md5sum | cut -d ' ' -f 1)
    changed_thumbnails+=("$tmp/lazy-cache-$cores/omarchy/image-selector/$hash.v5.jpg")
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
