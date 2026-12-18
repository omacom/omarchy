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
  mkdir "$cache_dir/$hash.jpg.lock"
  touch -m -d '10 minutes ago' "$cache_dir/$hash.jpg.lock"
  stale_tmp="$cache_dir/$hash.jpg.4242.jpg"
  live_lock="$cache_dir/$hash.jpg.lock"
done
printf 'partial' >"$stale_tmp"

cache_key=$(printf '%s' "$images" | md5sum | cut -d ' ' -f 1)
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

grep -Fxq "$images/one.png"$'\t'"$cache_dir/$hash.jpg" <<<"$rows" ||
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
    [[ ! -e $tmp/lazy-cache-$cores/omarchy/image-selector/$hash.jpg ]] ||
      fail "contended refresh does not start another converter pool"
  done

  changed_thumbnails=()
  for changed in new 0; do
    signature=$(stat -Lc '%s:%Y' "$lazy_images/$changed.png")
    hash=$(printf '%s\t%s' "$lazy_images/$changed.png" "$signature" | md5sum | cut -d ' ' -f 1)
    changed_thumbnails+=("$tmp/lazy-cache-$cores/omarchy/image-selector/$hash.jpg")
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

# Use a separate scratch tree for transport stubs and their cleanup.
(
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/runtime" "$tmp/cache/omarchy/image-selector" "$tmp/images with spaces" "$tmp/second directory"
images="$tmp/images with spaces"
second="$tmp/second directory"
selected="$images/selected wallpaper.png"
printf 'image' >"$selected"

cat >"$tmp/bin/omarchy-shell" <<'STUB'
#!/bin/bash
set -euo pipefail
printf '%s\0' "$@" >"$TRANSPORT_LOG.args"
case $2 in
  openFile|preloadFile)
    [[ $(stat -c '%a' "$3") == "600" ]] || exit 41
    printf '%s' "$3" >"$TRANSPORT_LOG.path"
    cp "$3" "$TRANSPORT_LOG.rows"
    if [[ $2 == "openFile" ]]; then selection_file=$5; done_file=$6; fi
    ;;
  open)
    printf '%s' "$4" | base64 -d >"$TRANSPORT_LOG.rows"
    selection_file=$6
    done_file=$7
    ;;
  preload)
    printf '%s' "$3" | base64 -d >"$TRANSPORT_LOG.rows"
    ;;
esac
if [[ ${TRANSPORT_FAIL:-false} == "true" ]]; then exit 42; fi
if [[ ${TRANSPORT_REFUSE:-false} == "true" ]]; then echo unreadable; exit 0; fi
if [[ $2 == "open" || $2 == "openFile" ]]; then
  if [[ ${TRANSPORT_CANCEL:-false} != "true" ]]; then
    printf '%s\n' "$TRANSPORT_SELECTED" >"$selection_file"
  fi
  if [[ ${TRANSPORT_WAIT:-false} != "true" ]]; then : >"$done_file"; fi
fi
printf 'ok\n'
STUB
chmod +x "$tmp/bin/omarchy-shell"
base64_binary=$(command -v base64)
cat >"$tmp/bin/base64" <<'STUB'
#!/bin/bash
if [[ $1 == "-w" ]]; then printf 'encode\n' >>"$TRANSPORT_LOG.encodings"; fi
exec "$TRANSPORT_BASE64" "$@"
STUB
chmod +x "$tmp/bin/base64"
export TRANSPORT_BASE64="$base64_binary"

cache_dir="$tmp/cache/omarchy/image-selector"
key=$(printf '%s\n%s' "$images" "$second" | md5sum | cut -d ' ' -f 1)
{
  printf 'v4\n'
  for dir in "$images" "$second"; do
    printf '%s\n%s\n' "$dir" "$(find -L "$dir" -maxdepth 1 -type f -printf '%f:%s:%T@\n')"
  done
} >"$cache_dir/$key.fast-signature"
rows_file="$cache_dir/$key.rows"
printf '%s\t%s\n' "$selected" "$tmp/cache/selected preview.jpg" >"$rows_file"
for (( i = 0; i < 1500; i++ )); do
  printf '%s/wallpaper-壁紙-%04d.mp4\t%s/preview-%04d.jpg\n' "$second" "$i" "$tmp/cache" "$i" >>"$rows_file"
done
(( $(base64 -w 0 "$rows_file" | wc -c) > 131072 )) || fail "transport fixture exceeds the single-argument limit"

