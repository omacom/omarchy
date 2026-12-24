# shellcheck shell=bash
#
# Omarchy-native GPU profile engine.
#
# Sourced by the GPU hardware leaves under install/hardware/<vendor>/ and by
# the tests. It only defines functions and constants: it never changes the
# system until omarchy_gpu_profile_apply is called, and it never changes the
# caller's shell options.
#
# The engine is vendor-scoped so AMD can be added without touching the Intel
# profile or the hardware pipeline: implement omarchy_gpu_profile_amd_plan,
# add an amd branch to omarchy_gpu_profile_plan, and add the vendor's managed
# environment text to omarchy_gpu_profile_env_content. Package installation,
# config ownership and removal are already vendor-agnostic.
#
# Intel facts are clean-room public facts recorded in NOTICE.md: PCI
# vendor/class/device IDs read from cached sysfs files (never lspci, which
# touches PCI config space and can resume runtime-suspended GPUs), Arch
# official package names, and the numeric Intel Media SDK device-ID list from
# the public CachyOS chwd hardware facts (commit
# 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86). No CachyOS code, TOML text or
# package is copied or installed.

# Intel Media SDK (libmfx) supports Broadwell through Ice Lake/Comet Lake
# class devices; newer iHD devices use the oneVPL runtime. Only numeric IDs
# are recorded here (see NOTICE.md for provenance). The set is applied only to
# devices whose VAAPI driver is intel-media-driver, so CherryView/Braswell
# (i965 only) never pulls an iHD-only media runtime.
OMARCHY_GPU_MEDIA_SDK_IDS="
  0a84 1602 1606 160a 160b 160d 160e 1612 1616 161a 161b 161d 161e 1622 1626 162a 162b 162d 162e 1632 1636 163a
  163b 163d 163e 1902 1906 190a 190b 190e 1912 1913 1915 1916 1917 191a 191b 191d 191e 1921 1923 1926 1927 192a
  192b 192d 1932 193a 193b 193d 1a84 1a85 22b0 22b1 22b2 22b3 3184 3185 3e90 3e91 3e92 3e93 3e94 3e96 3e98 3e99
  3e9a 3e9b 3e9c 3ea0 3ea1 3ea2 3ea3 3ea4 3ea5 3ea6 3ea7 3ea8 3ea9 5902 5906 5908 590a 590b 590e 5912 5913 5915
  5916 5917 591a 591b 591c 591d 591e 5921 5923 5926 5927 593b 5a40 5a41 5a42 5a44 5a49 5a4a 5a4c 5a50 5a51 5a52
  5a54 5a59 5a5a 5a5c 5a84 5a85 87c0 87ca 8a50 8a51 8a52 8a53 8a54 8a56 8a57 8a58 8a59 8a5a 8a5b 8a5c 8a5d 8a70
  8a71 9b21 9b41 9ba2 9ba4 9ba5 9ba8 9baa 9bac 9bc2 9bc4 9bc5 9bc6 9bc8 9bca 9bcc 9be6 9bf6
"

omarchy_gpu_profile_pci_path() {
  printf '%s\n' "${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}"
}

omarchy_gpu_profile_has_display_vendor() {
  local wanted=${1,,}
  local pci_path device vendor class

  wanted=${wanted#0x}
  pci_path=$(omarchy_gpu_profile_pci_path)

  for device in "$pci_path"/*; do
    [[ -d $device ]] || continue
    [[ -r $device/vendor && -r $device/class ]] || continue
    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    vendor=${vendor,,}
    vendor=${vendor#0x}
    class=${class,,}
    if [[ $vendor == "$wanted" && $class == 0x03* ]]; then
      return 0
    fi
  done
  return 1
}

# Any NVIDIA display-class device skips Intel's OpenCL/Rusticl pieces, matching
# the CachyOS Intel profile's NVIDIA guard (its NVIDIA OpenCL path owns them).
omarchy_gpu_profile_has_nvidia_display() {
  omarchy_gpu_profile_has_display_vendor 0x10de
}

omarchy_gpu_profile_has_amd_display() {
  omarchy_gpu_profile_has_display_vendor 0x1002
}

omarchy_gpu_profile_intel_media_sdk_id() {
  local id=${1,,}
  local ids=" ${OMARCHY_GPU_MEDIA_SDK_IDS//$'\n'/ } "

  id=${id#0x}
  [[ $id =~ ^[0-9a-f]+$ ]] || return 1
  [[ $ids == *" $id "* ]]
}

# True when the Intel display device can use Mesa's vulkan-intel (hasvk/anv,
# Gen7 Ivy Bridge and newer, plus non-Cedarview 0xbe1 Ponte Vecchio). Pre-Gen7
# IDs are frozen; gma500-bound Cedarview shares 0x0be1 with Ponte Vecchio and is
# excluded by its bound driver.
omarchy_gpu_profile_intel_device_has_vulkan() {
  local device=$1
  local device_id=${2,,}
  local driver=""

  device_id=${device_id#0x}
  if [[ -L $device/driver ]]; then
    driver=$(readlink "$device/driver" 2>/dev/null || true)
    if [[ ${driver##*/} == "gma500" ]]; then
      return 1
    fi
  fi
  case $device_id in
    7800 | 1240 | 7121 | 7123 | 7125 | 7126 | 7128 | 712a | 1132 | \
      3577 | 2562 | 3582 | 358e | 2572 | \
      2582 | 258a | 2592 | 2772 | 2776 | 2782 | 2792 | 27a2 | 27a6 | 27ae | \
      29b2 | 29b3 | 29c2 | 29c3 | 29d2 | 29d3 | a001 | a002 | a011 | a012 | \
      2972 | 2973 | 2982 | 2983 | 2992 | 2993 | 29a2 | 29a3 | 2a02 | 2a03 | 2a12 | 2a13 | \
      2a42 | 2a43 | 2e02 | 2e03 | 2e12 | 2e13 | 2e22 | 2e23 | 2e32 | 2e33 | 2e42 | 2e43 | 2e92 | 2e93 | \
      0042 | 0046 | 004a | \
      0102 | 0106 | 010a | 0112 | 0116 | 0122 | 0126 | \
      0be[2346-9a-f] | 8108 | 8109 | 2e5b | 080d | 08cf | 410[0-9a-f] | 8182)
      return 1
      ;;
  esac
  return 0
}

