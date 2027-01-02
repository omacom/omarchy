# Host-side helpers. Callers use Bash with set -euo pipefail and a device array.
require_receiver_pin() {
  local pin=$1
  if [[ ! -s $pin ]] || ! (set -o pipefail; "${device[@]}" get file:///var/local/touchdesk/touchpad-receiver.pem | cmp -s - "$pin"); then
    echo 'Cannot verify the paired tablet certificate; no enrollment performed.' >&2
    return 1
  fi
}

# novacom can return zero after a remote error. Forward ordinary output as it
# arrives (tailscale up may print a login URL), but require the final receipt.
device_apply() {
  local marker="TOUCHDESK_DONE_${BASHPID}_${RANDOM}_${RANDOM}"
  {
    cat <<'SH' && cat && printf '\nprintf "\\n%%s\\n" "%s"\n' "$marker"
set -e
job_running() {
  state=$(status "$1") || return 1
  case "$state" in
    "$1 (start) running"|"$1 (start) running,"*|"$1 (start) running "*|"$1 start/running"|"$1 start/running,"*) return 0 ;;
    *) return 1 ;;
  esac
}
SH
  } | "${device[@]}" run file:///bin/sh | (
    seen=0
    while IFS= read -r line; do
      line=${line%$'\r'}
      if [[ $line == "$marker" ]]; then seen=1; else seen=0; printf '%s\n' "$line"; fi
    done
    [[ $seen == 1 && -z $line ]] || { echo 'Tablet command completion not confirmed.' >&2; exit 1; }
  )
}
