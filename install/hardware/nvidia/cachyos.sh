# shellcheck shell=bash
#
# Opt-in CachyOS NVIDIA GPU backend.
#
# Sourced by install/hardware/nvidia.sh when OMARCHY_GPU_BACKEND=cachyos and by
# bin/omarchy-gpu-backend. It owns every CachyOS-specific side effect: preflight,
# backups, keyring/repository bootstrap, package install and lockstep checks,
# driver drop-ins, boot pipeline rebuild, preferred-kernel switch and rollback.
# Stock arch behavior never sources this file.
#
# The implementation is clean-room shell written from public facts recorded in
# NOTICE.md and docs/cachyos-gpu.md. No CachyOS code, hooks, PKGBUILD text or
# packages are copied or installed. All repository changes are opt-in and are
# appended after [omarchy] and the Arch repositories.

omarchy_cachyos_gpu_paths() {
  local etc=${OMARCHY_GPU_ETC_DIR:-/etc}
  local var=${OMARCHY_GPU_VAR_DIR:-/var/lib/omarchy/gpu-backend}
  local boot_var=${OMARCHY_GPU_BOOT_VAR_DIR:-/var/lib/omarchy/boot}
  local boot_mount=${OMARCHY_GPU_BOOT_MOUNT_DIR:-/boot}
  local modules=${OMARCHY_GPU_MODULES_DIR:-/usr/lib/modules}
  local pacman_sync=${OMARCHY_GPU_PACMAN_SYNC_DIR:-/var/lib/pacman/sync}
  local gnupg=${OMARCHY_GPU_GNUPG_DIR:-/etc/pacman.d/gnupg}
  local acpi=${OMARCHY_GPU_ACPI_DEVICES_DIR:-/sys/bus/acpi/devices}

  OMARCHY_GPU_ETC=${etc%/}
  OMARCHY_GPU_VAR=${var%/}
  OMARCHY_GPU_BOOT_VAR=${boot_var%/}
  OMARCHY_GPU_BOOT_MOUNT=${boot_mount%/}
  OMARCHY_GPU_MODULES=${modules%/}
  OMARCHY_GPU_PACMAN_SYNC=${pacman_sync%/}
  OMARCHY_GPU_GNUPG=${gnupg%/}
  OMARCHY_GPU_ACPI=${acpi%/}
  OMARCHY_GPU_LOG_FILE=${OMARCHY_GPU_LOG_FILE:-/var/log/omarchy-gpu-backend.log}
  OMARCHY_GPU_LOCK_FILE=${OMARCHY_GPU_LOCK_FILE:-$OMARCHY_GPU_VAR/lock}
  OMARCHY_GPU_PACMAN_CONF=$OMARCHY_GPU_ETC/pacman.conf
  OMARCHY_GPU_REPO_FILE=$OMARCHY_GPU_ETC/pacman.d/omarchy-cachyos-repos.conf
  OMARCHY_GPU_MARKER=$OMARCHY_GPU_ETC/omarchy/gpu-backend
  OMARCHY_GPU_STATE_FILE=$OMARCHY_GPU_VAR/state
  OMARCHY_GPU_BACKUP_ROOT=$OMARCHY_GPU_VAR/backups
  OMARCHY_GPU_MKINITCPIO_DIR=$OMARCHY_GPU_ETC/mkinitcpio.conf.d
  OMARCHY_GPU_NVIDIA_DROPIN=$OMARCHY_GPU_MKINITCPIO_DIR/nvidia.conf
  OMARCHY_GPU_MODPROBE_FILE=$OMARCHY_GPU_ETC/modprobe.d/nvidia.conf
}

omarchy_cachyos_log_write() {
  local formatted
  printf -v formatted '[%(%Y-%m-%d %H:%M:%S)T] %s' -1 "$1"
  mkdir -p "$(dirname "$OMARCHY_GPU_LOG_FILE")" 2>/dev/null || true
  printf '%s\n' "$formatted" >>"$OMARCHY_GPU_LOG_FILE" 2>/dev/null || true
}

omarchy_cachyos_message() {
  omarchy_cachyos_log_write "$*"
  printf '%s\n' "$*"
}

omarchy_cachyos_warn() {
  omarchy_cachyos_log_write "Warning: $*"
  printf 'Warning: %s\n' "$*" >&2
}

omarchy_cachyos_error() {
  omarchy_cachyos_log_write "Error: $*"
  printf 'Error: %s\n' "$*" >&2
}

omarchy_cachyos_lock() {
  mkdir -p "$OMARCHY_GPU_VAR"
  if command -v flock >/dev/null 2>&1; then
    exec 9>"$OMARCHY_GPU_LOCK_FILE"
    if ! flock -w "${OMARCHY_GPU_LOCK_WAIT:-60}" 9; then
      omarchy_cachyos_error "another GPU backend operation is still running"
      return 1
    fi
    OMARCHY_GPU_LOCK_FD=1
  else
    local lockdir=$OMARCHY_GPU_LOCK_FILE.d tries=0
    until mkdir "$lockdir" 2>/dev/null; do
      ((tries < 60)) || {
        omarchy_cachyos_error "another GPU backend operation is still running"
        return 1
      }
      tries=$((tries + 1))
      sleep 1
    done
    OMARCHY_GPU_LOCK_DIR=$lockdir
  fi
}

omarchy_cachyos_unlock() {
  if [[ -n ${OMARCHY_GPU_LOCK_DIR:-} ]]; then
    rmdir "$OMARCHY_GPU_LOCK_DIR" 2>/dev/null || true
    OMARCHY_GPU_LOCK_DIR=""
  fi
  if [[ ${OMARCHY_GPU_LOCK_FD:-0} == "1" ]]; then
    exec 9>&-
    OMARCHY_GPU_LOCK_FD=0
  fi
}

declare -gA OMARCHY_GPU_STATE=()
declare -ga OMARCHY_GPU_STATE_ORDER=()

omarchy_cachyos_state_load() {
  local file=${1:-$OMARCHY_GPU_STATE_FILE}
  local line key value

  OMARCHY_GPU_STATE=()
  OMARCHY_GPU_STATE_ORDER=()
  [[ -f $file && ! -L $file ]] || return 0
  while IFS='=' read -r key value || [[ -n $key ]]; do
    [[ -n $key ]] || continue
    if [[ -z ${OMARCHY_GPU_STATE[$key]+x} ]]; then
      OMARCHY_GPU_STATE_ORDER+=("$key")
    fi
    OMARCHY_GPU_STATE[$key]=$value
  done <"$file"
}

omarchy_cachyos_state_save() {
  local file=$OMARCHY_GPU_STATE_FILE
  local key tmp

  mkdir -p "$(dirname "$file")"
  tmp=$(mktemp "${file}.XXXXXX")
  for key in "${OMARCHY_GPU_STATE_ORDER[@]}"; do
    printf '%s=%s\n' "$key" "${OMARCHY_GPU_STATE[$key]:-}"
  done >"$tmp"
  chmod 0644 "$tmp"
  mv -f "$tmp" "$file"
}

omarchy_cachyos_state_set() {
  local key=$1 value=${2:-}

  if [[ -z ${OMARCHY_GPU_STATE[$key]+x} ]]; then
    OMARCHY_GPU_STATE_ORDER+=("$key")
  fi
  OMARCHY_GPU_STATE[$key]=$value
  omarchy_cachyos_state_save
}

omarchy_cachyos_state_get() {
  local key=$1

  printf '%s\n' "${OMARCHY_GPU_STATE[$key]:-}"
}

omarchy_cachyos_pacman() {
  pacman --config "$OMARCHY_GPU_PACMAN_CONF" "$@"
}

omarchy_cachyos_pacman_conf() {
  pacman-conf --config "$OMARCHY_GPU_PACMAN_CONF" "$@"
}

omarchy_cachyos_pkg_present() {
  pacman -Q -- "$1" &>/dev/null
}

omarchy_cachyos_pkg_version() {
  pacman -Q -- "$1" 2>/dev/null | awk 'NR == 1 { print $2 }'
}

omarchy_cachyos_key_listing() {
  gpg --homedir "$OMARCHY_GPU_GNUPG" --no-permission-warning --batch --with-colons --list-keys "$1" 2>/dev/null || true
}

omarchy_cachyos_key_trusted() {
  local fpr=$1 listing

  listing=$(omarchy_cachyos_key_listing "$fpr")
  omarchy_gpu_key_fingerprint_present "$listing" "$fpr" &&
    omarchy_gpu_key_output_trusted "$listing"
}

omarchy_cachyos_key_present() {
  local fpr=$1 listing

  listing=$(omarchy_cachyos_key_listing "$fpr")
  omarchy_gpu_key_fingerprint_present "$listing" "$fpr"
}

omarchy_cachyos_cleanup_tmp() {
  if [[ -n ${OMARCHY_GPU_KEY_TMPDIR:-} && -d $OMARCHY_GPU_KEY_TMPDIR ]]; then
    rm -rf "$OMARCHY_GPU_KEY_TMPDIR"
  fi
  OMARCHY_GPU_KEY_TMPDIR=""
  OMARCHY_GPU_KEY_FILE=""
}

omarchy_cachyos_fetch_and_verify_key() {
  local tmpdir file actual listing

  tmpdir=$(mktemp -d)
  chmod 0700 "$tmpdir"
  OMARCHY_GPU_KEY_TMPDIR=$tmpdir
  file=$tmpdir/cachyos.gpg
  OMARCHY_GPU_KEY_FILE=$file

  if ! curl -fsSL --proto '=https' --tlsv1.2 --max-time "${OMARCHY_GPU_NET_TIMEOUT:-30}" \
    --output "$file" "$OMARCHY_GPU_CACHYOS_KEY_URL"; then
    omarchy_cachyos_error "could not fetch the pinned CachyOS signing key from $OMARCHY_GPU_CACHYOS_KEY_URL"
    omarchy_cachyos_cleanup_tmp
    return 1
  fi
  if ! actual=$(sha512sum "$file" 2>/dev/null | awk 'NR == 1 { print $1 }') || [[ -z $actual ]]; then
    omarchy_cachyos_error "could not compute the SHA-512 of the fetched CachyOS signing key"
    omarchy_cachyos_cleanup_tmp
    return 1
  fi
  if [[ $actual != "$OMARCHY_GPU_CACHYOS_KEY_SHA512" ]]; then
    omarchy_cachyos_error "CachyOS signing key SHA-512 mismatch (expected $OMARCHY_GPU_CACHYOS_KEY_SHA512, got $actual); refusing to import"
    omarchy_cachyos_cleanup_tmp
    return 1
  fi
  listing=$(gpg --batch --with-colons --import-options show-only --import "$file" 2>/dev/null || true)
  if ! omarchy_gpu_key_fingerprint_present "$listing" "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
    omarchy_cachyos_error "fetched CachyOS signing key does not carry the pinned fingerprint $OMARCHY_GPU_CACHYOS_KEY_FPR; refusing to import"
    omarchy_cachyos_cleanup_tmp
    return 1
  fi
  return 0
}

