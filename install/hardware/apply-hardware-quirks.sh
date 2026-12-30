# Apply declarative hardware quirks from default/hardware/quirks.tsv in a
# single pass, reading DMI, device-tree, PCI, and platform identity once into
# memory instead of spawning a subshell per leaf script.
#
# Sourced by run_logged via install/hardware/all.sh; intentionally omits a
# shebang.

export LC_ALL=C

_omarchy_quirk_match_dmi() {
  local pattern=$1
  local -a clauses=()
  local clause key val val_lc

  if [[ $pattern == vendor=* || $pattern == family=* || $pattern == match=* ]]; then
    IFS=';' read -ra clauses <<<"$pattern"
    for clause in "${clauses[@]}"; do
      key=${clause%%=*}
      val=${clause#*=}
      case $key in
        vendor)
          [[ $_omarchy_dmi_vendor == "$val" ]] || return 1
          ;;
        family)
          [[ $_omarchy_dmi_family == *"$val"* ]] || return 1
          ;;
        match)
          val_lc=${val,,}
          [[ $_omarchy_dmi_name_lc =~ $val_lc || $_omarchy_dmi_family_lc =~ $val_lc ]] || return 1
          ;;
        *)
          return 1
          ;;
      esac
    done
    return 0
  fi

  val_lc=${pattern,,}
  [[ $_omarchy_dmi_name_lc =~ $val_lc || $_omarchy_dmi_family_lc =~ $val_lc ]]
}

