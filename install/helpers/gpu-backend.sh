# shellcheck shell=bash
#
# Opt-in GPU backend resolution, hardware lookup tables and package planning.
#
# Sourced by install/hardware/nvidia.sh, install/hardware/nvidia/cachyos.sh,
# bin/omarchy-gpu-backend and the tests. This file only defines functions and
# constants: it never changes the system and never changes the caller's shell
# options. Callers run under their own `set -euo pipefail`.
#
# The CachyOS tables below are independently written from public facts:
#   - PCI vendor/class/device IDs from sysfs and the public CachyOS chwd
#     nvidia-580.ids hardware ID list (commit 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86),
#     recorded in NOTICE.md. Only numeric IDs are used; no code or text is copied.
#   - CPU feature/tier rules from the x86-64 microarchitecture levels and the
#     public `/proc/cpuinfo` flag names. Linux reports LZCNT as either `lzcnt`
#     or `abm`, and OSXSAVE as either `osxsave` or `xsave`; accepting both
#     pairs keeps the capability check from downgrading capable CPUs.

# Maxwell/Pascal/Volta device IDs supported by the 580xx branch. The public
# 580xx driver ID facts run from 0x1340 to 0x1df6 (162 IDs). Unknown IDs in the
# range are not positively placed and are reported as unsupported.
OMARCHY_GPU_580XX_IDS="
  1340 1341 1344 1346 1347 1348 1349 134b 134d 134e 134f 137a 137b 137d 1380 1381 1382 1390 1391 1392
  1393 1398 1399 139a 139b 139c 139d 13b0 13b1 13b2 13b3 13b4 13b6 13b9 13ba 13bb 13bc 13c0 13c2 13d7
  13d8 13d9 13da 13f0 13f1 13f2 13f3 13f8 13f9 13fa 13fb 1401 1402 1406 1407 1427 1430 1431 1436 15f0
  15f7 15f8 15f9 1617 1618 1619 161a 1667 174d 174e 179c 17c2 17c8 17f0 17f1 17fd 1b00 1b02 1b06 1b30
  1b38 1b80 1b81 1b82 1b83 1b84 1b87 1ba0 1ba1 1ba2 1bb0 1bb1 1bb3 1bb4 1bb5 1bb6 1bb7 1bb8 1bb9 1bbb
  1bc7 1be0 1be1 1c02 1c03 1c04 1c06 1c07 1c09 1c20 1c21 1c22 1c23 1c30 1c31 1c60 1c61 1c62 1c81 1c82
  1c83 1c8c 1c8d 1c8f 1c90 1c91 1c92 1c94 1c96 1cb1 1cb2 1cb3 1cb6 1cba 1cbb 1cbc 1cbd 1cfa 1cfb 1d01
  1d02 1d10 1d11 1d12 1d13 1d16 1d33 1d34 1d52 1d81 1db1 1db3 1db4 1db5 1db6 1db7 1db8 1dba 1df0 1df2
  1df5 1df6
"

# Turing+ device IDs below the 0x1e00 baseline. None are known; keep the hook
# for a documented future ID without changing Omarchy's stock detectors.
OMARCHY_GPU_OPEN_EXTRA_IDS=""

# CachyOS signing key identity (public facts; see NOTICE.md).
OMARCHY_GPU_CACHYOS_KEY_ID=F3B607488DB35A47
OMARCHY_GPU_CACHYOS_KEY_FPR=882DCFE48E2051D48E2562ABF3B607488DB35A47
OMARCHY_GPU_CACHYOS_KEY_URL=https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/a4b99d76fd7de191c4fff078cec393512a6f2775/cachyos-keyring/cachyos.gpg
OMARCHY_GPU_CACHYOS_KEY_SHA512=1933bb08294113c95ce05e608b5f1c8643e8f9afffc97e8bf479626440e31d451f54a5e92bbac6a20a991fa874eec47b36b2722b6529d87afb384bd2c32a5f30

# CachyOS's public repository servers, from cachyos-mirrorlist 27-1 facts.
OMARCHY_GPU_CACHYOS_MIRROR_CDN77=https://cdn77.cachyos.org/repo
OMARCHY_GPU_CACHYOS_MIRROR_DOWNLOAD=https://download.cachyos.org/repo

omarchy_gpu_cachyos_key() {
  printf 'id=%s\nfpr=%s\nurl=%s\nsha512=%s\n' \
    "$OMARCHY_GPU_CACHYOS_KEY_ID" \
    "$OMARCHY_GPU_CACHYOS_KEY_FPR" \
    "$OMARCHY_GPU_CACHYOS_KEY_URL" \
    "$OMARCHY_GPU_CACHYOS_KEY_SHA512"
}