omarchy_cachyos_prepare_key() {
  OMARCHY_GPU_KEY_PRESENT_BEFORE=0
  OMARCHY_GPU_KEY_TRUSTED_BEFORE=0
  OMARCHY_GPU_KEY_TMPDIR=""
  OMARCHY_GPU_KEY_FILE=""

  if omarchy_cachyos_key_present "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
    OMARCHY_GPU_KEY_PRESENT_BEFORE=1
  fi
  if omarchy_cachyos_key_trusted "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
    OMARCHY_GPU_KEY_TRUSTED_BEFORE=1
    return 0
  fi
  omarchy_cachyos_fetch_and_verify_key || return 1
  return 0
}

omarchy_cachyos_check_network() {
  local url

  for url in \
    "$OMARCHY_GPU_CACHYOS_MIRROR_CDN77/x86_64/cachyos/cachyos.db" \
    "$OMARCHY_GPU_CACHYOS_MIRROR_DOWNLOAD/x86_64/cachyos/cachyos.db"; do
    if curl -fsSI --max-time "${OMARCHY_GPU_NET_TIMEOUT:-15}" "$url" >/dev/null 2>&1; then
      return 0
    fi
  done
  omarchy_cachyos_error "CachyOS mirrors $OMARCHY_GPU_CACHYOS_MIRROR_CDN77 and $OMARCHY_GPU_CACHYOS_MIRROR_DOWNLOAD are unreachable; no changes made"
  return 1
}

omarchy_cachyos_check_free_space() {
  local min_mib=${OMARCHY_GPU_MIN_FREE_MIB:-2048}
  local path=${OMARCHY_GPU_FREE_SPACE_PATH:-/}
  local avail_mib

  avail_mib=$(df -Pk "$path" 2>/dev/null | awk 'NR == 2 { print int($4 / 1024) }')
  if [[ ! $avail_mib =~ ^[0-9]+$ ]]; then
    omarchy_cachyos_error "could not determine free space on $path"
    return 1
  fi
  if ((avail_mib < min_mib)); then
    omarchy_cachyos_error "only ${avail_mib} MiB free on $path; at least ${min_mib} MiB is required for the CachyOS GPU backend"
    return 1
  fi
  return 0
}