omarchy_gpu_profile_intel_plan() {
  local pci_path device vendor class device_id bdf vaapi_driver
  local present=0 nvidia_display=0 amd_display=0 opencl_enabled=0 opencl_env_enabled=0
  local need_ihd=0 need_i965=0 need_sdk=0 need_vpl=0 has_vulkan=0
  local devices=""
  local vulkan_driver=""
  local etc_dir=${OMARCHY_GPU_PROFILE_ETC_DIR:-/etc}
  local env_file=$etc_dir/environment.d/30-omarchy-intel-opencl.conf
  local -a vaapi_drivers=() media_runtimes=() packages=()

  pci_path=$(omarchy_gpu_profile_pci_path)

  for device in "$pci_path"/*; do
    [[ -d $device ]] || continue
    [[ -r $device/vendor && -r $device/class ]] || continue

    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    vendor=${vendor,,}
    class=${class,,}

    if [[ $vendor == "0x10de" && $class == 0x03* ]]; then
      nvidia_display=1
      continue
    fi
    if [[ $vendor == "0x1002" && $class == 0x03* ]]; then
      amd_display=1
      continue
    fi
    [[ $vendor == "0x8086" && $class == 0x03* ]] || continue
    [[ -r $device/device ]] || continue

    device_id=$(<"$device/device")
    device_id=${device_id,,}
    [[ $device_id =~ ^0x[0-9a-f]+$ ]] || continue

    bdf=${device##*/}
    present=1
    vaapi_driver=""
    if vaapi_driver=$(omarchy-hw-intel-vaapi-driver --for-device "$device_id" 2>/dev/null); then
      :
    else
      vaapi_driver=""
    fi

    if [[ $vaapi_driver == "intel-media-driver" ]]; then
      need_ihd=1
      if omarchy_gpu_profile_intel_media_sdk_id "$device_id"; then
        need_sdk=1
      else
        need_vpl=1
      fi
    elif [[ $vaapi_driver == "libva-intel-driver" ]]; then
      need_i965=1
    else
      vaapi_driver=""
    fi

    if omarchy_gpu_profile_intel_device_has_vulkan "$device" "$device_id"; then
      has_vulkan=1
    fi

    devices+="${devices:+ }${bdf}=${vendor}:${device_id}(${vaapi_driver:-none})"
  done

  if ((present)); then
    ((nvidia_display)) || opencl_enabled=1
    if ((opencl_enabled && !amd_display && need_ihd)); then
      opencl_env_enabled=1
    fi

    packages+=(mesa)
    if ((has_vulkan)); then
      vulkan_driver=vulkan-intel
      packages+=(vulkan-intel)
    fi
    if ((need_ihd || need_i965)); then
      packages+=(gst-plugin-va)
    fi
    packages+=(linux-firmware-intel)

    if ((need_ihd)); then
      vaapi_drivers+=(intel-media-driver)
    fi
    if ((need_i965)); then
      vaapi_drivers+=(libva-intel-driver)
    fi
    if ((need_sdk)); then
      media_runtimes+=(intel-media-sdk)
    fi
    if ((need_vpl)); then
      media_runtimes+=(libvpl vpl-gpu-rt)
    fi
    if ((${#vaapi_drivers[@]} > 0)); then
      packages+=("${vaapi_drivers[@]}")
    fi
    if ((${#media_runtimes[@]} > 0)); then
      packages+=("${media_runtimes[@]}")
    fi
    if ((opencl_enabled)); then
      packages+=(opencl-mesa)
    fi
  fi

  printf 'vendor intel\n'
  printf 'present %s\n' "$present"
  printf 'amd_display %s\n' "$amd_display"
  printf 'devices %s\n' "$devices"
  printf 'nvidia_display %s\n' "$nvidia_display"
  printf 'vaapi_drivers %s\n' "${vaapi_drivers[*]}"
  printf 'media_runtimes %s\n' "${media_runtimes[*]}"
  printf 'vulkan_driver %s\n' "$vulkan_driver"
  printf 'opencl_enabled %s\n' "$opencl_enabled"
  printf 'opencl_env %s\n' "$opencl_env_enabled"
  printf 'env_file %s\n' "$env_file"
  printf 'packages %s\n' "${packages[*]}"
}

omarchy_gpu_profile_intel_has_vulkan() {
  local pci_path device vendor class device_id

  pci_path=$(omarchy_gpu_profile_pci_path)
  for device in "$pci_path"/*; do
    [[ -d $device ]] || continue
    [[ -r $device/vendor && -r $device/class && -r $device/device ]] || continue
    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    device_id=$(<"$device/device")
    vendor=${vendor,,}
    class=${class,,}
    [[ $vendor == "0x8086" && $class == 0x03* ]] || continue
    if omarchy_gpu_profile_intel_device_has_vulkan "$device" "$device_id"; then
      return 0
    fi
  done
  return 1
}

omarchy_gpu_profile_plan() {
  local vendor=${1:-}

  case $vendor in
    intel)
      omarchy_gpu_profile_intel_plan
      ;;
    *)
      echo "Error: unknown GPU profile vendor '${vendor:-}'" >&2
      return 1
      ;;
  esac
}

omarchy_gpu_profile_intel_env_content() {
  printf '%s\n' \
    '# Managed by Omarchy Intel GPU profile. Do not edit.' \
    '# RUSTICL_ENABLE forces Mesa Rusticl to use the Iris OpenCL driver.' \
    'RUSTICL_ENABLE=iris'
}

omarchy_gpu_profile_env_content() {
  local vendor=${1:-}

  case $vendor in
    intel)
      omarchy_gpu_profile_intel_env_content
      ;;
    *)
      echo "Error: unknown GPU profile vendor '${vendor:-}'" >&2
      return 1
      ;;
  esac
}

omarchy_gpu_profile_write_managed_file() {
  local file=$1 content=$2 dir tmp

  if [[ -f $file && ! -L $file ]] && [[ $(<"$file") == "$content" ]]; then
    return 0
  fi
  dir=$(dirname -- "$file")
  mkdir -p -- "$dir" || return 1
  tmp=$(mktemp "$dir/.omarchy-gpu-profile.XXXXXX") || return 1
  if ! printf '%s\n' "$content" >"$tmp"; then
    rm -f -- "$tmp"
    return 1
  fi
  if ! chmod 0644 "$tmp"; then
    rm -f -- "$tmp"
    return 1
  fi
  if ! mv -f -- "$tmp" "$file"; then
    rm -f -- "$tmp"
    return 1
  fi
}

# Applies a vendor profile. Packages are queued through omarchy-pkg-add the
# same way every hardware leaf queues them. The profile owns only its named
# environment file: it writes it when its OpenCL/Rusticl path is enabled and
# removes that file when it no longer applies (NVIDIA present or no vendor GPU),
# leaving unrelated configuration untouched.
omarchy_gpu_profile_apply() {
  local vendor=${1:-}
  local plan key value present=0 opencl_enabled=0 opencl_env_enabled=0 package_specs="" env_file=""
  local content=""
  local -a package_list=()

  plan=$(omarchy_gpu_profile_plan "$vendor") || return 1
  while IFS=' ' read -r key value; do
    case $key in
      present) present=$value ;;
      opencl_enabled) opencl_enabled=$value ;;
      opencl_env) opencl_env_enabled=$value ;;
      env_file) env_file=$value ;;
      packages) package_specs=$value ;;
    esac
  done <<<"$plan"

  if ((present)); then
    if [[ -n $package_specs ]]; then
      read -r -a package_list <<<"$package_specs"
      OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${package_list[@]}" || return 1
    fi
    if ((opencl_enabled && opencl_env_enabled)) && [[ -n $env_file ]]; then
      content=$(omarchy_gpu_profile_env_content "$vendor") || return 1
      omarchy_gpu_profile_write_managed_file "$env_file" "$content" || return 1
    elif [[ -n $env_file && (-e $env_file || -L $env_file) ]]; then
      rm -f -- "$env_file" || return 1
    fi
  elif [[ -n $env_file && (-e $env_file || -L $env_file) ]]; then
    rm -f -- "$env_file" || return 1
  fi
  return 0
}