omarchy_gpu_trim() {
  local value=${1:-}

  value=${value#"${value%%[![:space:]]*}"}
  value=${value%"${value##*[![:space:]]}"}
  printf '%s\n' "$value"
}

# Resolves the single opt-in switch: process environment, then the root-owned
# /etc/omarchy/gpu-backend marker (first non-empty, non-comment line), then
# arch. Never sources the marker. Any value other than arch or cachyos is an
# error with no change made.
omarchy_gpu_backend_resolve() {
  local etc=${OMARCHY_GPU_ETC_DIR:-/etc}
  local marker=$etc/omarchy/gpu-backend
  local value=${OMARCHY_GPU_BACKEND:-}
  local line

  if [[ -z $value && -f $marker && ! -L $marker ]]; then
    while IFS= read -r line || [[ -n $line ]]; do
      line=$(omarchy_gpu_trim "$line")
      [[ -n $line ]] || continue
      [[ $line == \#* ]] && continue
      value=$line
      break
    done <"$marker"
  fi

  if [[ -z $value ]]; then
    value=arch
  fi

  case $value in
    arch | cachyos)
      printf '%s\n' "$value"
      ;;
    *)
      echo "Error: invalid OMARCHY_GPU_BACKEND value '$value' (allowed: arch, cachyos). No changes made." >&2
      return 1
      ;;
  esac
}

omarchy_gpu_branch_devices() {
  printf '%s\n' "${OMARCHY_GPU_BRANCH_DEVICES:-}"
}

# Classifies every NVIDIA display-class device from cached sysfs IDs. Prints
# one of: open, 580xx, premaxwell, unsupported, mixed, none.
#
# Omarchy's stock detectors are consulted first for platform and NVIDIA
# presence (never lspci, which resumes runtime-suspended GPUs). The helper then
# owns the per-device table so unknown IDs fail closed without changing stock
# detector behavior.
omarchy_gpu_branch() {
  local pci_path=${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}
  local device vendor class device_id raw branch numeric
  local first_branch="" mixed=0 count=0
  local ids_580 ids_open

  ids_580=" $(printf '%s' "$OMARCHY_GPU_580XX_IDS" | tr '\n' ' ') "
  ids_open=" $(printf '%s' "$OMARCHY_GPU_OPEN_EXTRA_IDS" | tr '\n' ' ') "

  OMARCHY_GPU_BRANCH_DEVICES=""
  OMARCHY_GPU_BRANCH=""

  if omarchy-hw-aarch64-n1x || ! omarchy-hw-x86 || ! omarchy-hw-nvidia; then
    omarchy_gpu_branch_emit none
    return 0
  fi

  for device in "$pci_path"/*; do
    [[ -d $device ]] || continue
    [[ -r $device/vendor && -r $device/class && -r $device/device ]] || continue

    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    device_id=$(<"$device/device")
    vendor=${vendor,,}
    class=${class,,}
    device_id=${device_id,,}

    [[ $vendor == "0x10de" ]] || continue
    [[ $class == 0x03* ]] || continue
    ((count += 1))

    raw=${device_id#0x}
    branch=unsupported
    if [[ $raw =~ ^[0-9a-f]+$ ]]; then
      numeric=$((16#$raw))
      if [[ $ids_open == *" $raw "* ]] || ((numeric >= 0x1e00)); then
        branch=open
      elif [[ $ids_580 == *" $raw "* ]]; then
        branch=580xx
      elif ((numeric < 0x1340)); then
        branch=premaxwell
      fi
    fi

    OMARCHY_GPU_BRANCH_DEVICES+="${OMARCHY_GPU_BRANCH_DEVICES:+ }${device##*/}=${vendor}:${device_id}(${branch})"
    if [[ -z $first_branch ]]; then
      first_branch=$branch
    elif [[ $first_branch != "$branch" ]]; then
      mixed=1
    fi
  done

  if ((count == 0)); then
    omarchy_gpu_branch_emit none
  elif ((mixed)); then
    omarchy_gpu_branch_emit mixed
  else
    omarchy_gpu_branch_emit "$first_branch"
  fi
}

omarchy_gpu_branch_emit() {
  # shellcheck disable=SC2034 # read by callers after running omarchy_gpu_branch
  OMARCHY_GPU_BRANCH=$1
  printf '%s\n' "$1"
}