omarchy_cachyos_installed_kernels() {
  local file pkgbase kver dir
  local -a all=() owned=()

  for file in "$OMARCHY_GPU_MODULES"/*/pkgbase; do
    [[ -f $file ]] || continue
    pkgbase=$(omarchy_gpu_trim "$(<"$file")")
    kver=$(basename "$(dirname "$file")")
    [[ -n $pkgbase ]] || continue
    all+=("$pkgbase $kver")
    dir=$OMARCHY_GPU_MODULES/$kver
    if omarchy_cachyos_pacman -Qo -- "$dir/modules.builtin" &>/dev/null; then
      owned+=("$pkgbase $kver")
    fi
  done
  ((${#owned[@]})) || owned=("${all[@]}")
  ((${#owned[@]})) || return 0
  printf '%s\n' "${owned[@]}"
}

omarchy_cachyos_check_kernel_coverage() {
  local pkgbase kver found_omarchy=0 found=0

  while read -r pkgbase kver; do
    [[ -n $pkgbase ]] || continue
    found=1
    case $pkgbase in
      linux-omarchy)
        found_omarchy=1
        ;;
      linux-cachyos)
        ;;
      *)
        omarchy_cachyos_error "installed kernel '$pkgbase' ($kver) has no prebuilt NVIDIA module plan; refusing to write early NVIDIA modules that would break its boot image"
        return 1
        ;;
    esac
  done < <(omarchy_cachyos_installed_kernels)

  if ((found == 0)); then
    omarchy_cachyos_error "no installed kernel was found under $OMARCHY_GPU_MODULES; refusing to change the GPU backend"
    return 1
  fi
  if ((found_omarchy == 0)); then
    omarchy_cachyos_error "linux-omarchy is not installed; the CachyOS backend requires it as the signed fallback kernel"
    return 1
  fi
  return 0
}

omarchy_cachyos_check_package_conflicts() {
  local branch=$1 pkg
  local -a dkms_packages=(nvidia-open-dkms nvidia-580xx-dkms nvidia-580xx-open-dkms)
  local -a opposite=()

  for pkg in "${dkms_packages[@]}"; do
    if omarchy_cachyos_pkg_present "$pkg"; then
      omarchy_cachyos_error "DKMS NVIDIA package '$pkg' is installed; remove it before using the CachyOS backend"
      return 1
    fi
  done

  if [[ $branch == "open" ]]; then
    opposite=(nvidia-580xx-utils linux-omarchy-nvidia-580xx)
  else
    opposite=(nvidia-utils linux-omarchy-nvidia-open)
  fi
  for pkg in "${opposite[@]}"; do
    if omarchy_cachyos_pkg_present "$pkg"; then
      omarchy_cachyos_error "opposite NVIDIA branch package '$pkg' is installed; refusing to mix driver branches (rollback or clean up first)"
      return 1
    fi
  done
  return 0
}

omarchy_cachyos_parse_plan() {
  local key value

  OMARCHY_GPU_PLAN_TIER_REPO=""
  OMARCHY_GPU_PLAN_MIRRORLIST_PACKAGES=()
  OMARCHY_GPU_PLAN_REPO_SECTIONS=()
  OMARCHY_GPU_PLAN_KERNEL=""
  OMARCHY_GPU_PLAN_MODULE=""
  OMARCHY_GPU_PLAN_FALLBACK=""
  OMARCHY_GPU_PLAN_DRIVER=""
  OMARCHY_GPU_PLAN_INSTALL=()
  OMARCHY_GPU_PLAN_FORBIDDEN=()

  while read -r key value; do
    case $key in
      tier_repo) OMARCHY_GPU_PLAN_TIER_REPO=$value ;;
      tier_mirrorlist) ;;
      mirrorlist_packages) read -ra OMARCHY_GPU_PLAN_MIRRORLIST_PACKAGES <<<"$value" ;;
      repo_sections) read -ra OMARCHY_GPU_PLAN_REPO_SECTIONS <<<"$value" ;;
      kernel_package) OMARCHY_GPU_PLAN_KERNEL=$value ;;
      module_package) OMARCHY_GPU_PLAN_MODULE=$value ;;
      fallback_package) OMARCHY_GPU_PLAN_FALLBACK=$value ;;
      driver_userspace_package) OMARCHY_GPU_PLAN_DRIVER=$value ;;
      install_packages) read -ra OMARCHY_GPU_PLAN_INSTALL <<<"$value" ;;
      forbidden_packages) read -ra OMARCHY_GPU_PLAN_FORBIDDEN <<<"$value" ;;
      *) return 1 ;;
    esac
  done < <(omarchy_gpu_package_plan "$1" "$2")

  [[ -n $OMARCHY_GPU_PLAN_TIER_REPO && -n $OMARCHY_GPU_PLAN_KERNEL && -n $OMARCHY_GPU_PLAN_MODULE &&
    -n $OMARCHY_GPU_PLAN_FALLBACK && -n $OMARCHY_GPU_PLAN_DRIVER ]] || return 1
}

omarchy_cachyos_arch_path_for_repo() {
  case $1 in
    cachyos) echo x86_64 ;;
    cachyos-v3) echo x86_64_v3 ;;
    cachyos-v4 | cachyos-znver4) echo x86_64_v4 ;;
    *) return 1 ;;
  esac
}

omarchy_cachyos_verify_repo_order() {
  local actual_output expected_sections expected_count actual_count offset i repo arch_path server_output server
  local -a actual=()

  actual_output=$(omarchy_cachyos_pacman_conf --repo-list) || {
    omarchy_cachyos_error "pacman-conf could not read $OMARCHY_GPU_PACMAN_CONF"
    return 1
  }
  mapfile -t actual <<<"$actual_output"
  expected_sections=("${OMARCHY_GPU_PLAN_REPO_SECTIONS[@]}")
  expected_count=${#expected_sections[@]}
  actual_count=${#actual[@]}
  if ((actual_count < expected_count)); then
    omarchy_cachyos_error "configured repositories are missing the CachyOS sections"
    return 1
  fi
  offset=$((actual_count - expected_count))
  for ((i = 0; i < expected_count; i++)); do
    if [[ ${actual[offset + i]} != "${expected_sections[i]}" ]]; then
      omarchy_cachyos_error "CachyOS repositories are not at the bottom in the planned order (expected ${expected_sections[*]})"
      return 1
    fi
  done
  for ((i = 0; i < offset; i++)); do
    if [[ ${actual[i]} == cachyos* ]]; then
      omarchy_cachyos_error "CachyOS repository '${actual[i]}' appears above Omarchy/Arch repositories"
      return 1
    fi
  done
  for repo in omarchy core extra multilib; do
    local found_index=-1
    for ((i = 0; i < offset; i++)); do
      if [[ ${actual[i]} == "$repo" ]]; then
        found_index=$i
        break
      fi
    done
    if ((found_index >= 0 && found_index >= offset)); then
      omarchy_cachyos_error "repository '$repo' must precede the CachyOS repositories"
      return 1
    fi
  done

  arch_path=$(omarchy_cachyos_arch_path_for_repo "$OMARCHY_GPU_PLAN_TIER_REPO") || return 1
  if command -v pacman-conf >/dev/null 2>&1; then
    server_output=$(omarchy_cachyos_pacman_conf --repo="$OMARCHY_GPU_PLAN_TIER_REPO" Server 2>/dev/null || true)
    server=$(printf '%s\n' "$server_output" | awk 'NF { print; exit }')
    if [[ -z $server || $server != *"/repo/${arch_path}/${OMARCHY_GPU_PLAN_TIER_REPO}"* || $server == *"\$arch"* ]]; then
      omarchy_cachyos_error "mirrorlist expansion for ${OMARCHY_GPU_PLAN_TIER_REPO} did not yield /repo/${arch_path}/${OMARCHY_GPU_PLAN_TIER_REPO} (got '${server:-none}')"
      return 1
    fi
  fi
  return 0
}

omarchy_cachyos_pacman_plan_closure() {
  local line repo name version forbidden
  local -a closure=()

  mapfile -t closure < <(omarchy_cachyos_pacman -Sp --print-format '%r %n %v' -- "${OMARCHY_GPU_PLAN_INSTALL[@]}") || {
    omarchy_cachyos_error "pacman could not resolve the planned package transaction"
    return 1
  }
  ((${#closure[@]} > 0)) || {
    omarchy_cachyos_error "pacman resolved an empty package transaction"
    return 1
  }
  for line in "${closure[@]}"; do
    read -r repo name version <<<"$line"
    [[ -n $name ]] || continue
    [[ -n $version ]] || {
      omarchy_cachyos_error "pacman returned an incomplete resolution line: $line"
      return 1
    }
    for forbidden in "${OMARCHY_GPU_PLAN_FORBIDDEN[@]}"; do
      if [[ $name == "$forbidden" ]]; then
        omarchy_cachyos_error "resolved transaction unexpectedly includes forbidden CachyOS package '$name'; aborting"
        return 1
      fi
    done
    case $name in
      nvidia-open-dkms | nvidia-580xx-dkms | nvidia-580xx-open-dkms | nvidia-470xx-* | nvidia-390xx-*)
        omarchy_cachyos_error "resolved transaction unexpectedly includes DKMS/legacy NVIDIA package '$name'; aborting"
        return 1
        ;;
      pacman)
        if [[ $repo == cachyos* ]]; then
          omarchy_cachyos_error "pacman would be taken from CachyOS repository '$repo' instead of Arch/Omarchy; aborting"
          return 1
        fi
        ;;
    esac
  done
  local pacman_line
  pacman_line=$(omarchy_cachyos_pacman -Sddp --print-format '%r %n %v' -- pacman) || {
    omarchy_cachyos_error "could not verify the pacman repository owner"
    return 1
  }
  read -r repo _ _ <<<"$pacman_line"
  if [[ $repo == cachyos* ]]; then
    omarchy_cachyos_error "pacman resolves from CachyOS repository '$repo'; refusing to replace Arch's pacman"
    return 1
  fi
  return 0
}

omarchy_cachyos_parse_pkg_info() {
  local package=$1 info

  OMARCHY_GPU_PKG_INFO_VERSION=""
  OMARCHY_GPU_PKG_INFO_DEPS=""
  info=$(omarchy_cachyos_pacman -Si -- "$package" 2>/dev/null) || return 1
  OMARCHY_GPU_PKG_INFO_VERSION=$(printf '%s\n' "$info" | awk -F': ' '$1 ~ /^Version/ { print $2; exit }')
  OMARCHY_GPU_PKG_INFO_DEPS=$(printf '%s\n' "$info" | awk -F': ' '$1 ~ /^Depends On/ { print $2; exit }')
  [[ -n $OMARCHY_GPU_PKG_INFO_VERSION ]] || return 1
  return 0
}

# True when a pacman candidate version satisfies a dependency constraint.
# Real pacman %v always carries pkgrel, while module/fallback Depends may pin
# only pkgver (for example nvidia-utils=620.85.02). A constraint that names a
# pkgrel requires exact equality; otherwise compare pkgver only.
omarchy_cachyos_dep_version_matches() {
  local candidate=$1 constraint=$2

  if [[ $constraint == *-* ]]; then
    [[ $candidate == "$constraint" ]]
  else
    [[ ${candidate%-*} == "$constraint" ]]
  fi
}

omarchy_cachyos_check_lockstep() {
  local kernel_line module_line driver_line fallback_line
  local kernel_repo kernel_name kernel_version
  local module_repo module_name module_version
  local driver_repo driver_name driver_version
  local fallback_repo fallback_name fallback_version
  local module_info_version module_deps fallback_info_version fallback_deps
  local dep dep_kernel="" dep_userspace="" fallback_dep_kernel="" fallback_dep_userspace=""
  local installed_omarchy installed_driver="" installed_fallback="" installed_kernel="" installed_module=""

  kernel_line=$(omarchy_cachyos_pacman -Sddp --print-format '%r %n %v' -- "$OMARCHY_GPU_PLAN_KERNEL") || {
    omarchy_cachyos_error "could not resolve candidate $OMARCHY_GPU_PLAN_KERNEL"
    return 1
  }
  module_line=$(omarchy_cachyos_pacman -Sddp --print-format '%r %n %v' -- "$OMARCHY_GPU_PLAN_MODULE") || {
    omarchy_cachyos_error "could not resolve candidate $OMARCHY_GPU_PLAN_MODULE"
    return 1
  }
  driver_line=$(omarchy_cachyos_pacman -Sddp --print-format '%r %n %v' -- "$OMARCHY_GPU_PLAN_DRIVER") || {
    omarchy_cachyos_error "could not resolve candidate $OMARCHY_GPU_PLAN_DRIVER"
    return 1
  }
  fallback_line=$(omarchy_cachyos_pacman -Sddp --print-format '%r %n %v' -- "$OMARCHY_GPU_PLAN_FALLBACK") || {
    omarchy_cachyos_error "could not resolve candidate $OMARCHY_GPU_PLAN_FALLBACK"
    return 1
  }
  read -r kernel_repo kernel_name kernel_version <<<"$kernel_line"
  read -r module_repo module_name module_version <<<"$module_line"
  read -r driver_repo driver_name driver_version <<<"$driver_line"
  read -r fallback_repo fallback_name fallback_version <<<"$fallback_line"

  [[ $kernel_name == "$OMARCHY_GPU_PLAN_KERNEL" && $module_name == "$OMARCHY_GPU_PLAN_MODULE" &&
    $driver_name == "$OMARCHY_GPU_PLAN_DRIVER" && $fallback_name == "$OMARCHY_GPU_PLAN_FALLBACK" ]] || {
    omarchy_cachyos_error "package resolution returned unexpected names (kernel=$kernel_name module=$module_name driver=$driver_name fallback=$fallback_name)"
    return 1
  }
  if [[ $kernel_repo != "$OMARCHY_GPU_PLAN_TIER_REPO" || $module_repo != "$OMARCHY_GPU_PLAN_TIER_REPO" ]]; then
    omarchy_cachyos_error "kernel ($kernel_repo $kernel_version) and module ($module_repo $module_version) must both come from $OMARCHY_GPU_PLAN_TIER_REPO"
    return 1
  fi
  if [[ $kernel_version != "$module_version" ]]; then
    omarchy_cachyos_error "tier skew: $OMARCHY_GPU_PLAN_KERNEL is $kernel_version but $OMARCHY_GPU_PLAN_MODULE is $module_version in $OMARCHY_GPU_PLAN_TIER_REPO; refusing to install mismatched packages"
    return 1
  fi
  if [[ $driver_repo == cachyos* ]]; then
    omarchy_cachyos_error "userspace $OMARCHY_GPU_PLAN_DRIVER resolves from CachyOS repository '$driver_repo' ($driver_version); shared names must stay on Omarchy/Arch (fail closed)"
    return 1
  fi
  if [[ $fallback_repo != "omarchy" ]]; then
    omarchy_cachyos_error "signed fallback $OMARCHY_GPU_PLAN_FALLBACK must resolve from [omarchy], got '$fallback_repo'"
    return 1
  fi

  omarchy_cachyos_parse_pkg_info "$OMARCHY_GPU_PLAN_MODULE" || {
    omarchy_cachyos_error "could not read dependencies for $OMARCHY_GPU_PLAN_MODULE"
    return 1
  }
  module_info_version=$OMARCHY_GPU_PKG_INFO_VERSION
  module_deps=$OMARCHY_GPU_PKG_INFO_DEPS
  if [[ $module_info_version != "$module_version" ]]; then
    omarchy_cachyos_error "candidate $OMARCHY_GPU_PLAN_MODULE version changed between queries ($module_version vs $module_info_version)"
    return 1
  fi
  for dep in $module_deps; do
    case $dep in
      "$OMARCHY_GPU_PLAN_KERNEL"=*) dep_kernel=${dep#*=} ;;
      "$OMARCHY_GPU_PLAN_DRIVER"=*) dep_userspace=${dep#*=} ;;
    esac
  done
  if [[ -z $dep_kernel ]] || ! omarchy_cachyos_dep_version_matches "$kernel_version" "$dep_kernel"; then
    omarchy_cachyos_error "$OMARCHY_GPU_PLAN_MODULE depends on $OMARCHY_GPU_PLAN_KERNEL=${dep_kernel:-none}, but the tier kernel is $kernel_version; tier skew fails closed"
    return 1
  fi
  if [[ -z $dep_userspace ]] || ! omarchy_cachyos_dep_version_matches "$driver_version" "$dep_userspace"; then
    omarchy_cachyos_error "$OMARCHY_GPU_PLAN_MODULE requires $OMARCHY_GPU_PLAN_DRIVER=${dep_userspace:-none}, but the configured userspace candidate is $driver_version from [$driver_repo]; refusing a cross-repo mismatch"
    return 1
  fi

  omarchy_cachyos_parse_pkg_info "$OMARCHY_GPU_PLAN_FALLBACK" || {
    omarchy_cachyos_error "could not read dependencies for $OMARCHY_GPU_PLAN_FALLBACK"
    return 1
  }
  fallback_info_version=$OMARCHY_GPU_PKG_INFO_VERSION
  fallback_deps=$OMARCHY_GPU_PKG_INFO_DEPS
  if [[ $fallback_info_version != "$fallback_version" ]]; then
    omarchy_cachyos_error "candidate $OMARCHY_GPU_PLAN_FALLBACK version changed between queries"
    return 1
  fi
  for dep in $fallback_deps; do
    case $dep in
      "$OMARCHY_GPU_PLAN_DRIVER"=*) fallback_dep_userspace=${dep#*=} ;;
      linux-omarchy=*) fallback_dep_kernel=${dep#*=} ;;
    esac
  done
  if [[ -z $fallback_dep_userspace ]] || ! omarchy_cachyos_dep_version_matches "$driver_version" "$fallback_dep_userspace"; then
    omarchy_cachyos_error "signed fallback $OMARCHY_GPU_PLAN_FALLBACK requires $OMARCHY_GPU_PLAN_DRIVER=${fallback_dep_userspace:-none}, but the candidate is $driver_version; refusing mismatched lockstep"
    return 1
  fi
  if installed_omarchy=$(omarchy_cachyos_pkg_version linux-omarchy) && [[ -n $installed_omarchy ]]; then
    if [[ -n $fallback_dep_kernel ]] && ! omarchy_cachyos_dep_version_matches "$installed_omarchy" "$fallback_dep_kernel"; then
      omarchy_cachyos_error "installed linux-omarchy is $installed_omarchy but $OMARCHY_GPU_PLAN_FALLBACK requires linux-omarchy=$fallback_dep_kernel; update Omarchy or roll back instead of overwriting the existing fallback kernel"
      return 1
    fi
  fi

  installed_driver=$(omarchy_cachyos_pkg_version "$OMARCHY_GPU_PLAN_DRIVER" || echo "")
  if [[ -n $installed_driver && $installed_driver != "$driver_version" ]]; then
    omarchy_cachyos_error "existing GPU driver $OMARCHY_GPU_PLAN_DRIVER is $installed_driver but the planned version is $driver_version; refusing to overwrite an existing driver without an explicit update or rollback"
    return 1
  fi
  installed_fallback=$(omarchy_cachyos_pkg_version "$OMARCHY_GPU_PLAN_FALLBACK" || echo "")
  if [[ -n $installed_fallback && $installed_fallback != "$fallback_version" ]]; then
    omarchy_cachyos_error "existing fallback module $OMARCHY_GPU_PLAN_FALLBACK is $installed_fallback but the planned version is $fallback_version; refusing to overwrite it"
    return 1
  fi
  installed_kernel=$(omarchy_cachyos_pkg_version "$OMARCHY_GPU_PLAN_KERNEL" || echo "")
  if [[ -n $installed_kernel && $installed_kernel != "$kernel_version" ]]; then
    omarchy_cachyos_error "existing CachyOS kernel $OMARCHY_GPU_PLAN_KERNEL is $installed_kernel but the planned version is $kernel_version; roll back or update before applying"
    return 1
  fi
  installed_module=$(omarchy_cachyos_pkg_version "$OMARCHY_GPU_PLAN_MODULE" || echo "")
  if [[ -n $installed_module && $installed_module != "$module_version" ]]; then
    omarchy_cachyos_error "existing CachyOS module $OMARCHY_GPU_PLAN_MODULE is $installed_module but the planned version is $module_version; roll back or update before applying"
    return 1
  fi

  OMARCHY_GPU_RESOLVED_KERNEL_VERSION=$kernel_version
  OMARCHY_GPU_RESOLVED_MODULE_VERSION=$module_version
  OMARCHY_GPU_RESOLVED_DRIVER_VERSION=$driver_version
  OMARCHY_GPU_RESOLVED_FALLBACK_VERSION=$fallback_version
  return 0
}

omarchy_cachyos_write_repo_file() {
  local mode=$1 tmp

  mkdir -p "$(dirname "$OMARCHY_GPU_REPO_FILE")"
  tmp=$(mktemp "$(dirname "$OMARCHY_GPU_REPO_FILE")/.omarchy-cachyos-repos.XXXXXX") || return 1
  if ! omarchy_gpu_render_repo_file "$mode" "${OMARCHY_GPU_PLAN_REPO_SECTIONS[@]}" >"$tmp"; then
    rm -f "$tmp"
    return 1
  fi
  chmod 0644 "$tmp"
  if ! mv -f "$tmp" "$OMARCHY_GPU_REPO_FILE"; then
    rm -f "$tmp"
    return 1
  fi
}

omarchy_cachyos_write_pacman_include() {
  omarchy_gpu_append_bottom_include "$OMARCHY_GPU_PACMAN_CONF"
}

omarchy_cachyos_install_packages() {
  local pkg
  local -a missing=()

  for pkg in "$@"; do
    if ! omarchy_cachyos_pkg_present "$pkg"; then
      missing+=("$pkg")
    fi
  done
  (( ${#missing[@]} )) || return 0
  if ! env -u OMARCHY_PKG_QUEUE_FILE -u OMARCHY_SERVICE_QUEUE_FILE OMARCHY_PKG_DEFER=0 \
    omarchy-pkg-add "${missing[@]}"; then
    return 1
  fi
  return 0
}

omarchy_cachyos_record_added_packages() {
  local pkg current

  current=" $(omarchy_cachyos_state_get packages_added) "
  for pkg in "$@"; do
    [[ $current == *" $pkg "* ]] && continue
    if omarchy_cachyos_pkg_present "$pkg" && ! omarchy_cachyos_preexisting_contains "$pkg"; then
      current+=" $pkg "
    fi
  done
  current=$(omarchy_gpu_trim "$current")
  omarchy_cachyos_state_set packages_added "$current"
}

omarchy_cachyos_preexisting_contains() {
  local pkg=$1 list
  list=" $(omarchy_cachyos_state_get packages_preexisting) "
  [[ $list == *" $pkg "* ]]
}

omarchy_cachyos_collect_preexisting() {
  local pkg
  local -a preexisting_pkgs=()

  for pkg in "${OMARCHY_GPU_PLAN_INSTALL[@]}" "${OMARCHY_GPU_PLAN_MIRRORLIST_PACKAGES[@]}" cachyos-keyring; do
    if omarchy_cachyos_pkg_present "$pkg"; then
      preexisting_pkgs+=("$pkg")
    fi
  done
  printf '%s\n' "${preexisting_pkgs[*]:-}"
}

omarchy_cachyos_verify_packages_after_install() {
  local pkg module_dir module_file module owner_out kver
  local -a required=(nvidia nvidia-modeset nvidia-uvm nvidia-drm)

  for pkg in "${OMARCHY_GPU_PLAN_INSTALL[@]}"; do
    if ! omarchy_cachyos_pkg_present "$pkg"; then
      omarchy_cachyos_error "planned package '$pkg' is not installed after the transaction"
      return 1
    fi
  done
  local expected pkg_ver
  while read -r pkg expected; do
    pkg_ver=$(omarchy_cachyos_pkg_version "$pkg")
    if [[ $pkg_ver != "$expected" ]]; then
      omarchy_cachyos_error "$pkg is $pkg_ver after install, expected $expected"
      return 1
    fi
  done <<EOF
$OMARCHY_GPU_PLAN_KERNEL $OMARCHY_GPU_RESOLVED_KERNEL_VERSION
$OMARCHY_GPU_PLAN_MODULE $OMARCHY_GPU_RESOLVED_MODULE_VERSION
$OMARCHY_GPU_PLAN_DRIVER $OMARCHY_GPU_RESOLVED_DRIVER_VERSION
$OMARCHY_GPU_PLAN_FALLBACK $OMARCHY_GPU_RESOLVED_FALLBACK_VERSION
EOF
  if ! omarchy_cachyos_pacman -T "$OMARCHY_GPU_PLAN_KERNEL=$OMARCHY_GPU_RESOLVED_KERNEL_VERSION" \
    "$OMARCHY_GPU_PLAN_MODULE=$OMARCHY_GPU_RESOLVED_MODULE_VERSION" \
    "$OMARCHY_GPU_PLAN_DRIVER=$OMARCHY_GPU_RESOLVED_DRIVER_VERSION"; then
    omarchy_cachyos_error "pacman -T reports unsatisfied dependencies for the installed CachyOS kernel/module/userspace lockstep"
    return 1
  fi
  if ! omarchy_cachyos_pkg_present pacman; then
    omarchy_cachyos_error "pacman is missing after the transaction"
    return 1
  fi

  module_dir=""
  while read -r pkg kver; do
    if [[ $pkg == "$OMARCHY_GPU_PLAN_KERNEL" ]]; then
      module_dir=$OMARCHY_GPU_MODULES/$kver
      break
    fi
  done < <(omarchy_cachyos_installed_kernels)
  if [[ -z $module_dir || ! -d $module_dir/extramodules ]]; then
    omarchy_cachyos_error "no module directory for $OMARCHY_GPU_PLAN_KERNEL was found under $OMARCHY_GPU_MODULES"
    return 1
  fi
  kver=$(basename "$module_dir")
  for module in "${required[@]}"; do
    module_file=""
    local candidate
    for candidate in "$module_dir/extramodules/${module}.ko"*; do
      [[ -f $candidate ]] || continue
      module_file=$candidate
      break
    done
    if [[ -z $module_file ]]; then
      omarchy_cachyos_error "missing $module module file under $module_dir/extramodules"
      return 1
    fi
    if ! owner_out=$(omarchy_cachyos_pacman -Qo -- "$module_file" 2>/dev/null) || [[ $owner_out != *"$OMARCHY_GPU_PLAN_MODULE"* ]]; then
      omarchy_cachyos_error "$module_file is not owned by $OMARCHY_GPU_PLAN_MODULE"
      return 1
    fi
    local modinfo_path
    modinfo_path=$(modinfo -k "$kver" -n "$module" 2>/dev/null || true)
    if [[ $modinfo_path != *"$module_dir/extramodules/"* ]]; then
      omarchy_cachyos_error "modinfo -k $kver -n $module does not resolve into $module_dir/extramodules"
      return 1
    fi
  done
  if compgen -G "$module_dir/updates/dkms/nvidia*" >/dev/null; then
    omarchy_cachyos_error "DKMS NVIDIA modules shadow the CachyOS prebuilt modules for $kver"
    return 1
  fi
  if ! omarchy_cachyos_pkg_present "$OMARCHY_GPU_PLAN_FALLBACK"; then
    omarchy_cachyos_error "signed fallback module $OMARCHY_GPU_PLAN_FALLBACK disappeared"
    return 1
  fi
  return 0
}

omarchy_cachyos_install_driver_file() {
  local path=$1 content=$2 tmp

  mkdir -p "$(dirname "$path")"
  if [[ -f $path ]] && cmp -s <(printf '%s\n' "$content") "$path"; then
    return 0
  fi
  tmp=$(mktemp "${path}.omarchy.XXXXXX") || return 1
  if [[ -e $path ]]; then
    cp -p "$path" "$tmp" 2>/dev/null || true
  else
    chmod 0644 "$tmp"
  fi
  printf '%s\n' "$content" >"$tmp"
  if ! mv -f "$tmp" "$path"; then
    rm -f "$tmp"
    return 1
  fi
}

omarchy_cachyos_write_driver_config() {
  omarchy_cachyos_install_driver_file "$OMARCHY_GPU_MODPROBE_FILE" 'options nvidia_drm modeset=1' || return 1
  omarchy_cachyos_install_driver_file "$OMARCHY_GPU_NVIDIA_DROPIN" 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)' || return 1
  return 0
}

omarchy_cachyos_maybe_enable_powerd() {
  local branch=$1 was_enabled=0

  omarchy_cachyos_state_set powerd_enabled 0
  omarchy_cachyos_state_set powerd_was_enabled 0
  if [[ $branch != "open" ]]; then
    return 0
  fi
  if ! omarchy-battery-present 2>/dev/null; then
    return 0
  fi
  if ! compgen -G "$OMARCHY_GPU_ACPI/NVDA0820:*" >/dev/null; then
    return 0
  fi
  if command -v systemctl >/dev/null 2>&1 && systemctl is-enabled nvidia-powerd.service &>/dev/null; then
    was_enabled=1
  fi
  if [[ -n ${OMARCHY_PKG_QUEUE_FILE:-} && -n ${OMARCHY_SERVICE_QUEUE_FILE:-} ]]; then
    printf '%s\n' nvidia-powerd.service >>"$OMARCHY_SERVICE_QUEUE_FILE"
  else
    systemctl enable nvidia-powerd.service
  fi
  omarchy_cachyos_state_set powerd_enabled 1
  omarchy_cachyos_state_set powerd_was_enabled "$was_enabled"
  return 0
}

omarchy_cachyos_boot_context() {
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-0} == "1" ]]; then
    echo image
  elif [[ ${OMARCHY_FIRST_INSTALL:-0} == "1" ]]; then
    echo iso
  else
    echo live
  fi
}

omarchy_cachyos_verify_boot_images() {
  local loaders loader
  local -a managed=()

  loaders=$(omarchy-boot-backend --managed 2>/dev/null || true)
  read -ra managed <<<"$(printf '%s' "$loaders" | tr '\n' ' ')"
  for loader in "${managed[@]}"; do
    case $loader in
      systemd-boot)
        local status
        status=$(omarchy-boot-sync status 2>/dev/null || true)
        if [[ $status != *"$OMARCHY_GPU_PLAN_KERNEL"* ]]; then
          omarchy_cachyos_error "systemd-boot boot status has no image for $OMARCHY_GPU_PLAN_KERNEL"
          return 1
        fi
        ;;
      limine)
        if [[ -r $OMARCHY_GPU_BOOT_MOUNT/limine.conf ]]; then
          if ! grep -q "$OMARCHY_GPU_PLAN_KERNEL" "$OMARCHY_GPU_BOOT_MOUNT/limine.conf"; then
            omarchy_cachyos_error "limine.conf has no entry for $OMARCHY_GPU_PLAN_KERNEL after rebuild"
            return 1
          fi
        fi
        ;;
    esac
  done
  return 0
}

omarchy_cachyos_finalize_boot() {
  local previous current

  if ! omarchy-boot-rebuild; then
    omarchy_cachyos_error "omarchy-boot-rebuild failed; keeping the previous boot configuration"
    return 1
  fi
  omarchy_cachyos_verify_boot_images || return 1
  previous=$(omarchy_cachyos_state_get preferred_kernel_before)
  [[ -n $previous ]] || previous=linux-omarchy
  if ! omarchy-kernel set "$OMARCHY_GPU_PLAN_KERNEL"; then
    omarchy_cachyos_error "omarchy-kernel set $OMARCHY_GPU_PLAN_KERNEL failed"
    return 1
  fi
  current=$(omarchy-kernel get 2>/dev/null || true)
  if [[ $current != "$OMARCHY_GPU_PLAN_KERNEL" ]]; then
    omarchy_cachyos_error "preferred kernel is '$current' after switching, expected $OMARCHY_GPU_PLAN_KERNEL"
    return 1
  fi
  if [[ $previous != "$OMARCHY_GPU_PLAN_KERNEL" ]]; then
    omarchy_cachyos_state_set preferred_changed 1
  else
    omarchy_cachyos_state_set preferred_changed 0
  fi
  omarchy_cachyos_state_set preferred_deferred 0
  if command -v omarchy-state >/dev/null 2>&1; then
    omarchy-state set reboot-required || true
  fi
  return 0
}

omarchy_cachyos_write_marker() {
  local tmp
  mkdir -p "$(dirname "$OMARCHY_GPU_MARKER")"
  tmp=$(mktemp "$(dirname "$OMARCHY_GPU_MARKER")/.gpu-backend.XXXXXX") || return 1
  printf 'cachyos\n' >"$tmp"
  chmod 0644 "$tmp"
  mv -f "$tmp" "$OMARCHY_GPU_MARKER"
  return 0
}

omarchy_cachyos_write_manifest() {
  local backup=$1 stamp=$2 branch=$3 tier=$4 planned=$5 preexisting_list=$6 loaders=$7

  {
    printf 'timestamp=%s\n' "$stamp"
    printf 'backend=cachyos\n'
    printf 'branch=%s\n' "$branch"
    printf 'tier=%s\n' "$tier"
    printf 'planned_packages=%s\n' "$planned"
    printf 'preexisting_packages=%s\n' "$preexisting_list"
    printf 'loaders=%s\n' "$loaders"
    if [[ -f $backup/inventory ]]; then
      sed 's/^/inventory=/' "$backup/inventory"
    fi
    if [[ -f $backup/checksums ]]; then
      sed 's/^/checksum=/' "$backup/checksums"
    fi
  } >"$backup/manifest"
  return 0
}

omarchy_cachyos_backup_path() {
  local backup=$1 label=$2 source=$3 dest

  dest=$backup/files/$label

  if [[ -e $source || -L $source ]]; then
    mkdir -p "$(dirname "$dest")"
    cp -a "$source" "$dest" || return 1
    printf 'present %s\n' "$label" >>"$backup/inventory"
  else
    printf 'absent %s\n' "$label" >>"$backup/inventory"
  fi
  return 0
}

omarchy_cachyos_create_backup() {
  local stamp=$1 branch=$2 tier=$3 planned=$4 preexisting_list=$5
  local base=$OMARCHY_GPU_BACKUP_ROOT/$stamp
  local backup=$base suffix=1 loaders file label esp

  mkdir -p "$OMARCHY_GPU_BACKUP_ROOT"
  while [[ -e $backup ]]; do
    backup=$base-$suffix
    suffix=$((suffix + 1))
  done
  mkdir -p "$backup/files"
  chmod 0700 "$backup"
  : >"$backup/inventory"

  omarchy_cachyos_backup_path "$backup" etc/pacman.conf "$OMARCHY_GPU_PACMAN_CONF"
  omarchy_cachyos_backup_path "$backup" etc/pacman.d/mirrorlist "$OMARCHY_GPU_ETC/pacman.d/mirrorlist"
  omarchy_cachyos_backup_path "$backup" etc/pacman.d/omarchy-cachyos-repos.conf "$OMARCHY_GPU_REPO_FILE"
  for file in "$OMARCHY_GPU_ETC"/pacman.d/cachyos*.conf; do
    [[ -e $file ]] || continue
    label=etc/pacman.d/$(basename "$file")
    omarchy_cachyos_backup_path "$backup" "$label" "$file"
  done
  omarchy_cachyos_backup_path "$backup" etc/omarchy/gpu-backend "$OMARCHY_GPU_MARKER"
  omarchy_cachyos_backup_path "$backup" etc/mkinitcpio.conf "$OMARCHY_GPU_ETC/mkinitcpio.conf"
  omarchy_cachyos_backup_path "$backup" etc/mkinitcpio.conf.d "$OMARCHY_GPU_MKINITCPIO_DIR"
  omarchy_cachyos_backup_path "$backup" etc/modprobe.d/nvidia.conf "$OMARCHY_GPU_MODPROBE_FILE"

  loaders=$(omarchy-boot-backend --managed 2>/dev/null || true)
  local loader
  for loader in $loaders; do
    case $loader in
      limine)
        omarchy_cachyos_backup_path "$backup" etc/default/limine "$OMARCHY_GPU_ETC/default/limine"
        omarchy_cachyos_backup_path "$backup" etc/limine-entry-tool.d "$OMARCHY_GPU_ETC/limine-entry-tool.d"
        omarchy_cachyos_backup_path "$backup" etc/limine-entry-tool.conf "$OMARCHY_GPU_ETC/limine-entry-tool.conf"
        omarchy_cachyos_backup_path "$backup" boot/limine.conf "$OMARCHY_GPU_BOOT_MOUNT/limine.conf"
        ;;
      systemd-boot)
        omarchy_cachyos_backup_path "$backup" etc/kernel/cmdline "$OMARCHY_GPU_ETC/kernel/cmdline"
        omarchy_cachyos_backup_path "$backup" etc/cmdline.d "$OMARCHY_GPU_ETC/cmdline.d"
        omarchy_cachyos_backup_path "$backup" var/lib/omarchy/boot/state "$OMARCHY_GPU_BOOT_VAR/state"
        omarchy_cachyos_backup_path "$backup" var/lib/omarchy/boot/entries "$OMARCHY_GPU_BOOT_VAR/entries"
        esp=$(omarchy-boot-partitions 2>/dev/null | cut -f1 || true)
        if [[ -n $esp && -r $esp/loader/loader.conf ]]; then
          printf '%s\n' "$esp" >"$backup/esp_path"
          omarchy_cachyos_backup_path "$backup" esp/loader/loader.conf "$esp/loader/loader.conf"
        fi
        ;;
    esac
  done

  if [[ -d $backup/files ]]; then
    (cd "$backup" && find files -type f -exec sha256sum {} + 2>/dev/null | sort -k2 >checksums) || true
  fi
  omarchy_cachyos_write_manifest "$backup" "$stamp" "$branch" "$tier" "$planned" "$preexisting_list" "$(printf '%s' "$loaders" | tr '\n' ' ')"
  printf '%s\n' "$backup"
}

omarchy_cachyos_label_target() {
  local backup=$1 label=$2

  case $label in
    etc/pacman.conf) printf '%s\n' "$OMARCHY_GPU_PACMAN_CONF" ;;
    etc/pacman.d/mirrorlist) printf '%s\n' "$OMARCHY_GPU_ETC/pacman.d/mirrorlist" ;;
    etc/pacman.d/omarchy-cachyos-repos.conf) printf '%s\n' "$OMARCHY_GPU_REPO_FILE" ;;
    etc/omarchy/gpu-backend) printf '%s\n' "$OMARCHY_GPU_MARKER" ;;
    etc/mkinitcpio.conf) printf '%s\n' "$OMARCHY_GPU_ETC/mkinitcpio.conf" ;;
    etc/mkinitcpio.conf.d) printf '%s\n' "$OMARCHY_GPU_MKINITCPIO_DIR" ;;
    etc/modprobe.d/nvidia.conf) printf '%s\n' "$OMARCHY_GPU_MODPROBE_FILE" ;;
    etc/default/limine) printf '%s\n' "$OMARCHY_GPU_ETC/default/limine" ;;
    etc/limine-entry-tool.d) printf '%s\n' "$OMARCHY_GPU_ETC/limine-entry-tool.d" ;;
    etc/limine-entry-tool.conf) printf '%s\n' "$OMARCHY_GPU_ETC/limine-entry-tool.conf" ;;
    boot/limine.conf) printf '%s\n' "$OMARCHY_GPU_BOOT_MOUNT/limine.conf" ;;
    etc/kernel/cmdline) printf '%s\n' "$OMARCHY_GPU_ETC/kernel/cmdline" ;;
    etc/cmdline.d) printf '%s\n' "$OMARCHY_GPU_ETC/cmdline.d" ;;
    var/lib/omarchy/boot/state) printf '%s\n' "$OMARCHY_GPU_BOOT_VAR/state" ;;
    var/lib/omarchy/boot/entries) printf '%s\n' "$OMARCHY_GPU_BOOT_VAR/entries" ;;
    esp/loader/loader.conf)
      if [[ -s $backup/esp_path ]]; then
        local esp
        esp=$(<"$backup/esp_path")
        [[ -n $esp ]] && printf '%s/loader/loader.conf\n' "${esp%/}"
      fi
      ;;
    etc/pacman.d/cachyos*.conf)
      printf '%s\n' "$OMARCHY_GPU_ETC/pacman.d/${label##*/}"
      ;;
  esac
}

