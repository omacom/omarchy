#!/bin/bash

# Shared helpers for community pack commands.

PACKS_DIR="$HOME/.config/omarchy/packs"
PACK_STATE_DIR="$HOME/.local/state/omarchy"
PACK_STATE_FILE="$PACK_STATE_DIR/packs.json"
PACK_LOCK_FILE="$PACK_STATE_DIR/.packs.lock"

pack_acquire_lock() {
  if [[ ${OMARCHY_PACK_LOCKED:-0} == "1" ]]; then
    return 0
  fi
  mkdir -p "$PACK_STATE_DIR"
  exec 9>"$PACK_LOCK_FILE"
  flock 9
  export OMARCHY_PACK_LOCKED=1
}

# Run external commands without leaking the pack flock FD 9 or OMARCHY_PACK_LOCKED.
pack_run_external() {
  env -u OMARCHY_PACK_LOCKED "$@" 9>&-
}

pack_valid_id() {
  local value="${1:-}"
  (LC_ALL=C; [[ $value =~ ^[a-z0-9][a-z0-9._-]*$ && $value != *..* ]] && (( ${#value} <= 100 )))
}

pack_current_theme_folder() {
  local name_file="$HOME/.local/state/omarchy/current/theme.name"
  if [[ -f $name_file && ! -L $name_file ]]; then
    local raw=""
    raw=$(tr -d '\r\n' <"$name_file")
    printf '%s' "$raw"
  fi
}

pack_read_state() {
  if [[ ! -e $PACK_STATE_FILE ]]; then
    printf '%s\n' '{"activePack":null,"previousTheme":null,"packs":{}}'
    return 0
  fi
  if ! jq -e '
    type == "object"
    and (.packs | type == "object")
    and (.activePack == null or (.activePack | type == "string"))
    and (.previousTheme == null or (.previousTheme | type == "string"))
  ' "$PACK_STATE_FILE" >/dev/null 2>&1; then
    echo "omarchy-pack: corrupt state file $PACK_STATE_FILE; refusing to overwrite" >&2
    return 1
  fi
  cat "$PACK_STATE_FILE"
}

pack_write_state() {
  local payload="$1"
  if ! jq -e '
    type == "object"
    and (.packs | type == "object")
    and (.activePack == null or (.activePack | type == "string"))
    and (.previousTheme == null or (.previousTheme | type == "string"))
  ' <<<"$payload" >/dev/null 2>&1; then
    echo "omarchy-pack: refusing to write invalid state payload" >&2
    return 1
  fi
  mkdir -p "$PACK_STATE_DIR"
  local tmp=""
  tmp=$(mktemp "$PACK_STATE_DIR/.packs.json.XXXXXX")
  printf '%s\n' "$payload" >"$tmp"
  mv -f "$tmp" "$PACK_STATE_FILE"
}

pack_dir_digest() {
  local dir="$1"
  python3 - "$dir" <<'PY'
import hashlib, os, sys

root = sys.argv[1]
if os.path.islink(root) or not os.path.isdir(root):
    sys.exit(1)

h = hashlib.sha256()
for cur, dirs, files in os.walk(root, followlinks=False):
    dirs.sort()
    files.sort()
    for name in dirs + files:
        full = os.path.join(cur, name)
        if os.path.islink(full):
            sys.exit(1)
    for name in files:
        full = os.path.join(cur, name)
        rel = os.path.relpath(full, root).encode("utf-8")
        h.update(rel + b"\0")
        with open(full, "rb") as handle:
            h.update(handle.read())
        h.update(b"\0")

print(h.hexdigest())
PY
}

pack_symlink_belongs_to_dir() {
  local link_path="$1"
  local pack_dir="$2"
  [[ -L $link_path ]] || return 1
  python3 - "$link_path" "$pack_dir" <<'PY'
import os, sys

link_path, pack_dir = sys.argv[1], sys.argv[2]
raw_target = os.readlink(link_path)
if not os.path.isabs(raw_target):
    raw_target = os.path.join(os.path.dirname(link_path), raw_target)
resolved_target = os.path.realpath(raw_target)
resolved_pack = os.path.realpath(pack_dir)
try:
    rel = os.path.relpath(resolved_target, resolved_pack)
except ValueError:
    sys.exit(1)
if rel == "." or rel.startswith("..") or os.path.isabs(rel):
    sys.exit(1)
sys.exit(0)
PY
}

# True when path is a symlink pointing inside a cloned pack under ~/.config/omarchy/packs/<id>/.
pack_path_is_cloned_pack_member() {
  local path="$1"
  [[ -L $path ]] || return 1
  python3 - "$path" "$PACKS_DIR" <<'PY'
import os, sys

path, packs_root = sys.argv[1], sys.argv[2]
resolved = os.path.realpath(path)
resolved_root = os.path.realpath(packs_root)
try:
    rel = os.path.relpath(resolved, resolved_root)
except ValueError:
    sys.exit(1)
if rel == "." or rel.startswith("..") or os.path.isabs(rel):
    sys.exit(1)
pack_name = rel.split(os.sep, 1)[0]
if not pack_name or pack_name in (".", ".."):
    sys.exit(1)
sys.exit(0 if os.path.exists(os.path.join(resolved_root, pack_name, ".git")) else 1)
PY
}

# Do not pass -q here: omarchy-shell -q exits 0 even when omarchy-shell is stopped.
pack_shell_running() {
  pack_run_external omarchy-shell shell ping >/dev/null 2>&1
}
