#!/bin/bash

wifi_load_driver() {
  local driver=$1

  if ! modprobe -- "$driver"; then
    # Give a just-torn-down PCI device a moment to accept firmware again.
    sleep 1
    if ! modprobe -- "$driver"; then
      echo "omarchy-restart-wifi: $driver left unloaded; run: sudo modprobe -- $driver" >&2
      return 69
    fi
  fi
}

wifi_restore_on_interrupt() {
  trap - HUP INT TERM
  echo "omarchy-restart-wifi: interrupted during reload; restoring $1" >&2
  wifi_load_driver "$1" || exit 69
  exit 1
}

# Shared restart implementation. The privileged entry point supplies the fixed
# sysfs root; unprivileged tests source this with a fixture tree and stub tools.
wifi_restart() {
  local target="" iface driver seen=" " reload_failed=0 nm_failed=0 other state
  local -a unload=()
  if (( $# != 0 )); then
    (( $# == 2 )) && [[ $1 == "--interface" && $2 =~ ^[A-Za-z0-9_][A-Za-z0-9_.-]{0,14}$ ]] || return 64
    target=$2
    iface="$NET_ROOT/$target"
    [[ -d $iface/wireless || -d $iface/phy80211 ]] || return 1
    [[ -L $iface/device/driver ]] || return 1
    for state in "$iface"/phy80211/rfkill*/soft "$iface"/phy80211/rfkill*/hard; do
      [[ ! -r $state || $(<$state) == "0" ]] || return 1
    done
    driver=$(basename "$(readlink "$iface/device/driver")")
    # Module reload is shared by every physical radio using that module. Refuse
    # automatic reload when it would affect a sibling, including a blocked one.
    for other in "$NET_ROOT"/*; do
      [[ $other != $iface && (-d $other/wireless || -d $other/phy80211) ]] || continue
      [[ -L $other/device/driver ]] || continue
      [[ $(basename "$(readlink "$other/device/driver")") == $driver ]] || continue
      if [[ -e $iface/phy80211 && -e $other/phy80211 && $(readlink -f "$iface/phy80211") == "$(readlink -f "$other/phy80211")" ]]; then
        continue
      fi
      echo "Automatic Wi-Fi reload would affect another radio; use omarchy restart wifi explicitly." >&2
      return 1
    done
  fi
  echo -e "Restarting wifi...\n"

  if [[ -z $target ]]; then
    rfkill unblock wifi
  fi

  seen=" "
  reload_failed=0
  for iface in "$NET_ROOT"/*; do
    [[ -z $target || ${iface##*/} == $target ]] || continue
    [[ -d $iface/wireless || -d $iface/phy80211 ]] || continue
    [[ -L $iface/device/driver ]] || continue

    driver=$(basename "$(readlink "$iface/device/driver")")
    [[ -n $driver ]] || continue
    [[ $seen == *" $driver "* ]] && continue
    seen+="$driver "

    unload=()
    if [[ $driver == "iwlwifi" ]]; then
      # iwlmld (BE200+), iwlmvm (AX210), iwldvm and iwlmei all hold iwlwifi.
      for helper in iwlmld iwlmvm iwldvm iwlmei; do
        if lsmod | grep -q "^${helper}[[:space:]]"; then
          unload+=("$helper")
        fi
      done
    fi
    unload+=("$driver")

    # The root entry point sets PATH. Nested sudo would restore secure_path.
    echo "Reloading ${unload[*]}..."
    # The watcher's timeout can interrupt modprobe after the interface has
    # disappeared. Restore by module name under the same lock, not by sysfs.
    trap 'wifi_restore_on_interrupt "$driver"' HUP INT TERM
    if ! modprobe -r -- "${unload[@]}"; then
      reload_failed=1
    elif ! wifi_load_driver "$driver"; then
      reload_failed=1
      trap - HUP INT TERM
      if [[ -n $target ]]; then return 69; fi
    fi
    trap - HUP INT TERM
  done

  nm_failed=0
  if [[ -n $target ]]; then
    # Automatic recovery never changes the global radio or networking switches.
    timeout "${OMARCHY_RESTART_WIFI_NM_TIMEOUT:-20}" nmcli device wifi rescan ifname "$target" 2>/dev/null || true
  else
    if ! timeout "${OMARCHY_RESTART_WIFI_NM_TIMEOUT:-20}" nmcli networking on; then nm_failed=1; fi
    if ! timeout "${OMARCHY_RESTART_WIFI_NM_TIMEOUT:-20}" nmcli radio wifi on; then nm_failed=1; fi
    nmcli device wifi rescan 2>/dev/null || true
  fi
  rfkill list wifi || return $?
  if [[ -z $target ]]; then
    local hard_blocks
    hard_blocks=$(LC_ALL=C rfkill --raw --noheadings --output HARD list wifi) || return $?
    if grep -qx "blocked" <<<"$hard_blocks"; then
      echo "Wi-Fi is still hardware-blocked; software unblock cannot clear this state." >&2
      return 1
    fi
  fi

  # The watcher toasts on exit 0, so a run NetworkManager refused must not
  # report success: the radio is no more back than a failed modprobe leaves it.
  if ((reload_failed != 0 || nm_failed != 0)); then
    return 1
  fi
  return 0
}