omarchy_cachyos_restore_files() {
  local backup=$1
  local -a labels=(
    etc/pacman.conf
    etc/pacman.d/mirrorlist
    etc/pacman.d/omarchy-cachyos-repos.conf
    etc/omarchy/gpu-backend
    etc/mkinitcpio.conf
    etc/mkinitcpio.conf.d
    etc/modprobe.d/nvidia.conf
    etc/default/limine
    etc/limine-entry-tool.d
    etc/limine-entry-tool.conf
    boot/limine.conf
    etc/kernel/cmdline
    etc/cmdline.d
    var/lib/omarchy/boot/state
    var/lib/omarchy/boot/entries
    esp/loader/loader.conf
  )
  local label target source file

  if [[ -d $backup/files/etc/pacman.d ]]; then
    for file in "$backup/files/etc/pacman.d"/cachyos*.conf; do
      [[ -e $file ]] || continue
      labels+=("etc/pacman.d/$(basename "$file")")
    done
  fi

  for label in "${labels[@]}"; do
    grep -qxE "(present|absent) ${label//./\\.}" "$backup/inventory" 2>/dev/null || continue
    target=$(omarchy_cachyos_label_target "$backup" "$label")
    if [[ -z $target ]]; then
      continue
    fi
    source=$backup/files/$label
    if [[ -e $source ]]; then
      if [[ -d $source && ! -L $source ]]; then
        rm -rf "$target"
        mkdir -p "$(dirname "$target")"
        cp -a "$source" "$target"
      else
        mkdir -p "$(dirname "$target")"
        cp -p "$source" "$target"
      fi
    elif grep -qx "absent $label" "$backup/inventory"; then
      rm -rf "$target"
    fi
  done
  return 0
}