omarchy_gpu_flags_include_all() {
  local flags=$1
  shift
  local flag

  for flag; do
    if [[ " $flags " != *" $flag "* ]]; then
      return 1
    fi
  done
}

# True when at least one of the alternative Linux flag names is present.
omarchy_gpu_flags_include_any() {
  local flags=$1
  shift
  local flag

  for flag; do
    if [[ " $flags " == *" $flag "* ]]; then
      return 0
    fi
  done
  return 1
}

omarchy_gpu_flags_v2() {
  omarchy_gpu_flags_include_all "$1" cx16 lahf_lm popcnt sse4_1 sse4_2 ssse3 &&
    omarchy_gpu_flags_include_any "$1" pni sse3
}

omarchy_gpu_flags_v3() {
  omarchy_gpu_flags_v2 "$1" &&
    omarchy_gpu_flags_include_all "$1" avx avx2 bmi1 bmi2 f16c fma movbe &&
    omarchy_gpu_flags_include_any "$1" lzcnt abm &&
    omarchy_gpu_flags_include_any "$1" osxsave xsave
}

omarchy_gpu_flags_v4() {
  omarchy_gpu_flags_v3 "$1" &&
    omarchy_gpu_flags_include_all "$1" avx512f avx512bw avx512cd avx512dq avx512vl
}

omarchy_gpu_zen4_or_later() {
  local family=$1 model=$2

  # Reviewed AMD CPUID family/model table for Zen 4 (family 25: Genoa/Bergamo
  # 16-31, Raphael/Phoenix/Hawk Point 96-127) and Zen 5 (family 26).
  # Later families wait until verified against published CachyOS znver4 builds.
  if ((family == 25 && ((model >= 16 && model <= 31) || (model >= 96 && model <= 127)))); then
    return 0
  fi
  if ((family == 26 && model >= 0 && model <= 127)); then
    return 0
  fi
  return 1
}

