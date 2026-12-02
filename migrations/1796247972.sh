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

if omarchy-pkg-present nvidia-open-dkms linux-omarchy; then
  declare -A target_pkg=()
  for file in /usr/lib/modules/*/pkgbase; do
    [[ -f $file ]] || continue
    pkgbase=$(<"$file")
    case $pkgbase in
      linux-omarchy) target_pkg[$pkgbase]=linux-omarchy-nvidia-open ;;
      linux) target_pkg[$pkgbase]=nvidia-open ;;
      linux-lts) target_pkg[$pkgbase]=nvidia-open-lts ;;
      *) exit 0 ;;
    esac
  done

  [[ -n ${target_pkg[linux-omarchy]:-} ]] || exit 0
  omarchy-pkg-present "${!target_pkg[@]}" || exit 0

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
  done

  sudo install -Dm644 /dev/null "$pending"
  sudo pacman -S --noconfirm --ask 4 "${target_pkg[@]}"
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo rm -f "$pending"
elif [[ -e $pending ]] && omarchy-pkg-present linux-omarchy-nvidia-open linux-omarchy; then
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo rm -f "$pending"
fi