omarchy_cachyos_remove_added_packages() {
  local state_packages=$1
  local pkg
  local -a wanted=() removal=()

  read -ra wanted <<<"$state_packages"
  ((${#wanted[@]})) || return 0
  for pkg in "${wanted[@]}"; do
    if omarchy_cachyos_pkg_present "$pkg"; then
      removal+=("$pkg")
    fi
  done
  ((${#removal[@]})) || return 0
  if ! omarchy-pkg-drop "${removal[@]}"; then
    omarchy_cachyos_error "could not remove backend-added packages: ${removal[*]}"
    return 1
  fi
  return 0
}

omarchy_cachyos_remove_key_if_added() {
  local key_imported=$1 key_present_before=$2
  local -a remaining=()

  [[ $key_imported == "1" && $key_present_before == "0" ]] || return 0
  mapfile -t remaining < <(pacman -Qq 2>/dev/null | grep -E '^(cachyos|linux-cachyos)' || true)
  if ((${#remaining[@]} > 0)); then
    omarchy_cachyos_warn "leaving the CachyOS keyring key in place while CachyOS packages remain: ${remaining[*]}"
    return 0
  fi
  if pacman-key --delete "$OMARCHY_GPU_CACHYOS_KEY_FPR" >/dev/null 2>&1; then
    if omarchy_cachyos_key_present "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
      omarchy_cachyos_warn "CachyOS signing key $OMARCHY_GPU_CACHYOS_KEY_FPR is still present after delete"
      return 0
    fi
  else
    omarchy_cachyos_warn "could not delete the CachyOS signing key $OMARCHY_GPU_CACHYOS_KEY_FPR; no CachyOS repository remains configured"
    return 0
  fi
  return 0
}

omarchy_cachyos_clean_sync_dbs() {
  local file

  [[ -d $OMARCHY_GPU_PACMAN_SYNC ]] || return 0
  for file in "$OMARCHY_GPU_PACMAN_SYNC"/cachyos*.db* "$OMARCHY_GPU_PACMAN_SYNC"/cachyos*.files*; do
    [[ -e $file ]] || continue
    rm -f "$file"
  done
  return 0
}

omarchy_cachyos_rollback_impl() {
  local backup=$1
  local previous target current candidates backend status
  local -a removed=()
  local failed=0
  local context

  context=$(omarchy_cachyos_boot_context)
  omarchy_cachyos_state_set status rolling-back || return 1

  omarchy_cachyos_restore_files "$backup" || {
    omarchy_cachyos_error "failed to restore configuration files from $backup"
    failed=1
  }

  if ! omarchy_cachyos_remove_added_packages "$(omarchy_cachyos_state_get packages_added)"; then
    failed=1
  else
    read -ra removed <<<"$(omarchy_cachyos_state_get packages_added)"
    omarchy_cachyos_state_set packages_removed "${removed[*]}"
    omarchy_cachyos_state_set packages_added ""
  fi
  omarchy_cachyos_remove_key_if_added "$(omarchy_cachyos_state_get key_imported)" "$(omarchy_cachyos_state_get key_present_before)" || true
  omarchy_cachyos_clean_sync_dbs || true

  if [[ $(omarchy_cachyos_state_get powerd_enabled) == "1" && $(omarchy_cachyos_state_get powerd_was_enabled) != "1" ]]; then
    if command -v systemctl >/dev/null 2>&1; then
      systemctl disable nvidia-powerd.service >/dev/null 2>&1 || omarchy_cachyos_warn "could not disable nvidia-powerd.service"
    fi
    omarchy_cachyos_state_set powerd_enabled 0
  fi

  if [[ $context == "live" ]]; then
    previous=$(omarchy_cachyos_state_get preferred_kernel_before)
    [[ -n $previous ]] || previous=linux-omarchy
    target=$previous
    candidates=$(omarchy-kernel list 2>/dev/null || true)
    if [[ -n $candidates && " $(printf '%s' "$candidates" | tr '\n' ' ') " != *" $target "* ]]; then
      if [[ " $(printf '%s' "$candidates" | tr '\n' ' ') " == *" linux-omarchy "* ]]; then
        target=linux-omarchy
      else
        omarchy_cachyos_error "previous preferred kernel '$target' is no longer installed and linux-omarchy is missing"
        failed=1
      fi
    fi
    current=$(omarchy-kernel get 2>/dev/null || true)
    if [[ $failed == "0" ]]; then
      if [[ $current != "$target" ]]; then
        if ! omarchy-kernel set "$target"; then
          omarchy_cachyos_error "could not restore preferred kernel $target"
          failed=1
        fi
      fi
      if ((failed == 0)) && ! omarchy-boot-rebuild; then
        omarchy_cachyos_warn "full boot rebuild failed during rollback; trying linux-omarchy only"
        if ! omarchy-boot-rebuild linux-omarchy; then
          omarchy_cachyos_error "rollback boot rebuild failed. Boot image/loader defaults were left intact; boot linux-omarchy (Omarchy (previous)) or a snapshot, then retry rollback. Backup: $backup"
          omarchy_cachyos_state_set status rollback-failed
          omarchy_cachyos_state_set last_error "rollback boot rebuild failed; backup $backup"
          return 1
        fi
      fi
    fi
  fi

  backend=$(omarchy-boot-backend --managed 2>/dev/null | tr '\n' ' ' || true)
  if [[ $failed == "0" ]] && [[ " $backend " == *" systemd-boot "* ]]; then
    status=$(omarchy-boot-sync status 2>/dev/null || true)
    if [[ $context == "live" && $status != *"$target"* ]]; then
      omarchy_cachyos_error "rollback verification failed: systemd-boot status has no image for $target"
      failed=1
    fi
  fi
  if [[ $failed == "0" ]] && [[ $context == "live" && " $backend " == *" limine "* && -r $OMARCHY_GPU_BOOT_MOUNT/limine.conf ]]; then
    if ! grep -q "$target" "$OMARCHY_GPU_BOOT_MOUNT/limine.conf"; then
      omarchy_cachyos_error "rollback verification failed: limine.conf has no entry for $target"
      failed=1
    fi
  fi
  if [[ $failed == "0" && -e $backup/files/etc/pacman.conf ]]; then
    if ! cmp -s "$backup/files/etc/pacman.conf" "$OMARCHY_GPU_PACMAN_CONF"; then
      omarchy_cachyos_error "rollback verification failed: $OMARCHY_GPU_PACMAN_CONF does not match the backup"
      failed=1
    fi
  fi
  if [[ $failed == "0" ]]; then
    local include_present=0
    if omarchy_gpu_pacman_has_bottom_include "$OMARCHY_GPU_PACMAN_CONF"; then
      include_present=1
    fi
    local include_expected=0
    if [[ -e $backup/files/etc/pacman.conf ]] &&
      omarchy_gpu_pacman_has_bottom_include "$backup/files/etc/pacman.conf"; then
      include_expected=1
    fi
    if ((include_present != include_expected)); then
      omarchy_cachyos_error "rollback verification failed: the managed CachyOS repository include state does not match the backup"
      failed=1
    fi
    if [[ -e $OMARCHY_GPU_REPO_FILE ]] && ! grep -qx "present etc/pacman.d/omarchy-cachyos-repos.conf" "$backup/inventory" 2>/dev/null; then
      omarchy_cachyos_error "rollback verification failed: $OMARCHY_GPU_REPO_FILE still exists"
      failed=1
    fi
    local pkg
    for pkg in "${removed[@]}"; do
      if omarchy_cachyos_pkg_present "$pkg"; then
        omarchy_cachyos_error "rollback verification failed: package '$pkg' is still installed"
        failed=1
      fi
    done
  fi

  if ((failed)); then
    omarchy_cachyos_state_set status rollback-failed
    omarchy_cachyos_error "rollback did not complete. Backup kept at $backup; boot linux-omarchy (Omarchy (previous)) or a snapshot and retry 'omarchy gpu backend rollback'."
    return 1
  fi
  omarchy_cachyos_state_set status rolled-back
  omarchy_cachyos_state_set rolled_back_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  return 0
}

omarchy_cachyos_abort() {
  local message=$1
  shift || true
  local ctx

  omarchy_cachyos_error "$message"
  omarchy_cachyos_state_set last_error "$message"
  omarchy_cachyos_cleanup_tmp
  local backup
  backup=$(omarchy_cachyos_state_get backup_dir)
  if [[ -n $backup && -d $backup ]]; then
    if ! omarchy_cachyos_rollback_impl "$backup"; then
      return 1
    fi
  fi
  ctx=$(omarchy_cachyos_boot_context)
  if [[ $ctx == "iso" ]]; then
    return 42
  fi
  return 1
}

omarchy_cachyos_apply_internal() {
  local branch tier ctx stamp backup planned preexisting

  omarchy_gpu_branch >/dev/null
  branch=${OMARCHY_GPU_BRANCH:-}
  case $branch in
    none)
      omarchy_cachyos_message "CachyOS GPU backend: no supported NVIDIA display device on this x86_64 machine; no changes made"
      return 0
      ;;
    premaxwell)
      omarchy_cachyos_message "CachyOS GPU backend: pre-Maxwell NVIDIA GPU (${OMARCHY_GPU_BRANCH_DEVICES}); no proprietary driver or repository changes made"
      return 0
      ;;
    unsupported)
      omarchy_cachyos_message "CachyOS GPU backend: unsupported NVIDIA device (${OMARCHY_GPU_BRANCH_DEVICES}); no changes made"
      return 0
      ;;
    mixed)
      omarchy_cachyos_error "CachyOS GPU backend: mixed/incompatible NVIDIA generations (${OMARCHY_GPU_BRANCH_DEVICES}); failing closed with no changes"
      return 1
      ;;
    open | 580xx) ;;
    *)
      omarchy_cachyos_error "unknown GPU branch '$branch'"
      return 1
      ;;
  esac

  tier=$(omarchy_gpu_tier)
  if ! omarchy_cachyos_parse_plan "$branch" "$tier"; then
    omarchy_cachyos_error "could not build a package plan for branch '$branch' tier '$tier'"
    return 1
  fi

  ctx=$(omarchy_cachyos_boot_context)

  # State from a previous interrupted attempt is resolved before a new backup.
  omarchy_cachyos_state_load
  if [[ $(omarchy_cachyos_state_get status) == "applying" || $(omarchy_cachyos_state_get status) == "rolling-back" ||
    $(omarchy_cachyos_state_get status) == "rollback-failed" ]]; then
    backup=$(omarchy_cachyos_state_get backup_dir)
    if [[ -n $backup && -d $backup ]]; then
      omarchy_cachyos_message "Completing rollback of an interrupted CachyOS GPU backend attempt..."
      if ! omarchy_cachyos_rollback_impl "$backup"; then
        omarchy_cachyos_cleanup_tmp
        return 1
      fi
    fi
  fi

  omarchy_cachyos_state_load
  if [[ $(omarchy_cachyos_state_get status) == "applied" ]]; then
    local applied_branch applied_tier
    applied_branch=$(omarchy_cachyos_state_get branch)
    applied_tier=$(omarchy_cachyos_state_get tier)
    if [[ $applied_branch == "$branch" && $applied_tier == "$tier" ]]; then
      omarchy_cachyos_cleanup_tmp
      omarchy_cachyos_message "CachyOS GPU backend is already applied (branch=$branch tier=$tier); no changes made"
      return 0
    fi
    omarchy_cachyos_error "CachyOS GPU backend is already applied for branch=$applied_branch tier=$applied_tier; roll back before changing to branch=$branch tier=$tier"
    omarchy_cachyos_cleanup_tmp
    return 1
  fi

  if [[ $(omarchy_cachyos_state_get status) == "applied-deferred" ]]; then
    local deferred_branch deferred_tier
    deferred_branch=$(omarchy_cachyos_state_get branch)
    deferred_tier=$(omarchy_cachyos_state_get tier)
    if [[ $deferred_branch != "$branch" || $deferred_tier != "$tier" ]]; then
      omarchy_cachyos_error "deferred apply recorded branch=$deferred_branch tier=$deferred_tier, current branch=$branch tier=$tier; roll back first"
      omarchy_cachyos_cleanup_tmp
      return 1
    fi
    if [[ $ctx == "live" ]]; then
      if omarchy_gpu_secure_boot_enabled; then
        omarchy_cachyos_error "Secure Boot is enabled; roll back to arch/linux-omarchy before activating the deferred CachyOS boot configuration"
        omarchy_cachyos_cleanup_tmp
        return 1
      fi
      if ! omarchy_cachyos_finalize_boot; then
        omarchy_cachyos_abort "deferred boot activation failed" || return $?
      fi
      omarchy_cachyos_state_set status applied
      omarchy_cachyos_cleanup_tmp
      omarchy_cachyos_message "CachyOS GPU backend boot activation completed (branch=$branch tier=$tier)"
    else
      omarchy_cachyos_cleanup_tmp
      omarchy_cachyos_message "CachyOS GPU backend is already applied and awaiting live boot activation (branch=$branch tier=$tier)"
    fi
    return 0
  fi

  if omarchy_gpu_secure_boot_enabled; then
    omarchy_cachyos_error "Secure Boot is enabled; the CachyOS kernel and modules are not signed by Omarchy's Root CA. Rolling back to arch/linux-omarchy is required before enabling Secure Boot."
    if [[ $ctx == "iso" ]]; then
      return 42
    fi
    return 1
  fi

  if ! omarchy_cachyos_check_kernel_coverage; then
    [[ $ctx != "iso" ]] || return 42
    return 1
  fi
  if ! omarchy_cachyos_check_package_conflicts "$branch"; then
    [[ $ctx != "iso" ]] || return 42
    return 1
  fi
  if ! omarchy_cachyos_check_free_space; then
    [[ $ctx != "iso" ]] || return 42
    return 1
  fi
  if ! omarchy_cachyos_check_network; then
    [[ $ctx != "iso" ]] || return 42
    return 1
  fi
  if ! omarchy_cachyos_prepare_key; then
    [[ $ctx != "iso" ]] || return 42
    return 1
  fi

  stamp=$(date +%Y%m%d-%H%M%S)
  planned="${OMARCHY_GPU_PLAN_INSTALL[*]}"
  preexisting=$(omarchy_cachyos_collect_preexisting)

  # Snapshot before switching kernel on a live Snapper system (optional).
  if [[ -f $OMARCHY_GPU_ETC/snapper/configs/root ]] && command -v omarchy-snapshot >/dev/null 2>&1 &&
    [[ ${OMARCHY_GPU_SNAPSHOT:-auto} != "0" ]]; then
    local snap_out snap_list snap_num=""
    if snap_out=$(omarchy-snapshot create 2>&1); then
      if snap_list=$(omarchy-snapshot list 2>/dev/null); then
        snap_num=$(printf '%s\n' "$snap_list" | awk 'NF { n = $1 } END { print n }')
      fi
      omarchy_cachyos_log_write "snapshot created: ${snap_num:-created}"
    else
      omarchy_cachyos_warn "snapshot creation failed; continuing with mandatory config backups"
    fi
    : "$snap_out"
  fi

  backup=$(omarchy_cachyos_create_backup "$stamp" "$branch" "$tier" "$planned" "$preexisting")
  omarchy_cachyos_state_load
  omarchy_cachyos_state_set status applying
  omarchy_cachyos_state_set operation apply
  omarchy_cachyos_state_set backend cachyos
  omarchy_cachyos_state_set branch "$branch"
  omarchy_cachyos_state_set tier "$tier"
  omarchy_cachyos_state_set tier_repo "$OMARCHY_GPU_PLAN_TIER_REPO"
  omarchy_cachyos_state_set kernel_package "$OMARCHY_GPU_PLAN_KERNEL"
  omarchy_cachyos_state_set module_package "$OMARCHY_GPU_PLAN_MODULE"
  omarchy_cachyos_state_set fallback_package "$OMARCHY_GPU_PLAN_FALLBACK"
  omarchy_cachyos_state_set driver_package "$OMARCHY_GPU_PLAN_DRIVER"
  omarchy_cachyos_state_set backup_dir "$backup"
  omarchy_cachyos_state_set timestamp "$stamp"
  omarchy_cachyos_state_set key_present_before "$OMARCHY_GPU_KEY_PRESENT_BEFORE"
  omarchy_cachyos_state_set key_trusted_before "$OMARCHY_GPU_KEY_TRUSTED_BEFORE"
  omarchy_cachyos_state_set key_imported 0
  omarchy_cachyos_state_set key_residual 0
  omarchy_cachyos_state_set packages_added ""
  omarchy_cachyos_state_set packages_preexisting "$preexisting"
  omarchy_cachyos_state_set powerd_enabled 0
  omarchy_cachyos_state_set powerd_was_enabled 0
  if [[ $ctx == "live" ]]; then
    omarchy_cachyos_state_set preferred_kernel_before "$(omarchy-kernel get 2>/dev/null || echo linux-omarchy)"
  else
    omarchy_cachyos_state_set preferred_kernel_before linux-omarchy
  fi
  omarchy_cachyos_state_set preferred_changed 0
  omarchy_cachyos_state_set preferred_deferred 0

  # Phase A: key import and bootstrap repository block.
  if [[ $OMARCHY_GPU_KEY_TRUSTED_BEFORE != "1" ]]; then
    if ! pacman-key --add "$OMARCHY_GPU_KEY_FILE"; then
      omarchy_cachyos_abort "pacman-key --add failed for the pinned CachyOS key" || return $?
    fi
    if ! pacman-key --lsign-key "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
      omarchy_cachyos_abort "pacman-key --lsign-key failed for $OMARCHY_GPU_CACHYOS_KEY_FPR" || return $?
    fi
    omarchy_cachyos_state_set key_imported 1
  fi
  if ! omarchy_cachyos_key_trusted "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
    omarchy_cachyos_abort "CachyOS signing key $OMARCHY_GPU_CACHYOS_KEY_FPR is not trusted after import" || return $?
  fi

  if ! omarchy_cachyos_write_repo_file bootstrap || ! omarchy_cachyos_write_pacman_include; then
    omarchy_cachyos_abort "could not write the managed CachyOS repository block" || return $?
  fi
  if ! omarchy_cachyos_pacman -Sy --noconfirm; then
    omarchy_cachyos_abort "pacman -Sy failed while bootstrapping the CachyOS repositories" || return $?
  fi
  if ! omarchy_cachyos_verify_repo_order; then
    omarchy_cachyos_abort "repository ordering verification failed" || return $?
  fi
  if ! omarchy_cachyos_pacman_plan_closure; then
    omarchy_cachyos_abort "package transaction closure check failed" || return $?
  fi
  if ! omarchy_cachyos_check_lockstep; then
    omarchy_cachyos_abort "kernel/module/userspace lockstep check failed" || return $?
  fi
  omarchy_cachyos_state_set kernel_version "$OMARCHY_GPU_RESOLVED_KERNEL_VERSION"
  omarchy_cachyos_state_set module_version "$OMARCHY_GPU_RESOLVED_MODULE_VERSION"
  omarchy_cachyos_state_set driver_version "$OMARCHY_GPU_RESOLVED_DRIVER_VERSION"
  omarchy_cachyos_state_set fallback_version "$OMARCHY_GPU_RESOLVED_FALLBACK_VERSION"

  # Phase B: install signed keyring/mirrorlist packages, then switch the
  # managed repo block to the signed mirrorlists.
  local -a bootstrap_packages=(cachyos-keyring "${OMARCHY_GPU_PLAN_MIRRORLIST_PACKAGES[@]}")
  if ! omarchy_cachyos_install_packages "${bootstrap_packages[@]}"; then
    omarchy_cachyos_record_added_packages "${bootstrap_packages[@]}"
    omarchy_cachyos_abort "installing CachyOS keyring/mirrorlist packages failed" || return $?
  fi
  omarchy_cachyos_record_added_packages "${bootstrap_packages[@]}"
  if ! pacman-key --populate cachyos >/dev/null 2>&1; then
    omarchy_cachyos_abort "pacman-key --populate cachyos failed" || return $?
  fi
  if ! omarchy_cachyos_key_trusted "$OMARCHY_GPU_CACHYOS_KEY_FPR"; then
    omarchy_cachyos_abort "CachyOS signing key is not trusted after populating the keyring" || return $?
  fi
  if ! omarchy_cachyos_write_repo_file mirrorlist || ! omarchy_cachyos_pacman -Sy --noconfirm; then
    omarchy_cachyos_abort "switching to signed CachyOS mirrorlists and refreshing databases failed" || return $?
  fi
  if ! omarchy_cachyos_verify_repo_order; then
    omarchy_cachyos_abort "final repository ordering verification failed" || return $?
  fi
  if ! omarchy_cachyos_pacman_plan_closure; then
    omarchy_cachyos_abort "final package transaction closure check failed" || return $?
  fi
  if ! omarchy_cachyos_check_lockstep; then
    omarchy_cachyos_abort "final kernel/module/userspace lockstep check failed" || return $?
  fi
  omarchy_cachyos_state_set kernel_version "$OMARCHY_GPU_RESOLVED_KERNEL_VERSION"
  omarchy_cachyos_state_set module_version "$OMARCHY_GPU_RESOLVED_MODULE_VERSION"
  omarchy_cachyos_state_set driver_version "$OMARCHY_GPU_RESOLVED_DRIVER_VERSION"
  omarchy_cachyos_state_set fallback_version "$OMARCHY_GPU_RESOLVED_FALLBACK_VERSION"

  # Phase C: install the tier kernel, matching module, userspace/fallback.
  if ! omarchy_cachyos_install_packages "${OMARCHY_GPU_PLAN_INSTALL[@]}"; then
    omarchy_cachyos_record_added_packages "${OMARCHY_GPU_PLAN_INSTALL[@]}"
    omarchy_cachyos_abort "installing the CachyOS kernel/module/userspace transaction failed" || return $?
  fi
  omarchy_cachyos_record_added_packages "${OMARCHY_GPU_PLAN_INSTALL[@]}"
  if ! omarchy_cachyos_verify_packages_after_install; then
    omarchy_cachyos_abort "post-install package/module verification failed" || return $?
  fi

  # Phase D: driver drop-ins and Dynamic Boost.
  if ! omarchy_cachyos_write_driver_config; then
    omarchy_cachyos_abort "writing the NVIDIA modprobe/mkinitcpio drop-ins failed" || return $?
  fi
  if ! omarchy_cachyos_maybe_enable_powerd "$branch"; then
    omarchy_cachyos_abort "enabling nvidia-powerd failed" || return $?
  fi

  # Phase E: boot pipeline and preferred kernel.
  if [[ $ctx == "live" ]]; then
    if ! omarchy_cachyos_finalize_boot; then
      omarchy_cachyos_abort "boot rebuild or preferred-kernel switch failed" || return $?
    fi
  elif [[ $ctx == "image" ]]; then
    if [[ -n ${OMARCHY_IMAGE_BOOT_REBUILD:-} ]]; then
      : >"$OMARCHY_IMAGE_BOOT_REBUILD"
    fi
    omarchy_cachyos_state_set preferred_deferred 1
    omarchy_cachyos_log_write "image first boot: requested the deferred boot rebuild; preferred kernel switch deferred"
  else
    omarchy_cachyos_state_set preferred_deferred 1
    omarchy_cachyos_log_write "ISO finalization: boot images and preferred kernel are left to the installer/post-install apply"
  fi

  if ! omarchy_cachyos_write_marker; then
    omarchy_cachyos_abort "writing $OMARCHY_GPU_MARKER failed" || return $?
  fi
  if [[ $ctx == "live" ]]; then
    omarchy_cachyos_state_set status applied
  else
    omarchy_cachyos_state_set status applied-deferred
  fi
  omarchy_cachyos_cleanup_tmp
  omarchy_cachyos_message "CachyOS GPU backend applied: branch=$branch tier=$tier kernel=$OMARCHY_GPU_RESOLVED_KERNEL_VERSION module=$OMARCHY_GPU_RESOLVED_MODULE_VERSION"
  return 0
}

omarchy_cachyos_gpu_apply() {
  local backend branch status

  omarchy_cachyos_gpu_paths
  backend=$(omarchy_gpu_backend_resolve) || return 1
  if [[ $backend != "cachyos" ]]; then
    omarchy_cachyos_message "CachyOS GPU backend is not selected (backend=$backend); nothing to apply"
    return 0
  fi
  omarchy_gpu_branch >/dev/null
  branch=${OMARCHY_GPU_BRANCH:-}
  case $branch in
    none)
      omarchy_cachyos_message "CachyOS GPU backend: no supported NVIDIA display device on this x86_64 machine; no changes made"
      return 0
      ;;
    premaxwell)
      omarchy_cachyos_message "CachyOS GPU backend: pre-Maxwell NVIDIA GPU (${OMARCHY_GPU_BRANCH_DEVICES}); no proprietary driver or repository changes made"
      return 0
      ;;
    unsupported)
      omarchy_cachyos_message "CachyOS GPU backend: unsupported NVIDIA device (${OMARCHY_GPU_BRANCH_DEVICES}); no changes made"
      return 0
      ;;
    mixed)
      omarchy_cachyos_error "CachyOS GPU backend: mixed/incompatible NVIDIA generations (${OMARCHY_GPU_BRANCH_DEVICES}); failing closed with no changes"
      return 1
      ;;
  esac
  if [[ ${OMARCHY_GPU_SKIP_LOCK:-0} != "1" ]]; then
    omarchy_cachyos_lock || return 1
  fi
  status=0
  if omarchy_cachyos_apply_internal; then
    status=0
  else
    status=$?
  fi
  omarchy_cachyos_cleanup_tmp
  [[ ${OMARCHY_GPU_SKIP_LOCK:-0} == "1" ]] || omarchy_cachyos_unlock
  return "$status"
}