# Selects the CachyOS repository CPU tier from /proc/cpuinfo facts. Prints:
# generic, v3, v4 or znver4. Missing or ambiguous facts downgrade, never above
# the CPU's detected capability.
omarchy_gpu_tier() {
  local cpuinfo=${OMARCHY_CPUINFO_PATH:-/proc/cpuinfo}
  local vendor="" family="" model="" flags="" vendor_lc=""
  local -a fields=()

  if [[ ! -r $cpuinfo ]]; then
    printf 'generic\n'
    return 0
  fi

  mapfile -t fields < <(awk -F: '
    /^vendor_id[[:space:]]*:/ && !vendor { sub(/^[^:]*:[[:space:]]*/, ""); vendor=$0 }
    /^cpu family[[:space:]]*:/ && !family { sub(/^[^:]*:[[:space:]]*/, ""); family=$0 }
    /^model[[:space:]]*:/ && !model { sub(/^[^:]*:[[:space:]]*/, ""); model=$0 }
    /^flags[[:space:]]*:/ && !flags { sub(/^[^:]*:[[:space:]]*/, ""); flags=$0 }
    END { print vendor; print family; print model; print flags }
  ' "$cpuinfo" 2>/dev/null)
  vendor=$(omarchy_gpu_trim "${fields[0]:-}")
  family=$(omarchy_gpu_trim "${fields[1]:-}")
  model=$(omarchy_gpu_trim "${fields[2]:-}")
  flags=$(omarchy_gpu_trim "${fields[3]:-}")
  flags=${flags,,}
  vendor_lc=${vendor,,}

  if [[ -z $vendor || -z $family || -z $model || -z $flags ]]; then
    printf 'generic\n'
    return 0
  fi
  if [[ $vendor_lc != "genuineintel" && $vendor_lc != "authenticamd" ]]; then
    printf 'generic\n'
    return 0
  fi
  if [[ ! $family =~ ^[0-9]+$ || ! $model =~ ^[0-9]+$ ]]; then
    printf 'generic\n'
    return 0
  fi
  family=$((10#$family))
  model=$((10#$model))

  if ! omarchy_gpu_flags_v3 "$flags"; then
    printf 'generic\n'
    return 0
  fi
  if ! omarchy_gpu_flags_v4 "$flags"; then
    printf 'v3\n'
    return 0
  fi
  if [[ $vendor_lc == "authenticamd" ]] && omarchy_gpu_zen4_or_later "$family" "$model"; then
    printf 'znver4\n'
  else
    printf 'v4\n'
  fi
}

# Prints the package/repository plan for a supported branch and tier as
# key/value lines:
#   tier_repo, tier_mirrorlist, mirrorlist_packages, repo_sections,
#   kernel_package, module_package, fallback_package, driver_userspace_package,
#   install_packages, forbidden_packages
# Returns 1 for branches and tiers that have no package plan (no-ops and fail
# closed cases).
omarchy_gpu_package_plan() {
  local branch=${1:-} tier=${2:-}
  local tier_repo="" tier_mirrorlist="" mirrorlist_packages="" repo_sections=""
  local kernel_package=linux-cachyos
  local module_package="" fallback_package="" driver_package=""
  local install_packages=""
  local forbidden_packages="chwd cachyos-drm-awaiter cachyos-hooks cachyos-settings cachyos-branding systemd-boot-manager cachyos-ananicy-rules cachyos-rate-mirrors"

  case $tier in
    generic)
      tier_repo=cachyos
      tier_mirrorlist=cachyos-mirrorlist
      mirrorlist_packages="cachyos-mirrorlist"
      repo_sections="cachyos"
      ;;
    v3)
      tier_repo=cachyos-v3
      tier_mirrorlist=cachyos-v3-mirrorlist
      mirrorlist_packages="cachyos-v3-mirrorlist cachyos-mirrorlist"
      repo_sections="cachyos-v3 cachyos"
      ;;
    v4)
      tier_repo=cachyos-v4
      tier_mirrorlist=cachyos-v4-mirrorlist
      mirrorlist_packages="cachyos-v4-mirrorlist cachyos-mirrorlist"
      repo_sections="cachyos-v4 cachyos"
      ;;
    znver4)
      tier_repo=cachyos-znver4
      tier_mirrorlist=cachyos-v4-mirrorlist
      mirrorlist_packages="cachyos-v4-mirrorlist cachyos-mirrorlist"
      repo_sections="cachyos-znver4 cachyos"
      ;;
    *)
      return 1
      ;;
  esac

  case $branch in
    open)
      module_package=linux-cachyos-nvidia-open
      fallback_package=linux-omarchy-nvidia-open
      driver_package=nvidia-utils
      install_packages="linux-cachyos $module_package nvidia-utils libva-nvidia-driver nvidia-container-toolkit $fallback_package"
      ;;
    580xx)
      module_package=linux-cachyos-nvidia-580xx
      fallback_package=linux-omarchy-nvidia-580xx
      driver_package=nvidia-580xx-utils
      install_packages="linux-cachyos $module_package nvidia-580xx-utils nvidia-container-toolkit $fallback_package"
      ;;
    *)
      return 1
      ;;
  esac

  printf 'tier_repo %s\n' "$tier_repo"
  printf 'tier_mirrorlist %s\n' "$tier_mirrorlist"
  printf 'mirrorlist_packages %s\n' "$mirrorlist_packages"
  printf 'repo_sections %s\n' "$repo_sections"
  printf 'kernel_package %s\n' "$kernel_package"
  printf 'module_package %s\n' "$module_package"
  printf 'fallback_package %s\n' "$fallback_package"
  printf 'driver_userspace_package %s\n' "$driver_package"
  printf 'install_packages %s\n' "$install_packages"
  printf 'forbidden_packages %s\n' "$forbidden_packages"
}

# True when either Omarchy's boot state or the firmware Secure Boot efivar (or
# mokutil, when present) reports Secure Boot enabled. Read-only.
omarchy_gpu_secure_boot_enabled() {
  local boot_state=${OMARCHY_GPU_BOOT_STATE_PATH:-/var/lib/omarchy/boot/state}
  local efivar_dir=${OMARCHY_GPU_EFIVAR_DIR:-/sys/firmware/efi/efivars}
  local file line key value raw mokutil_state=""

  if [[ -r $boot_state ]]; then
    while IFS='=' read -r key value || [[ -n $key ]]; do
      key=$(omarchy_gpu_trim "$key")
      value=$(omarchy_gpu_trim "$value")
      if [[ $key == "secure_boot" && $value == "enabled" ]]; then
        return 0
      fi
    done <"$boot_state"
  fi

  for file in "$efivar_dir"/SecureBoot-*; do
    [[ -r $file ]] || continue
    raw=$(od -An -t u1 -j 4 -N 1 -- "$file" 2>/dev/null | tr -d '[:space:]')
    if [[ $raw == "1" ]]; then
      return 0
    fi
  done

  if command -v mokutil >/dev/null 2>&1; then
    mokutil_state=$(mokutil --sb-state 2>/dev/null || true)
    if [[ ${mokutil_state,,} == *"secureboot enabled"* ]]; then
      return 0
    fi
  fi
  return 1
}

