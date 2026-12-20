#!/bin/bash

# Prepares the clipboard history before the shell loads it.
#
#   init.sh <history-file> <image-dir> <sweep-script> [<other-history-file> <other-image-dir>]
#
# The history file is made private (0600); a symlink in its place is removed, not
# followed. Watchers left by a previous shell are reaped. The other location is
# where the history is kept in the other mode (disk or memory): a history found
# there moves here with its images, and nothing of it stays behind, so switching
# modes carries the history over and leaves no copy in the place given up. A
# move that cannot finish (a full disk or tmpfs) leaves the source as it was and
# exits 3. An empty <history-file> means there is no place to keep a history
# (memory with no runtime directory): like a move that cannot be made, the other
# location stays as it was.

set -o pipefail
umask 077

file=${1:-}
dir=${2:-}
sweep=${3:-}
other_file=${4:-}
other_dir=${5:-}

# The other location is never this one: moving a history onto itself and then
# clearing its old place would delete it.
if [[ $other_file == "$file" || $other_dir == "$dir" ]]; then
  other_file=""
  other_dir=""
fi

pkill -f 'wl-paste .*--watch .*/shell/plugins/clipboard/capture\.sh' || true

# Copies the other location's images here and lists "path<TAB>inode" for each in
# $listing, since a copy across filesystems changes the inode the prune check
# relies on. Globals, not output: the caller removes $copied when anything fails.
# The source is removed only once everything is here, so a full disk or tmpfs
# never loses the history: a failed copy removes what it made here and fails.
copied=()
listing=""
copy_other_images() {
  local image name
  [[ -d $other_dir && ! -L $other_dir ]] || return 0
  mkdir -p -- "$dir" || return 1
  for image in "$other_dir"/* "$other_dir"/.gen; do
    [[ -f $image && ! -L $image ]] || continue
    name=${image##*/}
    # Listed before the copy: one that runs out of room leaves part of a file.
    copied+=("$dir/$name")
    cp -- "$image" "$dir/$name" || return 1
    [[ $name == .gen ]] || listing+="$dir/$name"$'\t'"$(stat -c %i -- "$dir/$name")"$'\n'
  done
}

# The history is written beside its final name (jq and cp both fail on a full
# disk) and then renamed over it; one that does not parse is copied as it is.
copy_other_history() {
  local inodes
  mkdir -p -- "$(dirname -- "$file")" || return 1
  copy_other_images || return 1
  inodes=$(printf '%s' "$listing" | jq -Rn '[inputs | split("\t") | {(.[0]): .[1]}] | add // {}') || inodes='{}'
  if jq empty "$other_file" 2>/dev/null; then
    jq --arg from "$other_dir/" --arg to "$dir/" --argjson inodes "$inodes" '
        if type == "array" then
          map(if type == "object" and .type == "image" and (.path | type == "string") and (.path | startswith($from))
              then .path = $to + (.path | ltrimstr($from)) | .inode = ($inodes[.path] // .inode)
              else . end)
        else . end
      ' "$other_file" >"$file.init-tmp" 2>/dev/null || return 1
  else
    cp -- "$other_file" "$file.init-tmp" 2>/dev/null || return 1
  fi
  if [[ -L $file ]]; then rm -f -- "$file"; fi
  mv -f -- "$file.init-tmp" "$file"
}

# Whatever of the history is left at the other location: the file, its images,
# and text opened from it, which the open helper writes beside the images.
clear_other_location() {
  local opened
  [[ -n $other_file ]] && rm -f -- "$other_file"
  if [[ -n $other_dir ]]; then
    opened="$(dirname -- "$other_dir")/clipboard-open"
    if [[ -d $opened && ! -L $opened ]]; then
      rm -f -- "$opened"/clipboard.*.txt
      rmdir -- "$opened" 2>/dev/null || true
    fi
  fi
  if [[ -n $other_dir && -d $other_dir && ! -L $other_dir ]]; then
    find "$other_dir" -maxdepth 1 \( -type f -o -type l \) -delete 2>/dev/null || true
    rmdir -- "$other_dir" 2>/dev/null || true
  fi
}

if [[ -n $file && -n $other_file && -f $other_file && ! -L $other_file ]]; then
  if ! copy_other_history; then
    [[ -d $file.init-tmp ]] || rm -f -- "$file.init-tmp"
    rm -f -- "${copied[@]}"
    echo "init.sh: could not move the clipboard history from $other_file to $file; it was left where it was" >&2
    exit 3
  fi
fi
[[ -n $file ]] || exit 0
clear_other_location

mkdir -p -- "$(dirname -- "$file")" || true
if [[ -L $file ]]; then rm -f -- "$file"; fi
had_history=0
if [[ -f $file ]]; then
  chmod 600 -- "$file"
  had_history=1
elif [[ ! -e $file ]]; then
  printf '[]\n' >"$file"
fi
if (( had_history )) && [[ -d $dir ]]; then "$sweep" "$file" "$dir" || true; fi