omarchy_cachyos_gpu_rollback() {
  local backup state_status

  omarchy_cachyos_gpu_paths
  omarchy_cachyos_lock || return 1
  omarchy_cachyos_state_load
  state_status=$(omarchy_cachyos_state_get status)
  if [[ $state_status == "rolled-back" ]]; then
    omarchy_cachyos_message "CachyOS GPU backend is already rolled back; no changes made"
    omarchy_cachyos_unlock
    return 0
  fi
  backup=$(omarchy_cachyos_state_get backup_dir)
  if [[ -z $backup || ! -d $backup ]]; then
    local latest
    latest=$(find "$OMARCHY_GPU_BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort | tail -1 || true)
    if [[ -n $latest && -d $latest ]]; then
      backup=$latest
    fi
  fi
  if [[ -z $backup || ! -d $backup ]]; then
    if [[ -e $OMARCHY_GPU_REPO_FILE ]] || omarchy_gpu_pacman_has_bottom_include "$OMARCHY_GPU_PACMAN_CONF"; then
      omarchy_cachyos_error "no backup was found but CachyOS repository configuration exists; restore manually or from snapshot"
      omarchy_cachyos_unlock
      return 1
    fi
    omarchy_cachyos_message "No CachyOS GPU backend backup to roll back; no changes made"
    omarchy_cachyos_unlock
    return 0
  fi
  omarchy_cachyos_state_load "$OMARCHY_GPU_STATE_FILE"
  if [[ -z $(omarchy_cachyos_state_get backup_dir) ]]; then
    omarchy_cachyos_state_set backup_dir "$backup"
  fi
  if ! omarchy_cachyos_rollback_impl "$backup"; then
    omarchy_cachyos_unlock
    return 1
  fi
  omarchy_cachyos_unlock
  omarchy_cachyos_message "CachyOS GPU backend rolled back from $backup; previous driver/configuration and boot preference restored"
  return 0
}

omarchy_cachyos_gpu_status() {
  local backend branch tier state_status backup preferred repo_state include_state installed_packages current
  local -a cachyos_pkgs=()

  omarchy_cachyos_gpu_paths
  backend=$(omarchy_gpu_backend_resolve 2>/dev/null || echo invalid)
  branch=$(omarchy_gpu_branch)
  tier=$(omarchy_gpu_tier)
  omarchy_cachyos_state_load
  state_status=$(omarchy_cachyos_state_get status)
  backup=$(omarchy_cachyos_state_get backup_dir)
  preferred=$(omarchy-kernel get 2>/dev/null || true)
  repo_state=absent
  [[ -f $OMARCHY_GPU_REPO_FILE ]] && repo_state=present
  include_state=absent
  omarchy_gpu_pacman_has_bottom_include "$OMARCHY_GPU_PACMAN_CONF" && include_state=present
  if command -v pacman >/dev/null 2>&1; then
    while read -r installed_packages; do
      case $installed_packages in
        linux-cachyos | linux-cachyos-* | cachyos-*) cachyos_pkgs+=("$installed_packages") ;;
      esac
    done < <(pacman -Qq 2>/dev/null || true)
  fi
  current=$(omarchy_cachyos_state_get status)
  [[ -n $current ]] || current=none

  printf 'backend: %s\n' "$backend"
  printf 'branch: %s\n' "$branch"
  printf 'tier: %s\n' "$tier"
  if omarchy-hw-hybrid-gpu 2>/dev/null; then
    printf 'hybrid: yes\n'
  else
    printf 'hybrid: no\n'
  fi
  if omarchy-hw-nvidia-display 2>/dev/null; then
    printf 'nvidia_display: yes\n'
  else
    printf 'nvidia_display: no\n'
  fi
  if omarchy_gpu_secure_boot_enabled; then
    printf 'secure_boot: enabled\n'
  else
    printf 'secure_boot: disabled\n'
  fi
  printf 'state: %s\n' "$current"
  printf 'repo_file: %s\n' "$repo_state"
  printf 'repo_include: %s\n' "$include_state"
  printf 'preferred_kernel: %s\n' "${preferred:-unknown}"
  printf 'backup: %s\n' "${backup:-none}"
  printf 'installed_cachyos_packages: %s\n' "${cachyos_pkgs[*]:-none}"
  printf 'last_error: %s\n' "$(omarchy_cachyos_state_get last_error)"
  return 0
}