_omarchy_quirk_match_dt() {
  local pattern=$1
  local -a wanted_list=()
  local wanted entry

  read -ra wanted_list <<<"${pattern,,}"
  (( ${#wanted_list[@]} > 0 )) || return 1

  for wanted in "${wanted_list[@]}"; do
    for entry in "${_omarchy_dt_compat[@]}"; do
      if [[ $entry == "$wanted" ]]; then
        return 0
      fi
    done
  done

  return 1
}

_omarchy_quirk_match_pci() {
  local pattern=$1
  local -a tokens=() classes=() targets=()
  local idx=0 i prefix class_ok spec v d c

  read -ra tokens <<<"$pattern"
  if [[ ${tokens[0]:-} == "--class" ]]; then
    (( ${#tokens[@]} >= 3 )) || return 1
    IFS=, read -ra classes <<<"${tokens[1],,}"
    idx=2
  fi

  for (( ; idx < ${#tokens[@]}; idx++ )); do
    targets+=("${tokens[idx],,}")
  done
  (( ${#targets[@]} > 0 )) || return 1

  for (( i = 0; i < ${#_omarchy_pci_vendors[@]}; i++ )); do
    v=${_omarchy_pci_vendors[i]}
    d=${_omarchy_pci_devices[i]}
    c=${_omarchy_pci_classes[i]}

    if (( ${#classes[@]} > 0 )); then
      [[ -n $c ]] || continue
      class_ok=0
      for prefix in "${classes[@]}"; do
        if [[ $c == "${prefix#0x}"* ]]; then
          class_ok=1
          break
        fi
      done
      (( class_ok )) || continue
    fi

    for spec in "${targets[@]}"; do
      if [[ $spec == "$v:*" || $spec == "$v:$d" ]]; then
        return 0
      fi
    done
  done

  return 1
}

_omarchy_quirk_write_file() {
  local path=$1 content=$2
  local -n _written_out=$3
  local expected="${content}"$'\n'
  local existing=""
  local tmp="${path}.new"

  _written_out=0

  if [[ -f $path ]]; then
    IFS= read -r -d '' existing <"$path" || true
    if [[ $existing == "$expected" ]]; then
      return 0
    fi
  fi

  mkdir -p "${path%/*}" || return 1
  if ! printf '%s\n' "$content" >"$tmp"; then
    rm -f "$tmp" 2>/dev/null || true
    return 1
  fi
  if ! chmod 0644 "$tmp" || ! mv -f "$tmp" "$path"; then
    rm -f "$tmp" 2>/dev/null || true
    return 1
  fi

  _written_out=1
  return 0
}

_omarchy_apply_hardware_quirks() {
  local sys_root=/sys
  local proc_root=/proc
  local root_prefix=""
  local quirks_file="${OMARCHY_PATH:-/usr/share/omarchy}/default/hardware/quirks.tsv"

  # Root always reads live system paths and writes to the real root.
  # Unprivileged tests may override roots via environment variables.
  if (( EUID != 0 )); then
    [[ -n ${OMARCHY_SYS_ROOT:-} ]] && sys_root=$OMARCHY_SYS_ROOT
    [[ -n ${OMARCHY_PROC_ROOT:-} ]] && proc_root=$OMARCHY_PROC_ROOT
    [[ -n ${OMARCHY_ROOT_PREFIX:-} ]] && root_prefix=$OMARCHY_ROOT_PREFIX
    [[ -n ${OMARCHY_QUIRKS_FILE:-} ]] && quirks_file=$OMARCHY_QUIRKS_FILE
  fi

  if [[ ! -r $quirks_file ]]; then
    echo "Error: hardware quirks table not readable: $quirks_file" >&2
    return 1
  fi

  local hw_platform
  hw_platform=$(omarchy-hw-platform) || return 1

  # Read DMI identity once into memory.
  local _omarchy_dmi_vendor="" _omarchy_dmi_name="" _omarchy_dmi_family=""
  [[ -r $sys_root/class/dmi/id/sys_vendor ]] && IFS= read -r _omarchy_dmi_vendor <"$sys_root/class/dmi/id/sys_vendor" || true
  [[ -r $sys_root/class/dmi/id/product_name ]] && IFS= read -r _omarchy_dmi_name <"$sys_root/class/dmi/id/product_name" || true
  [[ -r $sys_root/class/dmi/id/product_family ]] && IFS= read -r _omarchy_dmi_family <"$sys_root/class/dmi/id/product_family" || true
  local _omarchy_dmi_name_lc=${_omarchy_dmi_name,,}
  local _omarchy_dmi_family_lc=${_omarchy_dmi_family,,}

  # Read device-tree compatible strings once into memory.
  local -a _omarchy_dt_compat=()
  local dt_source=""
  if [[ -r $proc_root/device-tree/compatible ]]; then
    dt_source="$proc_root/device-tree/compatible"
  elif [[ -r $sys_root/firmware/devicetree/base/compatible ]]; then
    dt_source="$sys_root/firmware/devicetree/base/compatible"
  fi
  if [[ -n $dt_source ]]; then
    local i
    mapfile -d '' -t _omarchy_dt_compat <"$dt_source"
    for (( i = 0; i < ${#_omarchy_dt_compat[@]}; i++ )); do
      _omarchy_dt_compat[i]=${_omarchy_dt_compat[i],,}
    done
  fi

  # Read sysfs PCI device IDs and classes once into memory.
  local -a _omarchy_pci_vendors=() _omarchy_pci_devices=() _omarchy_pci_classes=()
  local pci_dir pci_v pci_d pci_c shopt_nullglob=0
  shopt -q nullglob && shopt_nullglob=1
  shopt -s nullglob
  for pci_dir in "$sys_root/bus/pci/devices"/*; do
    [[ -r $pci_dir/vendor && -r $pci_dir/device ]] || continue
    IFS= read -r pci_v <"$pci_dir/vendor" || continue
    IFS= read -r pci_d <"$pci_dir/device" || continue
    pci_c=""
    [[ -r $pci_dir/class ]] && IFS= read -r pci_c <"$pci_dir/class" || true
    pci_v=${pci_v#0x}
    pci_d=${pci_d#0x}
    pci_c=${pci_c#0x}
    _omarchy_pci_vendors+=("${pci_v,,}")
    _omarchy_pci_devices+=("${pci_d,,}")
    _omarchy_pci_classes+=("${pci_c,,}")
  done
  (( shopt_nullglob )) || shopt -u nullglob

  local id platform match_type match_pattern action target value
  local matched dest current written
  local -a words=()

  while IFS=$'\t' read -r id platform match_type match_pattern action target value || [[ -n ${id:-} ]]; do
    [[ -z $id || $id == \#* ]] && continue

    if [[ $platform != "*" && $platform != "$hw_platform" ]]; then
      continue
    fi

    matched=0
    case $match_type in
      always)
        [[ $match_pattern == "*" ]] && matched=1
        ;;
      dmi)
        _omarchy_quirk_match_dmi "$match_pattern" && matched=1
        ;;
      dt)
        _omarchy_quirk_match_dt "$match_pattern" && matched=1
        ;;
      pci)
        _omarchy_quirk_match_pci "$match_pattern" && matched=1
        ;;
      *)
        echo "Error: unknown hardware quirk match_type '$match_type' for '$id'" >&2
        return 1
        ;;
    esac

    (( matched )) || continue

    case $action in
      modprobe | sysctl | udev | udev-once)
        if [[ ! $target =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; then
          echo "Error: invalid hardware quirk target '$target' for '$id'" >&2
          return 1
        fi
        case $action in
          modprobe) dest="$root_prefix/etc/modprobe.d/$target" ;;
          sysctl) dest="$root_prefix/etc/sysctl.d/$target" ;;
          udev | udev-once) dest="$root_prefix/etc/udev/rules.d/$target" ;;
        esac
        if [[ $action == "udev-once" && -f $dest ]]; then
          continue
        fi
        written=0
        _omarchy_quirk_write_file "$dest" "$value" written || return 1
        if (( written )); then
          echo "Applied hardware quirk: $id ($action -> $dest)"
        fi
        ;;
      cmdline)
        if [[ ! $target =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; then
          echo "Error: invalid hardware quirk cmdline group '$target' for '$id'" >&2
          return 1
        fi
        if (( EUID != 0 )) && [[ -n $root_prefix ]]; then
          current=$(OMARCHY_BOOT_LIMINE_DROPINS="${OMARCHY_BOOT_LIMINE_DROPINS:-$root_prefix/etc/limine-entry-tool.d}" \
            OMARCHY_BOOT_CMDLINE_DIR="${OMARCHY_BOOT_CMDLINE_DIR:-$root_prefix/etc/cmdline.d}" \
            omarchy-boot-cmdline get "$target" 2>/dev/null || true)
        else
          current=$(omarchy-boot-cmdline get "$target" 2>/dev/null || true)
        fi
        if [[ $current != "$value" ]]; then
          words=()
          read -ra words <<<"$value"
          if (( EUID != 0 )) && [[ -n $root_prefix ]]; then
            OMARCHY_BOOT_LIMINE_DROPINS="${OMARCHY_BOOT_LIMINE_DROPINS:-$root_prefix/etc/limine-entry-tool.d}" \
              OMARCHY_BOOT_CMDLINE_DIR="${OMARCHY_BOOT_CMDLINE_DIR:-$root_prefix/etc/cmdline.d}" \
              omarchy-boot-cmdline set "$target" "${words[@]}" || return 1
          else
            omarchy-boot-cmdline set "$target" "${words[@]}" || return 1
          fi
          echo "Applied hardware quirk: $id (cmdline -> $target)"
        fi
        ;;
      pkg)
        words=()
        read -ra words <<<"$value"
        OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${words[@]}" || return 1
        echo "Applied hardware quirk: $id (pkg -> $value)"
        ;;
      *)
        echo "Error: unknown hardware quirk action '$action' for '$id'" >&2
        return 1
        ;;
    esac
  done <"$quirks_file"
}

_omarchy_apply_hardware_quirks
