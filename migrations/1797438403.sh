echo "Use signed v4l2loopback and OpenRazer modules on linux-omarchy"

omarchy-pkg-present linux-omarchy || exit 0
if ! omarchy-pkg-present v4l2loopback-dkms &&
  ! omarchy-pkg-present openrazer-driver-dkms &&
  ! omarchy-pkg-present linux-omarchy-openrazer; then
  exit 0
fi

# Ignore module trees kept around by kernel-modules-hook after a kernel upgrade.
kernel_dir=""
multi_kernel=0
for pkgbase in /usr/lib/modules/*/pkgbase; do
  [[ -f $pkgbase ]] || continue
  dir=${pkgbase%/pkgbase}
  owner=$(pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
  if [[ $owner == "linux-omarchy" ]]; then
    if [[ -n $kernel_dir ]]; then
      echo "Waiting for a single installed linux-omarchy module tree"
      exit 75
    fi
    kernel_dir=$dir
  else
    multi_kernel=1
  fi
done
[[ -n $kernel_dir ]] || exit 0
release=${kernel_dir##*/}

while read -r pattern; do
  # IgnorePkg entries are shell globs, not literal package names.
  # shellcheck disable=SC2053
  [[ linux-omarchy == $pattern ]] && exit 0
done < <(pacman-conf IgnorePkg)

kernel_version=$(expac -Q '%v' linux-omarchy)
# shellcheck disable=SC2016
dkms_override='if [[ -r /usr/lib/modules/$kernelver/pkgbase && $(<"/usr/lib/modules/$kernelver/pkgbase") == "linux-omarchy" ]]; then
  BUILD_EXCLUSIVE_KERNEL="^$"
fi'

migrate_driver() {
  local dkms_pkg=$1 prebuilt=$2 dkms_module=$3
  shift 3
  local keep_dkms=$multi_kernel override="/etc/dkms/$dkms_module.conf"
  local file module status version owner path installed_dkms
  local -a targets=("$prebuilt")

  # Pacman also matches providers such as openrazer-driver.
  installed_dkms=$(pacman -Qq -- "$dkms_pkg" 2>/dev/null || true)
  if (( keep_dkms )); then
    [[ $installed_dkms == "$dkms_pkg" ]] || return 0
    if [[ -e $override || -L $override ]]; then
      if [[ ! -f $override || -L $override || $(<"$override") != "$dkms_override" ]]; then
        echo "Keeping the existing DKMS configuration in $override; skipping $prebuilt"
        return 0
      fi
    fi
    # More specific local overrides are sourced after this one by DKMS.
    for file in "/etc/dkms/$dkms_module-"*.conf; do
      if [[ -e $file || -L $file ]]; then
        echo "Keeping the existing DKMS configuration in $file; skipping $prebuilt"
        return 0
      fi
    done
  elif [[ $installed_dkms == "$dkms_pkg" ]] || omarchy-pkg-present "$prebuilt"; then
    # The companion supplies the OpenRazer userspace files and conflicts with DKMS.
    targets+=(openrazer-driver)
  else
    return 0
  fi

  if ! omarchy-pkg-present "${targets[@]}"; then
    if ! expac -S1 -l $'\n' '%D' "$prebuilt" | grep -Fx "linux-omarchy=$kernel_version" >/dev/null ||
      ! pacman -Si "${targets[@]}" &>/dev/null; then
      echo "Waiting for ${targets[*]} matching linux-omarchy $kernel_version"
      exit 75
    fi
    omarchy-state set reboot-required
    sudo pacman -S --noconfirm --needed --ask 4 "${targets[@]}"
  fi

  for module in "$@"; do
    path="$kernel_dir/extramodules/$module.ko.zst"
    if [[ ! -f $path || $(pacman -Qoq -- "$path" 2>/dev/null) != "$prebuilt" ]]; then
      echo "Missing $module from $prebuilt for $release" >&2
      exit 1
    fi
  done

  if (( keep_dkms )); then
    if [[ ! -e $override ]]; then
      # DKMS reads this for future kernel versions too, without changing other kernels.
      sudo bash -o noclobber -c 'umask 022; cat > "$1"' bash "$override" <<<"$dkms_override"
    fi
    status=$(dkms status -m "$dkms_module" -k "$release")
    while IFS= read -r version; do
      omarchy-state set reboot-required
      sudo dkms unbuild "$version" -k "$release"
    done < <(awk -F, '/: (built|installed)/ { print $1 }' <<<"$status")
  fi

  # Remove only orphaned copies in updates/dkms that could shadow the prebuilt files.
  if [[ ! -L $kernel_dir/updates && ! -L $kernel_dir/updates/dkms ]]; then
    for module in "$@"; do
      for file in "$kernel_dir/updates/dkms/$module.ko"{,.zst,.xz,.gz}; do
        if [[ -f $file && ! -L $file ]] &&
          ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
          [[ $owner == "error: No package owns $file" ]]; then
          omarchy-state set reboot-required
          sudo rm -f -- "$file"
        fi
      done
    done
  fi

  sudo depmod "$release"
  for module in "$@"; do
    path=$(modinfo -k "$release" -n "$module")
    if [[ $(pacman -Qoq -- "$path" 2>/dev/null) != "$prebuilt" ]]; then
      echo "$release does not resolve $module to $prebuilt" >&2
      exit 1
    fi
  done

  # Pacman's boot image hook can run before the old DKMS modules are removed.
  sudo omarchy-boot-rebuild linux-omarchy
}

# The original v4l2loopback migration already covers single-kernel installs.
if (( multi_kernel )); then
  migrate_driver v4l2loopback-dkms linux-omarchy-v4l2loopback v4l2loopback v4l2loopback
fi

# OpenRazer's signed packages are x86-only and also serve external peripherals.
if omarchy-hw-x86; then
  migrate_driver openrazer-driver-dkms linux-omarchy-openrazer openrazer-driver \
    razerkbd razermouse razerkraken razeraccessory
fi