run_menu() {
  env PATH="$tmp/bin:$PATH" XDG_CACHE_HOME="$tmp/cache" XDG_RUNTIME_DIR="$tmp/runtime" \
    TRANSPORT_LOG="$tmp/request" TRANSPORT_SELECTED="$selected" "$@" \
    "$ROOT/bin/omarchy-menu-images" --selected "$selected" --show-labels --filterable "$images" "$second"
}

printf '%s' "$(<"$rows_file")" >"$tmp/expected.rows"
run_menu >"$tmp/output"
cmp -s "$tmp/expected.rows" "$tmp/request.rows" || fail "large image menu preserves all image and thumbnail rows"
[[ $(<"$tmp/output") == "$selected" ]] || fail "large image menu returns the selected original path"
mapfile -d '' -t args <"$tmp/request.args"
[[ ${args[1]} == "openFile" && ${args[3]} == "$selected" && ${args[6]} == "true" && ${args[7]} == "true" ]] || fail "large image menu preserves selection and display flags"
[[ ! -e $(<"$tmp/request.path") ]] || fail "large image menu removes its rows file after selection"
[[ ! -e $tmp/request.encodings ]] || fail "large image menu does not base64-encode file-backed rows"
pass "large image menu transports every row without oversized argv and cleans up after selection"

# Preloads return immediately: the receiver must consume the file before its
# reply, rather than storing a path to read after the caller has removed it.
env PATH="$tmp/bin:$PATH" XDG_CACHE_HOME="$tmp/cache" XDG_RUNTIME_DIR="$tmp/runtime" \
  TRANSPORT_LOG="$tmp/request" TRANSPORT_SELECTED="$selected" \
  "$ROOT/bin/omarchy-menu-images" --preload "$images" "$second"
mapfile -d '' -t args <"$tmp/request.args"
[[ ${args[1]} == "preloadFile" ]] || fail "large preloads use file transport"
cmp -s "$tmp/expected.rows" "$tmp/request.rows" || fail "large preloads deliver all rows"
[[ ! -e $(<"$tmp/request.path") ]] || fail "large preloads remove their rows file"
pass "large image menu preloads consume all rows before caller cleanup"

run_menu TRANSPORT_CANCEL=true >"$tmp/output"
[[ ! -s $tmp/output && ! -e $(<"$tmp/request.path") ]] || fail "cancelled image menu cleans up without a selection"
pass "large image menu cleans up after cancellation"

for mode in TRANSPORT_FAIL TRANSPORT_REFUSE; do
  if run_menu "$mode=true" >"$tmp/output" 2>"$tmp/error"; then
    fail "large image menu rejects failed or refused IPC"
  fi
  [[ ! -e $(<"$tmp/request.path") ]] || fail "failed image menu removes its rows file"
  rg -q 'Image selector failed to accept request' "$tmp/error" || fail "failed image menu reports refusal"
done
pass "large image menu cleans up after failed and refused IPC"

rm "$tmp/request.path"
env PATH="$tmp/bin:$PATH" XDG_CACHE_HOME="$tmp/cache" XDG_RUNTIME_DIR="$tmp/runtime" \
  TRANSPORT_LOG="$tmp/request" TRANSPORT_SELECTED="$selected" TRANSPORT_WAIT=true \
  "$ROOT/bin/omarchy-menu-images" "$images" "$second" >"$tmp/output" 2>"$tmp/error" &
menu_pid=$!
for attempt in {1..200}; do
  [[ -f $tmp/request.path ]] && break
  sleep 0.01
done
[[ -f $tmp/request.path ]] || { kill "$menu_pid"; wait "$menu_pid" || true; fail "interrupted menu starts its file request"; }
kill -TERM "$menu_pid"
status=0
wait "$menu_pid" || status=$?
[[ $status == "143" && ! -e $(<"$tmp/request.path") ]] || fail "interrupted image menu removes its rows file"
pass "large image menu removes its rows file when interrupted"

head -n 1 "$rows_file" >"$tmp/small.rows"
mv "$tmp/small.rows" "$rows_file"
run_menu >"$tmp/output"
mapfile -d '' -t args <"$tmp/request.args"
[[ ${args[1]} == "open" ]] || fail "small image menu retains existing IPC"
# Command substitution strips the rows' trailing newline in both transports.
[[ $(<"$rows_file") == $(<"$tmp/request.rows") && $(<"$tmp/output") == "$selected" ]] || fail "small image menu retains rows and selection"
[[ $(<"$tmp/request.encodings") == "encode" ]] || fail "small image menu encodes rows exactly once"
pass "small image menu preserves existing base64 IPC"

