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

# A failed or interrupted removal can leave the Broadcom core loaded but
# its vendor module gone. Loading the already-present core would do nothing.
wifi_restore_driver() {
  local module=$1 first=$2
  if [[ $first == "brcmfmac_wcc" && -d $module && ! -e $module/holders/brcmfmac_wcc ]]; then
    wifi_load_driver brcmfmac_wcc
  else
    wifi_load_driver "${module##*/}"
  fi
}

wifi_restore_on_interrupt() {
  trap - HUP INT TERM
  echo "omarchy-restart-wifi: interrupted during reload; restoring ${1##*/}" >&2
  wifi_restore_driver "$@" || exit 69
  exit 1
}

# Count physical radios per module. Interface names and phy numbers can change
# across a reload, and several interfaces can share a single radio.
wifi_radio_count() {
  local iface phy
  local -A radios=()
  for iface in "$NET_ROOT"/*; do
    [[ -d $iface/wireless || -d $iface/phy80211 ]] || continue
    [[ $iface/device/driver/module -ef $1 ]] || continue
    phy=$(readlink -e "$iface/phy80211" || readlink -e "$iface/device") || continue
    radios[$phy]=1
  done
  echo "${#radios[@]}"
}

# Shared restart implementation. The privileged entry point supplies the fixed
# sysfs root; unprivileged tests source this with a fixture tree and stub tools.
wifi_restart() {
  local target="" iface driver module seen=" " reload_failed=0 other state helper holder
  local nm_timeout=${OMARCHY_RESTART_WIFI_NM_TIMEOUT:-20}
  local -a unload=()
  local expected deadline
  if (( $# != 0 )); then
    (( $# == 2 )) && [[ $1 == "--interface" && $2 =~ ^[A-Za-z0-9_][A-Za-z0-9_.-]{0,14}$ ]] || return 64
    target=$2
    iface="$NET_ROOT/$target"
    [[ -d $iface/wireless || -d $iface/phy80211 ]] || return 1
    [[ -L $iface/device/driver/module ]] || return 1
    module=$(readlink -e "$iface/device/driver/module") || return 1
    for state in "$iface"/phy80211/rfkill*/soft "$iface"/phy80211/rfkill*/hard; do
      [[ ! -r $state || $(<$state) == "0" ]] || return 1
    done
    # Module reload is shared by every physical radio using that module. Refuse
    # automatic reload when it would affect a sibling, including a blocked one.
    for other in "$NET_ROOT"/*; do
      [[ $other != $iface && (-d $other/wireless || -d $other/phy80211) ]] || continue
      [[ $other/device/driver/module -ef $module ]] || continue
      if [[ $iface/phy80211 -ef $other/phy80211 ]]; then
        continue
      fi
      echo "Automatic Wi-Fi reload would affect another radio; use omarchy restart wifi explicitly." >&2
      return 1
    done
  fi
  echo -e "Restarting wifi...\n"

  if [[ -z $target ]]; then
    rfkill unblock wifi || return $?
  fi

  for iface in "$NET_ROOT"/*; do
    [[ -z $target || ${iface##*/} == $target ]] || continue
    [[ -d $iface/wireless || -d $iface/phy80211 ]] || continue

    # The bound driver can have a different name from its loadable module
    # (ath12k_wifi7_pci vs ath12k_wifi7). Never guess for built-in drivers.
    if [[ -n $target ]]; then
      [[ $iface/device/driver/module -ef $module ]] || return 1
    else
      [[ -L $iface/device/driver/module ]] || continue
      module=$(readlink -e "$iface/device/driver/module") || continue
    fi
    driver=${module##*/}
    [[ $seen == *" $driver "* ]] && continue
    seen+="$driver "

    if [[ -z $target ]]; then
      expected=$(wifi_radio_count "$module")
    fi
    unload=()
    if [[ $driver == "iwlwifi" ]]; then
      # iwlmld (BE200+), iwlmvm (AX210), iwldvm and iwlmei all hold iwlwifi.
      for helper in iwlmld iwlmvm iwldvm iwlmei; do
        if lsmod | grep "^${helper}[[:space:]]" >/dev/null; then
          unload+=("$helper")
        fi
      done
    elif [[ $driver == "brcmfmac" ]]; then
      # Removing wcc detaches the chip even if another vendor module then
      # prevents unloading the core. Refuse before touching either module.
      for holder in "$module"/holders/*; do
        [[ -e $holder ]] || continue
        if [[ ${holder##*/} != "brcmfmac_wcc" ]]; then
          echo "Cannot reload brcmfmac while ${holder##*/} holds it." >&2
          if [[ -n $target ]]; then return 1; fi
          reload_failed=1
          continue 2
        fi
        unload+=(brcmfmac_wcc)
      done
    fi
    unload+=("$driver")

    # The root entry point sets PATH. Nested sudo would restore secure_path.
    echo "Reloading ${unload[*]}..."
    # The watcher's timeout can interrupt modprobe after the interface has
    # disappeared. Restore by module name under the same lock, not by sysfs.
    trap 'wifi_restore_on_interrupt "$module" "${unload[0]}"' HUP INT TERM
    if ! modprobe -r -- "${unload[@]}"; then
      reload_failed=1
      if [[ ${unload[0]} == "brcmfmac_wcc" && ! -e $module/holders/brcmfmac_wcc ]]; then
        trap - HUP INT TERM
        if ! wifi_restore_driver "$module" "${unload[0]}" && [[ -n $target ]]; then return 69; fi
      fi
    elif ! wifi_load_driver "$driver"; then
      reload_failed=1
      trap - HUP INT TERM
      if [[ -n $target ]]; then return 69; fi
    elif [[ -z $target ]]; then
      trap - HUP INT TERM
      deadline=$((SECONDS + 5))
      while (( $(wifi_radio_count "$module") < expected )); do
        if (( SECONDS >= deadline )); then
          echo "A Wi-Fi adapter is still missing after reloading $driver." >&2
          reload_failed=1
          break
        fi
        sleep 1
      done
    fi
    trap - HUP INT TERM
  done

  if [[ -n $target ]]; then
    # Automatic recovery never changes the global radio or networking switches.
    timeout "$nm_timeout" nmcli device wifi rescan ifname "$target" 2>/dev/null || true
  else
    timeout "$nm_timeout" nmcli networking on || return $?
    timeout "$nm_timeout" nmcli radio wifi on || return $?
    timeout "$nm_timeout" nmcli device wifi rescan 2>/dev/null || true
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

  return "$reload_failed"
}
