#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
init_file="$repo_root/default/bash/init"

# Extract _omarchy_wrap_blesh_modify_other_keys without running the full init.
extract_wrapper() {
  awk '
    /^_omarchy_wrap_blesh_modify_other_keys\(\)/ { flag=1 }
    flag { print }
    flag && /^\}$/ { exit }
  ' "$init_file"
}

wrapper_code="$(extract_wrapper)"
if [[ -z $wrapper_code ]]; then
  echo "FAIL: _omarchy_wrap_blesh_modify_other_keys not found in default/bash/init" >&2
  exit 1
fi

# 1. No-op when ble.sh is not loaded.
bash -c "
  set -euo pipefail
  $wrapper_code
  _omarchy_wrap_blesh_modify_other_keys
  ! declare -F ble/term/modifyOtherKeys/leave >/dev/null
"

# 2. Resets modifyOtherKeys to 1 on foot DA2 (1;012800;0) when auto.
out="$(bash -c "
  set -euo pipefail
  updated=''
  orig_called=0
  ble/term/modifyOtherKeys/.update() { updated=\"\$1\"; }
  ble/term/modifyOtherKeys/leave() { orig_called=1; }
  bleopt_term_modifyOtherKeys_external=auto
  _ble_term_DA2R='1;012800;0'
  $wrapper_code
  _omarchy_wrap_blesh_modify_other_keys
  ble/term/modifyOtherKeys/leave
  printf '%s:%s' \"\$updated\" \"\$orig_called\"
")"
if [[ $out != "1:0" ]]; then
  echo "FAIL: expected foot auto reset to give 1:0, got $out" >&2
  exit 1
fi

# 3. Delegates to original leave for non-foot terminals.
out="$(bash -c "
  set -euo pipefail
  updated=''
  orig_called=0
  ble/term/modifyOtherKeys/.update() { updated=\"\$1\"; }
  ble/term/modifyOtherKeys/leave() { orig_called=1; }
  bleopt_term_modifyOtherKeys_external=auto
  _ble_term_DA2R='64;2500;0'
  $wrapper_code
  _omarchy_wrap_blesh_modify_other_keys
  ble/term/modifyOtherKeys/leave
  printf '%s:%s' \"\$updated\" \"\$orig_called\"
")"
if [[ $out != ":1" ]]; then
  echo "FAIL: expected non-foot terminal to call orig (:1), got $out" >&2
  exit 1
fi

# 4. Respects explicit bleopt_term_modifyOtherKeys_external values.
out="$(bash -c "
  set -euo pipefail
  updated=''
  orig_called=0
  ble/term/modifyOtherKeys/.update() { updated=\"\$1\"; }
  ble/term/modifyOtherKeys/leave() { orig_called=1; }
  bleopt_term_modifyOtherKeys_external=2
  _ble_term_DA2R='1;012800;0'
  $wrapper_code
  _omarchy_wrap_blesh_modify_other_keys
  ble/term/modifyOtherKeys/leave
  printf '%s:%s' \"\$updated\" \"\$orig_called\"
")"
if [[ $out != ":1" ]]; then
  echo "FAIL: expected explicit bleopt value to call orig (:1), got $out" >&2
  exit 1
fi

# 5. Idempotent when invoked more than once.
out="$(bash -c "
  set -euo pipefail
  updated=''
  orig_called=0
  ble/term/modifyOtherKeys/.update() { updated=\"\$1\"; }
  ble/term/modifyOtherKeys/leave() { orig_called=1; }
  bleopt_term_modifyOtherKeys_external=auto
  _ble_term_DA2R='1;012800;0'
  $wrapper_code
  _omarchy_wrap_blesh_modify_other_keys
  _omarchy_wrap_blesh_modify_other_keys
  ble/term/modifyOtherKeys/leave
  printf '%s:%s' \"\$updated\" \"\$orig_called\"
")"
if [[ $out != "1:0" ]]; then
  echo "FAIL: expected repeated wrap to give 1:0, got $out" >&2
  exit 1
fi

echo "PASS: blesh modifyOtherKeys wrapper tests passed"
