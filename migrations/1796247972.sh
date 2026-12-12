echo "Switch multi-kernel linux-omarchy NVIDIA systems from DKMS to prebuilt modules"

# 1793685083 skipped machines that kept another kernel alongside linux-omarchy
# (such as 1789325478 keeping Arch's linux for recovery). Under EFI Secure Boot
# lockdown, linux-omarchy rejects locally signed DKMS modules. Replace
# nvidia-open-dkms with the matching prebuilt package for every installed kernel
# when all of them have prebuilt packages, and leave systems with other kernels
# on DKMS. Install explicitly so omarchy-update-orphan-pkgs -y cannot drop
# secondary kernel module packages. Run omarchy-boot-rebuild explicitly because
# NVIDIA early-KMS modules live in the initramfs and limine-mkinitcpio-hook can
# exit 0 after a failed build; a transient marker keeps retries safe.
pending="/var/lib/omarchy/migrations/1796247972.rebuild"

if [[ ! -e $pending ]]; then
  omarchy-pkg-present nvidia-open-dkms linux-omarchy || exit 0
  if ! omarchy-hw-nvidia-gsp; then
    echo "Skipping the swap to prebuilt NVIDIA open modules because no Turing-or-newer NVIDIA GPU was detected."
    exit 0
  fi
  if ! grep -qE '\[(integrity|confidentiality)\]' /sys/kernel/security/lockdown 2>/dev/null &&
    ! pacman -Qkk nvidia-open-dkms >/dev/null 2>&1; then
    echo "Keeping locally modified nvidia-open-dkms (Secure Boot lockdown is off)"
    exit 0
  fi
fi

declare -A target_pkg=() kernel_dir=()
for file in /usr/lib/modules/*/pkgbase; do
  [[ -f $file ]] || continue
  # kernel-modules-hook can leave an unowned tree for the running kernel.
  dir=${file%/pkgbase}
  pkgbase=$(pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
  case $pkgbase in
    linux-omarchy) pkg=linux-omarchy-nvidia-open ;;
    linux) pkg=nvidia-open ;;
    linux-lts) pkg=nvidia-open-lts ;;
    *)
      [[ -e $pending ]] || exit 0
      echo "Cannot finish the NVIDIA swap with an unsupported kernel: $pkgbase" >&2
      exit 1
      ;;
  esac
  if [[ -v kernel_dir[$pkgbase] ]]; then
    echo "Waiting for a single installed module tree for $pkgbase"
    exit 75
  fi
  target_pkg[$pkgbase]=$pkg
  kernel_dir[$pkgbase]=$dir
done

if [[ ! -v target_pkg[linux-omarchy] ]] || ! omarchy-pkg-present "${!target_pkg[@]}"; then
  [[ -e $pending ]] || exit 0
  echo "Cannot finish the NVIDIA swap without the installed kernel packages" >&2
  exit 1
fi

# Early KMS needs all four modules. The stock packages' unversioned kernel
# dependencies do not prove that their files target the installed release.
modules=(nvidia nvidia-modeset nvidia-uvm nvidia-drm)
has_modules() {
  local prefix=$1 files=$2 module
  for module in "${modules[@]}"; do
    grep -Fxq -e "$prefix/$module.ko" -e "$prefix/$module.ko.zst" \
      -e "$prefix/$module.ko.xz" -e "$prefix/$module.ko.gz" <<<"$files" || return 1
  done
}

installed_modules_ready() {
  local kernel prefix file
  local -a owned
  for kernel in "${!target_pkg[@]}"; do
    prefix=${kernel_dir[$kernel]}/extramodules
    owned=()
    for file in "$prefix"/nvidia*.ko*; do
      [[ -f $file ]] || continue
      if [[ $(pacman -Qoq -- "$file" 2>/dev/null) == "${target_pkg[$kernel]}" ]]; then
        owned+=("$file")
      fi
    done
    has_modules "$prefix" "$(printf '%s\n' "${owned[@]}")" || return 1
  done
}

if omarchy-pkg-present nvidia-open-dkms || ! installed_modules_ready; then
  declare -A target=()
  for kernel in "${!target_pkg[@]}"; do
    pkg=${target_pkg[$kernel]}
    installed_kernel=$(expac -Q '%v' "$kernel")
    repo_kernel=$(expac -S1 '%v' "$kernel" 2>/dev/null || true)
    if [[ -z $repo_kernel || $repo_kernel != "$installed_kernel" ]]; then
      echo "Waiting for $kernel $installed_kernel to match configured repositories"
      exit 75
    fi

    mapfile -t reqs < <(expac -S1 -l $'\n' '%D' "$pkg" 2>/dev/null || true)
    if (( ! ${#reqs[@]} )) || [[ -z ${reqs[0]} ]]; then
      echo "Waiting for $pkg to reach configured repositories"
      exit 75
    fi

    dep_rc=0
    dep_err=$(LC_ALL=C pacman -T "${reqs[@]}" 2>&1 >/dev/null) || dep_rc=$?
    if (( dep_rc == 127 )) && [[ -z $dep_err ]]; then
      echo "Waiting for $pkg matching installed packages (${reqs[*]})"
      exit 75
    elif (( dep_rc != 0 )); then
      printf '%s\n' "$dep_err" >&2
      exit "$dep_rc"
    fi

    selection=$(pacman -Sddp --print-format '%r %v' "$pkg")
    read -r repo version <<<"$selection"
    target[$kernel]="$repo/$pkg=$version"
  done

  sudo pacman -Sw --noconfirm "${target[@]}"
  for kernel in "${!target_pkg[@]}"; do
    location=$(pacman -Sddp --print-format '%l' "${target[$kernel]}")
    if [[ $location != file://* ]]; then
      echo "Cannot locate the downloaded ${target_pkg[$kernel]} archive" >&2
      exit 1
    fi
    files=$(bsdtar -tf "${location#file://}")
    if ! has_modules "${kernel_dir[$kernel]#/}/extramodules" "$files"; then
      echo "Waiting for ${target_pkg[$kernel]} containing NVIDIA modules for ${kernel_dir[$kernel]##*/}"
      exit 75
    fi
  done

  sudo install -Dm644 /dev/null "$pending"
  sudo pacman -S --asexplicit --noconfirm --ask 4 "${target[@]}"