env PATH="$tmp/bin:$PATH" XDG_CACHE_HOME="$tmp/cache" XDG_RUNTIME_DIR="$tmp/runtime" \
  TRANSPORT_LOG="$tmp/request" TRANSPORT_SELECTED="$selected" \
  "$ROOT/bin/omarchy-menu-images" --preload --selected "$selected" --show-labels --filterable "$images" "$second"
mapfile -d '' -t args <"$tmp/request.args"
[[ ${args[1]} == "preload" && ${args[3]} == "$selected" && ${args[4]} == "true" && ${args[5]} == "true" ]] || fail "small preload preserves the base64 interface and flags"
[[ $(<"$rows_file") == $(<"$tmp/request.rows") ]] || fail "small preload delivers the original rows"
pass "small image menu preserves existing base64 preloads"

# Multibyte rows can exceed the transport budget despite having fewer than
# 72 KiB characters. Measure raw bytes, so these cannot slip into base64 IPC.
python - "$rows_file" <<'PYTHON'
import sys
from pathlib import Path
Path(sys.argv[1]).write_text('壁' * (72 * 1024 // 3 + 1))
PYTHON
rm "$tmp/request.encodings"
run_menu >"$tmp/output"
mapfile -d '' -t args <"$tmp/request.args"
[[ ${args[1]} == "openFile" && ! -e $tmp/request.encodings ]] || fail "Unicode image rows use the byte budget"
pass "image menu chooses file transport by byte size rather than character count"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const context = { shell: {}, JSON }
for (const name of ['readImageRowsFile', 'openImagePickerRows', 'openFile', 'preloadFile']) {
  const indent = ['openFile', 'preloadFile'].includes(name) ? '    ' : '  '
  const match = qml.match(new RegExp(`function ${name}\\([\\s\\S]*?\\n${indent}\\}`))
  assert(match, `image transport exposes ${name}`)
  const source = match[0].replace(/: string/g, '')
  vm.runInNewContext(`${source}; this.${name} = ${name}`, context)
  context.shell[name] = context[name]
}
assert(/id: imageRowsFileComponent\s*FileView \{\s*blockLoading: true/.test(qml), 'image rows reader blocks until the file is consumed')
let reads = 0
let waits = 0
let destroyed = 0
let contents = 'original\tthumbnail'
let loaded = true
context.imageRowsFileComponent = {
  createObject(parent, args) {
    assertEqual(args.path, '/private/rows', 'image rows reader uses the supplied path')
    return { waitForJob() { waits++ }, text() { assertEqual(waits, reads + 1, 'rows reader waits before reading'); reads++; return contents }, get loaded() { return loaded }, destroy() { destroyed++ } }
  }
}
let payloads = []
context.shell.summon = (id, payload) => {
  assertEqual(destroyed, reads, 'rows are consumed and the reader is released before summon')
  payloads.push(JSON.parse(payload))
  return true
}
assertEqual(context.openFile('/private/rows', 'original', '/selection', '/done', 'true', 'true'), 'ok', 'file request opens the picker')
contents = 'changed\tnew-thumbnail'
assertEqual(context.openFile('/private/rows', 'changed', '/selection', '/done', 'false', 'false'), 'ok', 'repeated file request opens the picker')
assertEqual(payloads[0].imageRows, 'original\tthumbnail', 'queued open owns the original rows after the file changes')
assertEqual(payloads[1].imageRows, contents, 'repeated path reads new rows instead of a stale cache')
assertEqual(payloads[0].selectedImage, 'original', 'file request retains selected image')
assertEqual(payloads[0].doneFile, '/done', 'file request retains completion file')
assertEqual(payloads[0].showLabels, 'true', 'file request retains labels')
let preloaded = []
context.shell.imagePickerItem = () => ({ preloadRows(...args) { preloaded.push(args) } })
assertEqual(context.preloadFile('/private/rows', 'changed', 'true', 'false'), 'ok', 'file preload reads rows before returning')
assertDeepEqual(preloaded[0], [contents, 'changed', 'true', 'false'], 'file preload preserves rows and flags')
loaded = false
assertEqual(context.openFile('/private/rows', '', '', '', '', ''), 'unreadable', 'failed file read refuses opening')
assertEqual(context.preloadFile('/private/rows', '', '', ''), 'unreadable', 'failed file read refuses preloading')
assertEqual(payloads.length, 2, 'failed read cannot summon a stale request')
assertEqual(preloaded.length, 1, 'failed read cannot preload stale rows')
assertEqual(reads, destroyed, 'every rows reader is released')
JS

# Exercise the production reader with Quickshell's real FileView offscreen.
# The small Node harness above deliberately isolates dispatch from file I/O.
if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell unavailable; skipping real image rows FileView loading"
  exit 0
fi
mkdir -p "$tmp/qml" "$tmp/qml-runtime"
chmod 700 "$tmp/qml-runtime"
ROOT="$ROOT" TRANSPORT_FIXTURE="$tmp/qml" node <<'JS'
const fs = require('fs')
const path = require('path')
const source = fs.readFileSync(path.join(process.env.ROOT, 'shell/shell.qml'), 'utf8')
const fixture = process.env.TRANSPORT_FIXTURE
const component = source.match(/  Component \{\n    id: imageRowsFileComponent[\s\S]*?\n  \}/)[0]
const functions = ['readImageRowsFile', 'openImagePickerRows', 'openFile', 'preloadFile'].map(name => {
  const indent = ['openFile', 'preloadFile'].includes(name) ? '    ' : '  '
  return source.match(new RegExp(`function ${name}\\([\\s\\S]*?\\n${indent}\\}`))[0]
}).join('\n')
const rows = Array.from({ length: 10000 }, (_, i) => `/wallpapers/壁紙 ${i}.webp\t/cache/preview ${i}.jpg`).join('\n')
fs.writeFileSync(path.join(fixture, 'rows'), rows)
fs.writeFileSync(path.join(fixture, 'empty'), '')
fs.writeFileSync(path.join(fixture, 'shell.qml'), `
import QtQuick
import Quickshell
import Quickshell.Io
ShellRoot {
  id: shell
  property string rowsPath: ${JSON.stringify(path.join(fixture, 'rows'))}
  property string expected: ${JSON.stringify(rows)}
  property string emptyPath: ${JSON.stringify(path.join(fixture, 'empty'))}
  property string missingPath: ${JSON.stringify(path.join(fixture, 'missing'))}
  property string received: ""
  ${component}
  ${functions}
  function summon(id, payload) {
    received = JSON.parse(payload).imageRows
    return true
  }
  function imagePickerItem() {
    return { preloadRows: function(rows) { shell.received = rows } }
  }
  FileView { id: writer; path: shell.rowsPath; blockWrites: true; printErrors: false }
  function check(condition, message) {
    if (!condition) throw new Error(message)
  }
  Component.onCompleted: {
    for (var i = 0; i < 20; i++) {
      check(openFile(rowsPath, "", "", "", "false", "false") === "ok", "cold file open failed")
      check(received === expected, "cold file open lost rows")
      check(preloadFile(rowsPath, "", "false", "false") === "ok", "cold preload failed")
      check(received === expected, "cold preload lost rows")
    }
    writer.setText("replacement\\tnew thumbnail")
    check(readImageRowsFile(rowsPath) === "replacement\\tnew thumbnail", "same path reused stale rows")
    check(readImageRowsFile(emptyPath) === "", "empty file treated as unreadable")
    check(readImageRowsFile(missingPath) === null, "missing file treated as readable")
    check(openFile(missingPath, "", "", "", "false", "false") === "unreadable", "missing file summoned picker")
    check(preloadFile(missingPath, "", "false", "false") === "unreadable", "missing file preloaded picker")
    console.log("IMAGE_ROWS_FILEVIEW_PASS")
    Qt.callLater(function() { Qt.quit() })
  }
}
`)
JS
if ! QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software QT_QPA_PLATFORMTHEME= QT_STYLE_OVERRIDE= \
  XDG_RUNTIME_DIR="$tmp/qml-runtime" timeout 15 quickshell -p "$tmp/qml" --no-color >"$tmp/qml.log" 2>&1; then
  cat "$tmp/qml.log" >&2
  fail "image rows FileView fixture exits cleanly"
fi
rg -q 'IMAGE_ROWS_FILEVIEW_PASS' "$tmp/qml.log" || { cat "$tmp/qml.log" >&2; fail "real image rows FileView loads complete rows"; }
pass "real FileView loads cold open/preload rows and handles rewritten, empty and missing files"
)
