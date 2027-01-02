omarchy_log_to_stdout() {
  [[ ${OMARCHY_LOG_TO_STDOUT:-} == "1" || -z ${OMARCHY_INSTALL_LOG_FILE:-} ]]
}

omarchy_log_line() {
  if omarchy_log_to_stdout; then
    echo "$1"
  else
    echo "$1" >>"$OMARCHY_INSTALL_LOG_FILE"
  fi
}

omarchy_log_timestamp() {
  printf -v "$1" '%(%Y-%m-%d %H:%M:%S)T' -1
}

start_install_log() {
  local start_time

  if ! omarchy_log_to_stdout; then
    mkdir -p "$(dirname "$OMARCHY_INSTALL_LOG_FILE")"
    touch "$OMARCHY_INSTALL_LOG_FILE"
    chmod 666 "$OMARCHY_INSTALL_LOG_FILE" 2>/dev/null || true
  fi

  omarchy_log_timestamp start_time
  export OMARCHY_START_TIME="${OMARCHY_START_TIME:-$start_time}"
  export OMARCHY_START_EPOCH="${OMARCHY_START_EPOCH:-$EPOCHSECONDS}"

  omarchy_log_line "=== Omarchy Setup Started: $OMARCHY_START_TIME ==="
}

stop_install_log() {
  local end_time end_epoch duration mins secs
  omarchy_log_timestamp end_time
  end_epoch=$EPOCHSECONDS

  omarchy_log_line "=== Omarchy Setup Completed: $end_time ==="

  if [[ -n ${OMARCHY_START_EPOCH:-} ]]; then
    duration=$((end_epoch - OMARCHY_START_EPOCH))
    mins=$((duration / 60))
    secs=$((duration % 60))
    omarchy_log_line "Omarchy setup: ${mins}m ${secs}s"
  fi
}

