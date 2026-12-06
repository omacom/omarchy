#!/bin/bash
# Suspend/resume hook for NVT-36536E (spi15.0) / loa-thp.
# Invoked by /usr/lib/systemd/system-sleep/loa-sleep.sh with systemd's pre/post arg.
set -euo pipefail

SWITCH_STATE="/sys/kernel/debug/tp_debug/switch_state"
PHASE="${1:-post}"

case "$PHASE" in
  pre)
    if [[ -w "$SWITCH_STATE" ]]; then
      printf 'tp-suspend-en\n' > "$SWITCH_STATE"
    fi
    ;;
  post)
    exec /usr/lib/loa/thp-wake.sh
    ;;
  *)
    echo "thp-sleep: unknown phase '$PHASE'" >&2
    exit 2
    ;;
esac
