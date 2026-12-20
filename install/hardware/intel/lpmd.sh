# Install Intel Low Power Mode Daemon for hybrid Intel CPUs that ship a usable
# platform profile. Alder Lake (151/154), Meteor Lake-S (172), and Raptor Lake
# (183/186/191) only get the generic config, which leaves every LPM feature off
# and logs lockdown errors on every boot.
# Supported models: Meteor Lake (170), Arrow Lake-U/H (181/197),
# Lunar Lake (189), Panther Lake (204), Wildcat Lake (213)

if omarchy-hw-intel && omarchy-battery-present; then
  cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
  if [[ $cpu_model =~ ^(170|181|189|197|204|213)$ ]]; then
    if [[ -n ${OMARCHY_PKG_QUEUE_FILE:-} && -n ${OMARCHY_SERVICE_QUEUE_FILE:-} ]]; then
      OMARCHY_PKG_DEFER=1 omarchy-pkg-add intel-lpmd
      printf '%s\n' intel_lpmd.service >>"$OMARCHY_SERVICE_QUEUE_FILE"
    else
      omarchy-pkg-add intel-lpmd
      sudo systemctl enable intel_lpmd.service
    fi

    # Models whose intel_lpmd config uses Mode=0 cgroup confinement can pin the
    # post-wake burst onto LP-E cores while the freshly resumed system still
    # reads as idle. Lunar Lake (189) switched to Mode=-1 in intel-lpmd
    # 0.1.1.r0.gb35a559-1 (omacom/omarchy-pkgs#5662), and Arrow Lake-H (197),
    # Panther Lake (204), and Wildcat Lake (213) switched to Mode=-1 in
    # 0.1.1.r0.gb35a559-2 (omacom/omarchy-pkgs#5673). Keep installing the hook
    # only if a custom override or non--1 Mode is present, or a deferred install
    # still selects an older package on rc or stable.
    install_wake_boost=false
    if [[ $cpu_model =~ ^(189|197|204|213)$ ]]; then
      if [[ $cpu_model == "189" ]]; then
        min_mode_minus_1_ver="0.1.1.r0.gb35a559-1"
      else
        min_mode_minus_1_ver="0.1.1.r0.gb35a559-2"
      fi

      has_custom_lpmd_config=false
      for unit_file in /etc/systemd/system/intel_lpmd.service /etc/systemd/system/intel_lpmd.service.d/*.conf; do
        [[ -r $unit_file ]] || continue
        if awk '
          /^[[:space:]]*[#;]/ { next }
          {
            line = line $0
            if (sub(/\\$/, "", line)) next
            if (line ~ /^[[:space:]]*ExecStart[[:space:]]*=.*([[:space:]"'"'"']-c|[[:space:]"'"'"']--config)/) found = 1
            line = ""
          }
          END {
            if (line ~ /^[[:space:]]*ExecStart[[:space:]]*=.*([[:space:]"'"'"']-c|[[:space:]"'"'"']--config)/) found = 1
            exit !found
          }
        ' "$unit_file"; then
          has_custom_lpmd_config=true
          break
        fi
      done

      model_config="/etc/intel_lpmd/intel_lpmd_config_F6_M${cpu_model}.xml"
      if [[ $has_custom_lpmd_config == "true" ]] ||
        compgen -G "/etc/intel_lpmd/intel_lpmd_config_F6_M${cpu_model}_T*.xml" >/dev/null; then
        install_wake_boost=true
      elif [[ -f $model_config ]]; then
        lpmd_mode=$(xmllint --xpath 'normalize-space(/Configuration/Mode)' "$model_config" 2>/dev/null || true)
        [[ $lpmd_mode != "-1" ]] && install_wake_boost=true
      else
        pkg_ver=$(LC_ALL=C pacman -Si intel-lpmd 2>/dev/null | awk -F': ' '/^Version/ {print $2; exit}' || true)
        if [[ -n $pkg_ver ]] && (( $(vercmp "$pkg_ver" "$min_mode_minus_1_ver") < 0 )); then
          install_wake_boost=true
        fi
      fi
    fi

    if [[ $install_wake_boost == "true" ]]; then
      install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/omarchy-intel-lpmd-wake-boost" \
        /usr/lib/systemd/system-sleep/omarchy-intel-lpmd-wake-boost
    fi

    # Upstream intel-lpmd ships Meteor Lake-L/P/U/H (F6_M170) disabled by default
    # (BalancedDef=-1, PowersaverDef=-1); model 172 (Meteor Lake-S) has no F6_M172
    # upstream WLT Proxy profile and is left untouched. Point intel_lpmd at
    # /etc/intel_lpmd/omarchy-mtl.xml (Mode=-1, BalancedDef=0, PowersaverDef=0)
    # via -c so package upgrades never overwrite it and all TDP SKUs use it.
    # Flags mirror upstream intel_lpmd.service (--systemd --dbus-enable).
    if [[ $cpu_model == "170" ]]; then
      mkdir -p /etc/systemd/system/intel_lpmd.service.d
      cat >/etc/systemd/system/intel_lpmd.service.d/10-omarchy-mtl.conf <<'CONF'
[Service]
ExecStart=
ExecStart=/usr/bin/intel_lpmd --systemd --dbus-enable -c /etc/intel_lpmd/omarchy-mtl.xml
CONF
    fi
  fi
fi