omarchy_leaf_platform() {
  local -n _platform_out="$2"

  case "$1" in
    hardware/amd/* | \
      hardware/intel/* | \
      hardware/apple/* | \
      hardware/asus-rog.sh | \
      hardware/framework16.sh | \
      hardware/framework/qmk-hid.sh | \
      hardware/surface.sh | \
      hardware/asus/fix-asus-ptl-display-backlight.sh | \
      hardware/asus/fix-asus-ptl-b9406-display.sh | \
      hardware/asus/fix-asus-ptl-b9406-touchpad.sh | \
      hardware/asus/fix-z13-touchpad.sh | \
      hardware/hp/fix-hp-zbook-ultra-g3a-sleep.sh | \
      hardware/hp/fix-hp-zbook-ultra-g3a-display.sh | \
      hardware/lenovo/fix-yoga-pro7-bass-speakers.sh | \
      hardware/fix-bcm43xx.sh | \
      hardware/fix-surface-keyboard.sh | \
      user/hardware/asus/fix-audio-mixer.sh | \
      user/hardware/asus/fix-mic.sh | \
      user/hardware/framework/fix-f13-amd-audio-input.sh | \
      user/hardware/dell/xps13-text-scaling.sh)
      _platform_out=x86
      return 0
      ;;
    hardware/gb10/* | \
      hardware/nvidia/dgx-spark-boot.sh)
      _platform_out=aarch64-gb10
      return 0
      ;;
    hardware/n1x.sh | \
      hardware/fix-n1x-gpu-memory.sh | \
      hardware/asus/fix-asus-proart-p14-speakers.sh | \
      hardware/asus/fix-asus-proart-p16-speakers.sh)
      _platform_out=aarch64-n1x
      return 0
      ;;
    hardware/raspberrypi/* | \
      hardware/radxa/*)
      _platform_out=aarch64
      return 0
      ;;
    hardware/qualcomm/* | \
      hardware/anduril/* | \
      hardware/acer/fix-acer-aspire-16-ai-speakers.sh | \
      hardware/acer/fix-acer-aspire-16-ai-boot.sh | \
      hardware/acer/fix-acer-swift-spin-14-ai-boot.sh | \
      hardware/acer/fix-acer-swift-spin-14-ai-audio.sh | \
      hardware/acer/fix-acer-swift-spin-14-ai-sleep.sh | \
      hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh | \
      hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-audio.sh | \
      hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh | \
      hardware/dell/fix-dell-xps13-9345-camera.sh | \
      hardware/asus/fix-asus-zenbook-a16-speakers.sh | \
      hardware/asus/fix-asus-zenbook-a16-boot.sh | \
      hardware/asus/fix-asus-zenbook-a16-nvme.sh | \
      hardware/asus/fix-asus-zenbook-a16-firmware.sh | \
      hardware/asus/fix-asus-zenbook-14-ux3480qa-audio.sh | \
      hardware/asus/fix-asus-zenbook-14-ux3480qa-boot.sh | \
      hardware/asus/fix-asus-zenbook-14-ux3480qa-power.sh | \
      hardware/asus/fix-asus-zenbook-a14-boot.sh | \
      hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh | \
      hardware/asus/fix-asus-zenbook-a14-ux3407na-camera.sh | \
      hardware/asus/fix-asus-proart-pz13-speakers.sh | \
      hardware/asus/vivobook-s14.sh | \
      hardware/asus/fix-asus-vivobook-s15-boot.sh | \
      hardware/asus/fix-asus-vivobook-s16-boot.sh | \
      hardware/hp/fix-hp-omnibook-3-16-ct0-boot.sh | \
      hardware/hp/fix-hp-omnibook-3-speakers.sh | \
      hardware/hp/fix-hp-omnibook-3-16-ct0-speakers.sh | \
      hardware/hp/fix-hp-omnibook-5-sleep.sh | \
      hardware/hp/fix-hp-omnibook-ultra-14-speakers.sh | \
      hardware/hp/fix-hp-omnibook-ultra-14-boot.sh | \
      hardware/hp/fix-hp-omnibook-ultra-14-sleep.sh | \
      hardware/hp/fix-hp-omnibook-x14-boot.sh | \
      hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh | \
      hardware/lenovo/fix-lenovo-ideacentre-mini-boot.sh | \
      hardware/lenovo/yoga-slim7x.sh | \
      hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-boot.sh | \
      hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-sleep.sh | \
      hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-speakers.sh | \
      hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-camera.sh | \
      hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-boot.sh | \
      hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-audio.sh | \
      hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-sleep.sh | \
      hardware/lenovo/thinkpad-t14s-camera.sh | \
      hardware/lenovo/ideapad-slim-5x.sh | \
      hardware/microsoft/surface-pro-11.sh | \
      hardware/microsoft/fix-surface-pro-11-boot.sh | \
      hardware/microsoft/surface-pro-12th-edition.sh | \
      hardware/microsoft/surface-pro-12.sh | \
      hardware/microsoft/surface-laptop-7.sh | \
      hardware/microsoft/surface-laptop8.sh | \
      hardware/samsung/galaxy-book4-edge-14.sh | \
      hardware/samsung/galaxy-book4-edge-16.sh | \
      user/hardware/qualcomm/video-decode.sh)
      _platform_out=aarch64-qualcomm
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

omarchy_leaf_vendor() {
  local -n _vendor_out="$2"

  case "$1" in
    hardware/acer/*)
      _vendor_out=acer
      return 0
      ;;
    hardware/apple/*)
      _vendor_out=apple
      return 0
      ;;
    hardware/asus-rog.sh | \
      hardware/asus/* | \
      user/hardware/asus/*)
      _vendor_out=asus
      return 0
      ;;
    hardware/dell-xps-touchpad-haptics.sh | \
      user/hardware/dell/*)
      _vendor_out=dell
      return 0
      ;;
    hardware/framework16.sh | \
      hardware/framework/qmk-hid.sh)
      _vendor_out=framework
      return 0
      ;;
    hardware/hp/*)
      _vendor_out=hp
      return 0
      ;;
    hardware/lenovo/*)
      _vendor_out=lenovo
      return 0
      ;;
    hardware/surface.sh | \
      hardware/fix-surface-keyboard.sh | \
      hardware/microsoft/*)
      _vendor_out=microsoft
      return 0
      ;;
    hardware/razer.sh)
      _vendor_out=razer
      return 0
      ;;
    hardware/samsung/*)
      _vendor_out=samsung
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

omarchy_skip_leaf() {
  local install_root="${OMARCHY_INSTALL:-}"
  [[ -n $install_root ]] || return 1
  local rel="${1#"${install_root%/}/"}"
  local required=""

  if omarchy_leaf_platform "$rel" required; then
    if [[ -z ${_omarchy_hw_platform:-} ]]; then
      if ! omarchy-hw-aarch64; then
        _omarchy_hw_platform=x86
      else
        _omarchy_hw_platform=$(omarchy-hw-platform 2>/dev/null || echo aarch64)
      fi
    fi

    [[ $_omarchy_hw_platform != "$required" ]] && return 0
  fi

  local vendor=""
  if omarchy_leaf_vendor "$rel" vendor; then
    if [[ ! -v _omarchy_hw_vendor ]]; then
      local LC_ALL=C IFS=' ' dmi=/sys/class/dmi/id sys_v="" board_v="" dt_src="" dt_compat="" v=""
      local -a dt_entries=()
      _omarchy_hw_vendor=""
      if (( EUID != 0 )); then
        [[ -n ${OMARCHY_DMI_DIR:-} ]] && dmi="$OMARCHY_DMI_DIR"
      fi
      [[ -r $dmi/sys_vendor ]] && { read -r sys_v <"$dmi/sys_vendor" || true; }
      [[ -r $dmi/board_vendor ]] && { read -r board_v <"$dmi/board_vendor" || true; }
      for v in "$sys_v" "$board_v"; do
        v="${v#"${v%%[![:space:]]*}"}"
        v="${v%"${v##*[![:space:]]}"}"
        case ${v,,} in
          "" | *"to be filled"* | *"filled by o.e.m."* | *"default string"* | \
            *"system manufacturer"* | *"not applicable"* | "base board manufacturer" | \
            "not specified" | "o.e.m." | "oem" | "none" | "unknown" | "n/a" | "tbd" | "invalid")
            continue
            ;;
        esac
        _omarchy_hw_vendor+="${v,,} "
      done
      if [[ -n $_omarchy_hw_vendor ]]; then
        if (( EUID != 0 )) && [[ -n ${OMARCHY_PROC_ROOT:-}${OMARCHY_SYS_ROOT:-}${OMARCHY_IMAGE_ROOT:-} ]]; then
          [[ -n ${OMARCHY_PROC_ROOT:-} && -r $OMARCHY_PROC_ROOT/device-tree/compatible ]] && dt_src="$OMARCHY_PROC_ROOT/device-tree/compatible"
          [[ -z $dt_src && -n ${OMARCHY_SYS_ROOT:-} && -r $OMARCHY_SYS_ROOT/firmware/devicetree/base/compatible ]] && dt_src="$OMARCHY_SYS_ROOT/firmware/devicetree/base/compatible"
        else
          [[ -r /proc/device-tree/compatible ]] && dt_src=/proc/device-tree/compatible
          [[ -z $dt_src && -r /sys/firmware/devicetree/base/compatible ]] && dt_src=/sys/firmware/devicetree/base/compatible
        fi
        if [[ -n $dt_src ]]; then
          mapfile -d '' -t dt_entries <"$dt_src"
          dt_compat="${dt_entries[*]}"
          [[ -n $dt_compat ]] && _omarchy_hw_vendor+="${dt_compat,,}"
        fi
      fi
    fi

    [[ -n ${_omarchy_hw_vendor// /} ]] || return 1
    case $vendor in
      hp) [[ $_omarchy_hw_vendor != *hp* && $_omarchy_hw_vendor != *hewlett* ]] && return 0 ;;
      *) [[ $_omarchy_hw_vendor != *"$vendor"* ]] && return 0 ;;
    esac
  fi

  return 1
}

run_logged() {
  local script="$1"
  local exit_code errexit_was_set=0 ts

  if omarchy_skip_leaf "$script"; then
    return 0
  fi

  omarchy_log_timestamp ts
  omarchy_log_line "[$ts] Starting: $script"

  case $- in
    *e*)
      errexit_was_set=1
      set +e
      ;;
  esac

  local runner=(bash -eE)
  if [[ ${OMARCHY_INSTALL_DEBUG:-} == "1" ]]; then
    runner=(bash -x -eE)
  fi

  if omarchy_log_to_stdout; then
    PS4='+ ${BASH_SOURCE[0]##*/}:${LINENO}:${FUNCNAME[0]:-main}: ' \
      "${runner[@]}" -c 'source "$1"' bash "$script" </dev/null 2>&1
  else
    PS4='+ ${BASH_SOURCE[0]##*/}:${LINENO}:${FUNCNAME[0]:-main}: ' \
      "${runner[@]}" -c 'source "$1"' bash "$script" </dev/null >>"$OMARCHY_INSTALL_LOG_FILE" 2>&1
  fi

  exit_code=$?
  (( errexit_was_set )) && set -e

  omarchy_log_timestamp ts
  if (( exit_code == 0 )); then
    omarchy_log_line "[$ts] Completed: $script"
  else
    omarchy_log_line "[$ts] Failed: $script (exit code: $exit_code)"
  fi

  return $exit_code
}
