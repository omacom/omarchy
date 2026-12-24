# Install hardware packages queued by hardware leaves, then enable any services
# whose unit files were queued alongside them.
rollback_profile_records() {
  local journal="${OMARCHY_PROFILE_RECORD_JOURNAL:-}"
  [[ -n $journal && -s $journal ]] || return 0

  local helpers_dir
  helpers_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
  python3 - "$helpers_dir" "$journal" <<'PY'
import sys

sys.path.insert(0, sys.argv[1])
from chwd_profile_engine.transactions import rollback_record_journal

raise SystemExit(0 if rollback_record_journal(sys.argv[2]) == 0 else 1)
PY
}

clear_profile_record_journal() {
  local journal="${OMARCHY_PROFILE_RECORD_JOURNAL:-}"
  [[ -n $journal && -f $journal ]] || return 0
  : >"$journal"
}

if [[ -n ${OMARCHY_PKG_QUEUE_FILE:-} && -s $OMARCHY_PKG_QUEUE_FILE ]]; then
  if ! OMARCHY_PKG_DEFER=0 omarchy-pkg-add; then
    rollback_profile_records || true
    exit 1
  fi
fi
clear_profile_record_journal

if [[ -n ${OMARCHY_SERVICE_QUEUE_FILE:-} && -s $OMARCHY_SERVICE_QUEUE_FILE ]]; then
  services=()
  declare -A seen_services=()
  while IFS= read -r service; do
    [[ -n $service && -z ${seen_services[$service]+x} ]] || continue
    seen_services[$service]=1
    services+=("$service")
  done <"$OMARCHY_SERVICE_QUEUE_FILE"

  if (( ${#services[@]} > 0 )); then
    if (( EUID == 0 )); then
      systemctl enable "${services[@]}"
    else
      sudo systemctl enable "${services[@]}"
    fi
  fi
  : >"$OMARCHY_SERVICE_QUEUE_FILE"
fi