fi

if omarchy-pkg-present nvidia-open-dkms || ! installed_modules_ready; then
  echo "The NVIDIA package swap is incomplete" >&2
  exit 1
fi

# kernel-modules-hook restores removed DKMS modules for the running kernel when
# another kernel upgrades in the same transaction; DKMS then either leaves them
# in place or saves them as original_module and restores them on removal,
# shadowing extramodules/. A stopped transaction can also leave package files
# in place before depmod.
for kernel in "${!target_pkg[@]}"; do
  release=${kernel_dir[$kernel]##*/}
  dkms_out=""
  if command -v dkms >/dev/null 2>&1; then
    dkms_out=$(dkms status -m nvidia -k "$release" 2>/dev/null) || dkms_out=active
  fi
  if [[ -z $dkms_out ]]; then
    for file in "${kernel_dir[$kernel]}/updates/dkms/"{nvidia,nvidia-modeset,nvidia-uvm,nvidia-drm,nvidia-peermem}.ko{,.zst,.xz,.gz}; do
      if [[ -f $file && ! -L $file ]] &&
        ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
        [[ $owner == "error: No package owns $file" ]]; then
        sudo rm -f -- "$file"
      fi
    done
  fi
  sudo depmod "$release"
  for module in "${modules[@]}"; do
    file=$(modinfo -k "$release" -n "$module" 2>/dev/null) || file=""
    if [[ -z $file || $(pacman -Qoq -- "$file" 2>/dev/null) != "${target_pkg[$kernel]}" ]]; then
      echo "$release does not resolve $module to ${target_pkg[$kernel]}; check for leftover DKMS modules" >&2
      exit 1
    fi
  done
done
sudo omarchy-boot-rebuild
omarchy-state set reboot-required
sudo rm -f "$pending"