# Reads one key from a parsed key/value state file (never sourced). Prints the
# last value for the key and returns 0 when non-empty, 1 otherwise.
omarchy_gpu_state_value() {
  local key=$1
  local file=${2:-${OMARCHY_GPU_STATE_FILE:-${OMARCHY_GPU_VAR_DIR:-/var/lib/omarchy/gpu-backend}/state}}
  local line k v value=""

  [[ -f $file && ! -L $file ]] || return 1
  while IFS='=' read -r k v; do
    if [[ $k == "$key" ]]; then
      value=$v
    fi
  done <"$file"
  printf '%s\n' "$value"
  [[ -n $value ]]
}

# ── repository block planning ────────────────────────────────────────────────

omarchy_gpu_bottom_include_block() {
  cat <<'EOF'
# Appended at the bottom, after [omarchy], [core], [extra], and [multilib], only
# while OMARCHY_GPU_BACKEND=cachyos is active.
Include = /etc/pacman.d/omarchy-cachyos-repos.conf
EOF
}

omarchy_gpu_pacman_has_bottom_include() {
  local pacman_conf=$1
  local line seen_include=0

  [[ -r $pacman_conf ]] || return 1
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line =~ ^[[:space:]]*Include[[:space:]]*=[[:space:]]*/etc/pacman\.d/omarchy-cachyos-repos\.conf[[:space:]]*$ ]]; then
      seen_include=1
    elif ((seen_include)) && [[ $line =~ ^[[:space:]]*\[[^]]+\][[:space:]]*$ ]]; then
      return 1
    fi
  done <"$pacman_conf"
  ((seen_include))
}

omarchy_gpu_write_file() {
  local file=$1 tmp
  tmp=$(mktemp "${file}.omarchy.XXXXXX") || return 1
  if [[ -e $file ]]; then
    cp -p "$file" "$tmp" 2>/dev/null || true
  else
    chmod 0644 "$tmp" 2>/dev/null || true
  fi
  cat >"$tmp" || {
    rm -f "$tmp"
    return 1
  }
  if ! mv -f "$tmp" "$file"; then
    rm -f "$tmp"
    return 1
  fi
}

