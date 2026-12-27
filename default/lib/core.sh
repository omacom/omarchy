# Shared Bash core helpers for Omarchy scripts.
# Source this file; do not execute it directly.

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  printf '%s\n' "default/lib/core.sh is a sourced library; do not execute it directly" >&2
  exit 1
fi

if [[ -n ${_OMARCHY_LIB_CORE_LOADED:-} ]]; then
  return 0
fi
_OMARCHY_LIB_CORE_LOADED=1

_omarchy_log() {
  local level="$1"
  shift
  local prefix="${OMARCHY_LOG_PREFIX:-${0##*/}}"
  [[ -n $prefix ]] || prefix="omarchy"

  printf '[%s] %s: %s\n' "$prefix" "$level" "$*" >&2
}

omarchy_log_info() {
  _omarchy_log "info" "$@"
}

omarchy_log_warn() {
  _omarchy_log "warn" "$@"
}

omarchy_log_error() {
  _omarchy_log "error" "$@"
}

omarchy_log_debug() {
  if [[ ${OMARCHY_DEBUG:-0} == "1" ]]; then
    _omarchy_log "debug" "$@"
  fi
  return 0
}

_omarchy_trap_extract() {
  local line="$1"

  line="${line#trap -- \'}"
  line="${line%\' *}"
  printf '%s' "${line//\'\\\'\'/\'}"
}

# Append a command to one or more signal traps without clobbering existing handlers.
# Usage: omarchy_trap_add <cmd> <signal> [signal...]
omarchy_trap_add() {
  local cmd="${1:-}"
  if [[ -z $cmd ]] || (( $# < 2 )); then
    omarchy_log_error "Usage: omarchy_trap_add <cmd> <signal> [signal...]"
    return 1
  fi
  shift

  local sig existing_line existing combined
  for sig in "$@"; do
    existing_line=$(trap -p "$sig")
    if [[ -n $existing_line ]]; then
      existing=$(_omarchy_trap_extract "$existing_line")
      if [[ -n $existing ]]; then
        combined="${existing}"$'\n'"${cmd}"
      else
        combined="$cmd"
      fi
    else
      combined="$cmd"
    fi
    trap -- "$combined" "$sig"
  done
}

_omarchy_valid_runtime_dir() {
  local dir="${1:-}"
  local mode=""

  [[ -n $dir && -d $dir && ! -L $dir && -O $dir && -w $dir ]] || return 1
  mode=$(stat -c '%a' -- "$dir" 2>/dev/null) || return 1
  [[ $mode == "700" ]]
}

# Create a private temporary directory, preferring a validated 0700
# XDG_RUNTIME_DIR and falling back to TMPDIR (/tmp), and register its cleanup
# on EXIT via omarchy_trap_add.
#
# Pass an output variable name (or read $REPLY after a direct call) rather than
# capturing via $(omarchy_mktemp_dir ...), because command substitution runs in
# a subshell whose EXIT trap fires as soon as the subshell finishes.
# Usage: omarchy_mktemp_dir [prefix] [out_var]
omarchy_mktemp_dir() {
  local prefix="${1:-omarchy}"
  local out_var="${2:-}"
  local base_dir=""
  local dir=""
  local quoted_dir=""

  prefix="${prefix//\//_}"
  [[ -n $prefix ]] || prefix="omarchy"

  if _omarchy_valid_runtime_dir "${XDG_RUNTIME_DIR:-}"; then
    base_dir="$XDG_RUNTIME_DIR"
  else
    base_dir="${TMPDIR:-/tmp}"
  fi

  dir=$(mktemp -d "${base_dir%/}/${prefix}.XXXXXX") || return 1
  if ! chmod 700 -- "$dir"; then
    rm -rf -- "$dir"
    return 1
  fi

  printf -v quoted_dir '%q' "$dir"
  omarchy_trap_add "rm -rf -- $quoted_dir" EXIT

  REPLY="$dir"
  if [[ -n $out_var ]]; then
    local -n _omarchy_mktemp_out="$out_var"
    _omarchy_mktemp_out="$dir"
  else
    printf '%s\n' "$dir"
  fi
}
