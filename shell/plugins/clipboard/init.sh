#!/bin/bash

# Prepares the clipboard history before the shell loads it.
#
#   init.sh <history-file> <image-dir> <sweep-script> [<other-history-file> <other-image-dir>]
#
# The history file is made private (0600); a symlink in its place is removed, not
# followed. Watchers left by a previous shell are reaped. The other location is
# where the history is kept in the other mode (disk or memory): a history found
# there moves here with its images, and nothing of it stays behind, so switching
# modes carries the history over and leaves no copy in the place given up. An
# empty <history-file> means no history is kept: the other location is only
# cleared.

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

# Moves the other location's images here and prints "path<TAB>inode" for each,
# since a move across filesystems changes the inode the prune check relies on.
move_other_images() {
  local image name
  [[ -d $other_dir && ! -L $other_dir ]] || return 0
  for image in "$other_dir"/* "$other_dir"/.gen; do
    [[ -f $image && ! -L $image ]] || continue
    name=${image##*/}
    mv -f -- "$image" "$dir/$name" || continue
    [[ $name == .gen ]] || printf '%s\t%s\n' "$dir/$name" "$(stat -c %i -- "$dir/$name")"
  done
}

move_other_history() {
  local inodes
  mkdir -p -- "$(dirname -- "$file")" "$dir" || return
  if [[ -L $file ]]; then rm -f -- "$file"; fi
  inodes=$(move_other_images | jq -Rn '[inputs | split("\t") | {(.[0]): .[1]}] | add // {}') || inodes='{}'
  if jq --arg from "$other_dir/" --arg to "$dir/" --argjson inodes "$inodes" '
      if type == "array" then
        map(if type == "object" and .type == "image" and (.path | type == "string") and (.path | startswith($from))
            then .path = $to + (.path | ltrimstr($from)) | .inode = ($inodes[.path] // .inode)
            else . end)
      else . end
    ' "$other_file" >"$file.init-tmp" 2>/dev/null; then
    mv -f -- "$file.init-tmp" "$file"
  else
    rm -f -- "$file.init-tmp"
    mv -f -- "$other_file" "$file"
  fi
}

# Whatever of the history is left at the other location: the file, its images,
# and text opened from it.
clear_other_location() {
  local opened
  if [[ -n $other_file ]]; then
    rm -f -- "$other_file"
    opened="$(dirname -- "$other_file")/clipboard-open"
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
  move_other_history
fi
clear_other_location

[[ -n $file ]] || exit 0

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
