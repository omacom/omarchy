#!/bin/bash
# Opt-in USB debug gadget (ACM serial + ECM 192.168.77.2) for Xiaomi Pad 9 Pro Max.
# When stopped/disabled, unbinds UDC and restores clean dual-role host/OTG + PD charging.
set -u

G=/config/usb_gadget/loa
XRUSB=/sys/devices/platform/soc/cc500000.xr_usb
FLAG=/etc/loa/usb-gadget.enabled

link_gadget_function() {
  local function_path="$G/functions/$1" link_path="$G/configs/c.1/$1"
  if [[ -L $link_path && $link_path -ef $function_path ]]; then
    return 0
  fi
  ln -sT "$function_path" "$link_path"
}

start_gadget() {
  [[ -d /config/usb_gadget ]] || mount -t configfs configfs /config 2>/dev/null || true
  if [[ -e $G/UDC ]] && [[ -n $(cat "$G/UDC" 2>/dev/null) ]]; then
    return 0
  fi

  local udc="" i
  for i in $(seq 1 40); do
    udc=$(ls /sys/class/udc 2>/dev/null | head -1)
    [[ -n $udc ]] && break
    if (( i == 10 )); then
      modprobe xring_usb_adsp_stub 2>/dev/null || insmod "/usr/lib/modules/$(uname -r)/ramdisk/xring_usb_adsp_stub.ko" 2>/dev/null || true
    elif (( i == 25 )); then
      echo 0 > "$XRUSB/dynamic_mode" 2>/dev/null || true
      echo 1 > "$XRUSB/dynamic_mode" 2>/dev/null || true
    fi
    sleep 0.1
  done

  if [[ -z $udc ]]; then
    echo "loa-usb: no UDC found" >&2
    return 1
  fi

  mkdir -p "$G/strings/0x409" "$G/configs/c.1/strings/0x409" \
    "$G/functions/acm.usb0" "$G/functions/ecm.usb0" || return 1
  echo 0x1d6b >"$G/idVendor" || return 1
  echo 0x0104 >"$G/idProduct" || return 1
  echo 0x0200 >"$G/bcdUSB" || return 1
  echo 0xef >"$G/bDeviceClass" || return 1
  echo 0x02 >"$G/bDeviceSubClass" || return 1
  echo 0x01 >"$G/bDeviceProtocol" || return 1
  echo OMARCHY-YINGTIAN >"$G/strings/0x409/serialnumber" || return 1
  echo Omarchy >"$G/strings/0x409/manufacturer" || return 1
  echo "Omarchy yingtian" >"$G/strings/0x409/product" || return 1
  echo "Omarchy USB" >"$G/configs/c.1/strings/0x409/configuration" || return 1
  echo 250 >"$G/configs/c.1/MaxPower" || return 1

  local ecm="$G/functions/ecm.usb0" ecm_link="$G/configs/c.1/ecm.usb0"
  # Configfs locks the addresses once ECM is linked, even before the UDC binds.
  if [[ -L $ecm_link && $ecm_link -ef $ecm ]]; then
    rm "$ecm_link" || return 1
  fi
  echo 02:00:00:79:00:01 >"$ecm/host_addr" || return 1
  echo 02:00:00:79:00:02 >"$ecm/dev_addr" || return 1
  link_gadget_function acm.usb0 || return 1
  link_gadget_function ecm.usb0 || return 1

  echo 0 > "$XRUSB/dynamic_mode" 2>/dev/null || true
  echo 1 > "$XRUSB/dynamic_mode" 2>/dev/null || true
  if ! printf '%s\n' "$udc" >"$G/UDC"; then
    echo "loa-usb: failed to bind to $udc" >&2
    return 1
  fi
  echo 0 > "$XRUSB/dynamic_mode" 2>/dev/null || true
  echo 1 > "$XRUSB/dynamic_mode" 2>/dev/null || true

  for i in $(seq 1 20); do
    [[ -r /sys/class/tty/ttyGS0/dev ]] && break
    sleep 0.1
  done
  if [[ ! -c /dev/ttyGS0 && -r /sys/class/tty/ttyGS0/dev ]]; then
    IFS=: read -r ma mi < /sys/class/tty/ttyGS0/dev
    mknod -m 660 /dev/ttyGS0 c "$ma" "$mi"
  fi
  ip link set usb0 up 2>/dev/null || true
  ip addr replace 192.168.77.2/30 dev usb0 2>/dev/null || true
  [[ -c /dev/ttyGS0 ]] && systemctl start --no-block serial-getty@ttyGS0.service 2>/dev/null || true
  echo "loa-usb: bound to $udc"
}

stop_gadget() {
  local udc status=0
  systemctl stop serial-getty@ttyGS0.service 2>/dev/null || true
  ip addr del 192.168.77.2/30 dev usb0 2>/dev/null || true
  ip link set usb0 down 2>/dev/null || true

  if [[ -e $G/UDC ]]; then
    udc=$(<"$G/UDC") || status=1
    if [[ -n $udc ]]; then
      printf '\n' >"$G/UDC" || status=1
    fi
  fi
  rm -f "$G/configs/c.1/acm.usb0" "$G/configs/c.1/ecm.usb0" 2>/dev/null || true
  rmdir "$G/configs/c.1/strings/0x409" "$G/configs/c.1" \
    "$G/functions/acm.usb0" "$G/functions/ecm.usb0" \
    "$G/strings/0x409" "$G" 2>/dev/null || true

  # Ensure dual-role dynamic extcon mode remains active for host/OTG + PD charging.
  if [[ -w $XRUSB/dynamic_mode ]]; then
    echo 1 > "$XRUSB/dynamic_mode" 2>/dev/null || true
  fi
  if (( status == 0 )); then
    echo "loa-usb: unbound gadget (dual-role active)"
  fi
  return "$status"
}

status_gadget() {
  local enabled="disabled" udc="none"
  [[ -e $FLAG ]] && enabled="enabled"
  [[ -r $G/UDC ]] && udc=$(cat "$G/UDC" 2>/dev/null || echo "none")
  [[ -n $udc ]] || udc="none"
  printf 'opt_in=%s udc=%s dynamic_mode=%s force_role=%s\n' \
    "$enabled" "$udc" \
    "$(cat "$XRUSB/dynamic_mode" 2>/dev/null || echo '?')" \
    "$(cat "$XRUSB/force_role" 2>/dev/null || echo '?')"
}

case "${1:-start}" in
  start) start_gadget ;;
  stop) stop_gadget ;;
  enable)
    mkdir -p /etc/loa || exit 1
    created_flag=false
    if [[ ! -e $FLAG ]]; then
      touch "$FLAG" || exit 1
      created_flag=true
    fi
    if ! systemctl start loa-usb-gadget.service; then
      if $created_flag; then
        rm -f "$FLAG"
      fi
      exit 1
    fi
    ;;
  disable)
    rm -f "$FLAG" || exit 1
    status=0
    systemctl stop loa-usb-gadget.service || status=1
    if [[ -d $G ]]; then
      stop_gadget || status=1
    fi
    exit "$status"
    ;;
  status) status_gadget ;;
  *)
    echo "Usage: $(basename "$0") [start|stop|enable|disable|status]" >&2
    exit 1
    ;;
esac
