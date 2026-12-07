echo "Disable iwd when NetworkManager owns networking"

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

unit_enabled() {
  local state
  state=$(systemctl is-enabled "$1" 2>/dev/null || true)
  [[ $state == "enabled" || $state == "enabled-runtime" ]]
}

unit_active() {
  systemctl is-active --quiet "$1" 2>/dev/null
}

networkmanager_backend() {
  as_root bash -c '
    conf_root="$1"
    files=()
    main_conf="$conf_root/etc/NetworkManager/NetworkManager.conf"
    [[ -f $main_conf ]] && files+=("$main_conf")

    names=()
    for dir in \
      "$conf_root/usr/lib/NetworkManager/conf.d" \
      "$conf_root/run/NetworkManager/conf.d" \
      "$conf_root/etc/NetworkManager/conf.d"; do
      [[ -d $dir ]] || continue
      for entry in "$dir"/*.conf; do
        [[ -e $entry || -L $entry ]] || continue
        names+=("${entry##*/}")
      done
    done

    if ((${#names[@]} > 0)); then
      while IFS= read -r name; do
        [[ -n $name ]] || continue
        for dir in \
          "$conf_root/etc/NetworkManager/conf.d" \
          "$conf_root/run/NetworkManager/conf.d" \
          "$conf_root/usr/lib/NetworkManager/conf.d"; do
          candidate="$dir/$name"
          if [[ -e $candidate || -L $candidate ]]; then
            [[ -f $candidate ]] && files+=("$candidate")
            break
          fi
        done
      done < <(printf "%s\n" "${names[@]}" | LC_ALL=C sort -u)
    fi

    ((${#files[@]} > 0)) || exit 0
    awk '\''
      FNR == 1 { section = "" }
      /^[[:space:]]*[#;]/ { next }
      /^[[:space:]]*\[/ {
        section = $0
        sub(/^[[:space:]]*\[/, "", section)
        sub(/\].*$/, "", section)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", section)
        next
      }
      section == "device" && /^[[:space:]]*wifi\.backend[[:space:]]*=/ {
        val = $0
        sub(/^[^=]*=/, "", val)
        sub(/[[:space:]]*[#;].*$/, "", val)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
        backend = val
      }
      END { print backend }
    '\'' "${files[@]}"
  ' bash "${OMARCHY_NM_ROOT:-}"
}

unit_enabled NetworkManager.service || exit 0

can_stop_now=0
if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} != "1" ]] && unit_active NetworkManager.service && ! unit_active systemd-networkd.service; then
  can_stop_now=1
fi

iwd_enabled=0
unit_enabled iwd.service && iwd_enabled=1

iwd_active=0
if ((can_stop_now)) && unit_active iwd.service; then
  iwd_active=1
fi

if (( ! iwd_enabled && ! iwd_active )); then
  exit 0
fi

nm_backend=$(networkmanager_backend)
if [[ $nm_backend == "iwd" ]]; then
  exit 0
fi

if ((iwd_enabled)); then
  if ((can_stop_now)); then
    as_root systemctl disable --now iwd.service
  else
    as_root systemctl disable iwd.service
  fi

  if unit_enabled iwd.service; then
    echo "Error: iwd.service is still enabled alongside NetworkManager.service" >&2
    exit 1
  fi
elif ((iwd_active)); then
  as_root systemctl stop iwd.service
fi
