#!/bin/bash
# systemd-sleep hook for Xiaomi Pad 9 Pro Max (yingtian) s2idle suspend/resume.
set -u

ACTION="${1:-}"
BL_PATH="/sys/class/backlight/panel0-backlight/brightness"
MAX_PATH="/sys/class/backlight/panel0-backlight/max_brightness"
BL_STATE="/run/loa-sleep-brightness"

case "$ACTION" in
  pre)
    if [[ -r $BL_PATH ]]; then
      cur=$(<"$BL_PATH")
      if [[ $cur =~ ^[0-9]+$ ]] && (( cur > 0 )); then
        printf '%s\n' "$cur" > "$BL_STATE" 2>/dev/null || true
      fi
    fi
    if [[ -x /usr/lib/loa/thp-sleep.sh ]]; then
      /usr/lib/loa/thp-sleep.sh pre || true
    fi
    ;;
  post)
    if [[ -x /usr/lib/loa/thp-sleep.sh ]]; then
      /usr/lib/loa/thp-sleep.sh post || true
    fi
    if [[ -r $BL_STATE && -w $BL_PATH ]]; then
      saved=$(<"$BL_STATE")
      max_v=4095
      [[ -r $MAX_PATH ]] && max_v=$(<"$MAX_PATH")
      if [[ $saved =~ ^[0-9]+$ ]] && (( saved > 0 )); then
        if (( saved >= max_v )); then
          nudge=$((saved - 1))
        else
          nudge=$((saved + 1))
        fi
        printf '%s\n' "$nudge" > "$BL_PATH" 2>/dev/null || true
        printf '%s\n' "$saved" > "$BL_PATH" 2>/dev/null || true
      fi
    fi
    rm -f "$BL_STATE"
    if [[ -x /usr/lib/loa/power-profile.sh ]]; then
      /usr/lib/loa/power-profile.sh apply || true
    fi
    ;;
esac

exit 0