# Appends the managed bottom Include block to a pacman.conf copy, removing any
# earlier copy of the managed lines first so it can only appear at the bottom.
omarchy_gpu_append_bottom_include() {
  local pacman_conf=$1
  local line
  local -a lines=()

  [[ -e $pacman_conf ]] || : >"$pacman_conf" || return 1
  while IFS= read -r line || [[ -n $line ]]; do
    case $line in
      "# Appended at the bottom, after [omarchy], [core], [extra], and [multilib], only" | \
        "# while OMARCHY_GPU_BACKEND=cachyos is active." | \
        "Include = /etc/pacman.d/omarchy-cachyos-repos.conf")
        continue
        ;;
    esac
    lines+=("$line")
  done <"$pacman_conf"
  while ((${#lines[@]} > 0)) && [[ -z ${lines[-1]} ]]; do
    unset 'lines[-1]'
  done

  {
    if ((${#lines[@]} > 0)); then
      printf '%s\n' "${lines[@]}"
      printf '\n'
    fi
    omarchy_gpu_bottom_include_block
  } | omarchy_gpu_write_file "$pacman_conf"
}

omarchy_gpu_remove_bottom_include() {
  local pacman_conf=$1
  local line
  local -a lines=()

  [[ -e $pacman_conf ]] || return 0
  while IFS= read -r line || [[ -n $line ]]; do
    case $line in
      "# Appended at the bottom, after [omarchy], [core], [extra], and [multilib], only" | \
        "# while OMARCHY_GPU_BACKEND=cachyos is active." | \
        "Include = /etc/pacman.d/omarchy-cachyos-repos.conf")
        continue
        ;;
    esac
    lines+=("$line")
  done <"$pacman_conf"
  while ((${#lines[@]} > 0)) && [[ -z ${lines[-1]} ]]; do
    unset 'lines[-1]'
  done
  if ((${#lines[@]} > 0)); then
    printf '%s\n' "${lines[@]}" | omarchy_gpu_write_file "$pacman_conf"
  else
    : | omarchy_gpu_write_file "$pacman_conf"
  fi
}

# Prints the managed repo file content for the bootstrap or mirrorlist phase.
# The sections are emitted in the given order (tier then generic cachyos).
omarchy_gpu_render_repo_file() {
  local mode=${1:-}
  shift
  local section arch_path mirrorlist first=1

  case $mode in
    bootstrap | mirrorlist) ;;
    *) return 1 ;;
  esac

  for section; do
    case $section in
      cachyos)
        arch_path="\$arch"
        mirrorlist=cachyos-mirrorlist
        ;;
      cachyos-v3)
        arch_path="\$arch_v3"
        mirrorlist=cachyos-v3-mirrorlist
        ;;
      cachyos-v4 | cachyos-znver4)
        arch_path="\$arch_v4"
        mirrorlist=cachyos-v4-mirrorlist
        ;;
      *) return 1 ;;
    esac

    ((first)) || printf '\n'
    first=0
    printf '[%s]\n' "$section"
    printf 'SigLevel = Required DatabaseOptional\n'
    if [[ $mode == "bootstrap" ]]; then
      printf 'Server = %s/%s/%s\n' "$OMARCHY_GPU_CACHYOS_MIRROR_CDN77" "$arch_path" "\$repo"
      printf 'Server = %s/%s/%s\n' "$OMARCHY_GPU_CACHYOS_MIRROR_DOWNLOAD" "$arch_path" "\$repo"
    else
      printf 'Include = /etc/pacman.d/%s\n' "$mirrorlist"
    fi
  done
}

# True when gpg --with-colons output names the exact fingerprint.
omarchy_gpu_key_fingerprint_present() {
  local output=$1 expected=$2 line

  while IFS= read -r line; do
    if [[ $line == "fpr:::::::::$expected:" ]]; then
      return 0
    fi
  done <<<"$output"
  return 1
}

# True when gpg --with-colons output has a valid/ultimate public key entry.
omarchy_gpu_key_output_trusted() {
  local output=$1 line

  while IFS= read -r line; do
    if [[ $line == pub:f:* || $line == pub:u:* ]]; then
      return 0
    fi
  done <<<"$output"
  return 1
}

omarchy_gpu_pacman_etc_state() {
  local etc=$1
  local marker=$etc/omarchy/gpu-backend
  local repo_file=$etc/pacman.d/omarchy-cachyos-repos.conf

  [[ -f $marker && ! -L $marker ]] || return 1
  [[ -f $repo_file && ! -L $repo_file ]] || return 1
  [[ $(stat -c '%u' -- "$repo_file" 2>/dev/null || echo "") == "0" ]] || return 1
  [[ $(stat -c '%u' -- "$marker" 2>/dev/null || echo "") == "0" ]] || return 1
  return 0
}

# Adds the managed bottom Include to a rendered pacman.conf only when the
# target root's marker selects cachyos and its managed repo file exists as a
# root-owned regular file. Invalid marker values are an error.
omarchy_gpu_apply_pacman_include() {
  local pacman_conf=$1 etc=$2
  local backend

  backend=$(OMARCHY_GPU_BACKEND='' OMARCHY_GPU_ETC_DIR="$etc" omarchy_gpu_backend_resolve) || return 1
  [[ $backend == "cachyos" ]] || return 0
  omarchy_gpu_pacman_etc_state "$etc" || return 0
  omarchy_gpu_append_bottom_include "$pacman_conf"
}

# Fails closed when the backend marker selects cachyos, the managed repo file
# is in place, and the rendered pacman.conf no longer carries the managed
# bottom Include. Before apply (or on hosts where apply is a no-op), there is
# no managed repo file and verification leaves pacman.conf alone.
omarchy_gpu_verify_pacman_include() {
  local pacman_conf=$1 etc=$2
  local backend

  backend=$(OMARCHY_GPU_BACKEND='' OMARCHY_GPU_ETC_DIR="$etc" omarchy_gpu_backend_resolve) || return 1
  [[ $backend == "cachyos" ]] || return 0
  omarchy_gpu_pacman_etc_state "$etc" || return 0
  if ! omarchy_gpu_pacman_has_bottom_include "$pacman_conf"; then
    echo "Error: OMARCHY_GPU_BACKEND=cachyos is active, but $pacman_conf no longer includes the managed CachyOS repositories at the bottom." >&2
    echo "Restore 'Include = /etc/pacman.d/omarchy-cachyos-repos.conf' at the bottom of $pacman_conf, or run 'omarchy gpu backend rollback'." >&2
    return 1
  fi
  return 0
}
