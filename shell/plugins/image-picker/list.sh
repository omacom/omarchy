#!/bin/bash

image_dirs=${1:-}
cache_dir=${XDG_CACHE_HOME:-$HOME/.cache}/omarchy/image-selector
index_file="$cache_dir/index.tsv"
pending_raster_file=$(mktemp)
resolved_file=$(mktemp)

mkdir -p "$cache_dir"
trap 'rm -f "$pending_raster_file" "$resolved_file"' EXIT

drain_pending_raster_thumbnails() {
  local raster_jobs

  [[ -s $pending_raster_file ]] || return 0

  raster_jobs=$(( $(nproc) / 4 ))
  (( raster_jobs > 0 )) || raster_jobs=1
  source "$OMARCHY_PATH/shell/plugins/image-picker/thumbnail.sh"
  export -f generate_thumbnail is_video_path render_svg_thumbnail
  xargs -a "$pending_raster_file" -0 -n 2 -P "$raster_jobs" \
    bash -c 'generate_thumbnail "$1" "$2"' _ >/dev/null 2>&1 || true
}

# Resolve signatures, index lookups, and thumbnail hashes in one pass instead
# of forking stat/awk/md5sum per file, and only compute legacy content hashes
# when cache_dir actually holds unmatched .jpg thumbnails.
{
  while IFS= read -r dir; do
    [[ -n $dir && -d $dir ]] || continue
    find -L "$dir" -maxdepth 1 -type f -readable \
      ! -name '*@*' \
      \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.gif' -o -iname '*.bmp' -o -iname '*.webp' -o -iname '*.svg' \
         -o -iname '*.mp4' -o -iname '*.m4v' -o -iname '*.mov' -o -iname '*.webm' -o -iname '*.mkv' -o -iname '*.avi' \) \
      -print0 2>/dev/null
  done <<<"$image_dirs" | sort -z
} | python3 -c '
import hashlib
import os
import sys

cache_dir, index_file, pending_path, resolved_path = sys.argv[1:5]
RASTER_REQUIRED = (".mp4", ".m4v", ".mov", ".webm", ".mkv", ".avi", ".svg")

indexed = {}
try:
  with open(index_file, "r", encoding="utf-8", errors="surrogateescape") as f:
    for line in f:
      parts = line.rstrip("\n").split("\t")
      if len(parts) >= 3 and parts[2]:
        indexed.setdefault((parts[0], parts[1]), parts[2])
except OSError:
  pass

cached_jpgs = set()
failed_markers = set()
try:
  with os.scandir(cache_dir) as it:
    for entry in it:
      if not entry.is_file():
        continue
      name = entry.name
      if name.endswith(".jpg"):
        cached_jpgs.add(name)
      elif name.endswith(".jpg.failed"):
        failed_markers.add(name)
except OSError:
  pass

raw_paths = sys.stdin.buffer.read().split(b"\0")
entries = []
matched_jpgs = set()
svg_digests = {}

for raw in raw_paths:
  if not raw:
    continue
  image = os.fsdecode(raw)
  try:
    st = os.stat(image)
  except OSError:
    continue
  sig = f"{st.st_size}:{int(st.st_mtime)}"
  if image.lower().endswith(".svg"):
    import subprocess
    original = os.path.realpath(image)
    directory = os.path.dirname(original)
    if directory not in svg_digests:
      helper = os.path.join(os.environ["OMARCHY_PATH"], "default/bash/svg-assets")
      try:
        svg_digests[directory] = subprocess.check_output(["bash", helper, directory], text=True).strip()
      except subprocess.CalledProcessError:
        svg_digests[directory] = None
    if not svg_digests[directory]:
      continue
    sig += ":" + svg_digests[directory] + ":" + os.path.basename(original)
  h = indexed.get((image, sig))
  if not h:
    h = hashlib.md5(f"{image}\t{sig}".encode("utf-8", "surrogateescape")).hexdigest()
  jpg_name = f"{h}.jpg"
  if jpg_name in cached_jpgs:
    matched_jpgs.add(jpg_name)
  needs_raster = image.lower().endswith(RASTER_REQUIRED)
  entries.append((image, needs_raster, os.path.join(cache_dir, jpg_name), jpg_name))

has_legacy_candidates = bool(cached_jpgs - matched_jpgs)
pending = []
resolved = []

for image, needs_raster, thumbnail, jpg_name in entries:
  if needs_raster:
    if jpg_name in cached_jpgs:
      resolved.append((image, True, thumbnail))
    elif f"{jpg_name}.failed" not in failed_markers:
      pending.append((image, thumbnail))
      resolved.append((image, True, thumbnail))
  else:
    if jpg_name in cached_jpgs:
      resolved.append((image, False, thumbnail))
    else:
      chosen = image
      if has_legacy_candidates:
        try:
          with open(image, "rb") as f:
            legacy_name = hashlib.file_digest(f, "md5").hexdigest() + ".jpg"
          if legacy_name in cached_jpgs:
            chosen = os.path.join(cache_dir, legacy_name)
        except OSError:
          pass
      resolved.append((image, False, chosen))

if pending:
  with open(pending_path, "wb") as pf:
    for image, thumbnail in pending:
      pf.write(os.fsencode(image) + b"\0" + os.fsencode(thumbnail) + b"\0")
  with open(resolved_path, "wb") as rf:
    for image, needs_raster, thumbnail in resolved:
      rf.write(
        os.fsencode(image) + b"\0"
        + (b"1" if needs_raster else b"0") + b"\0"
        + os.fsencode(thumbnail) + b"\0"
      )
else:
  out = sys.stdout.buffer
  for image, _, thumbnail in resolved:
    out.write(os.fsencode(image) + b"\t" + os.fsencode(thumbnail) + b"\n")
' "$cache_dir" "$index_file" "$pending_raster_file" "$resolved_file"

if [[ -s $pending_raster_file ]]; then
  drain_pending_raster_thumbnails
  while IFS= read -r -d '' image && IFS= read -r -d '' needs_raster && IFS= read -r -d '' thumbnail; do
    if [[ $needs_raster == "0" || -f $thumbnail ]]; then
      printf '%s\t%s\n' "$image" "$thumbnail"
    fi
  done <"$resolved_file"
fi
