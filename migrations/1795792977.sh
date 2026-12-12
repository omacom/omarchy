echo "Install OpenRazer on Razer laptops so the keyboard lighting follows the theme"

omarchy-hw-razer && omarchy-pkg-present linux-omarchy || exit 0

# A kernel pinned with IgnorePkg never moves in step with the module package, which would then block updates.
while read -r pattern; do
  case linux-omarchy in $pattern) exit 0 ;; esac
done < <(LC_ALL=C pacman-conf IgnorePkg 2>/dev/null || true)

# The modules only install next to the kernel they were built with.
installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(pacman -Si linux-omarchy-openrazer 2>/dev/null | grep -o -m1 'linux-omarchy=[^ ]*' || true)

if [[ $offered != "linux-omarchy=$installed" ]] || ! pacman -Si openrazer-driver &>/dev/null; then
  echo "Waiting for linux-omarchy-openrazer $installed to reach this machine's packages"
  exit 75
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" OMARCHY_INSTALL_USER="$USER" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/razer.sh"
'

# kernel-modules-hook restores removed DKMS modules for the running kernel during
# a same-version kernel transaction; DKMS then leaves them in updates/dkms/,
# shadowing extramodules/. Clean unowned leftovers when replacing openrazer-driver-dkms.
if [[ $(pacman -Qq -- openrazer-driver-dkms 2>/dev/null || true) != "openrazer-driver-dkms" ]] && omarchy-pkg-present linux-omarchy-openrazer; then
  for pkgbase in /usr/lib/modules/*/pkgbase; do
    [[ -f $pkgbase ]] || continue
    dir=${pkgbase%/pkgbase}
    owner_pkg=$(pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
    [[ $owner_pkg == "linux-omarchy" ]] || continue
    kver=${dir##*/}
    dkms_out=""
    if command -v dkms >/dev/null 2>&1; then
      dkms_out=$(dkms status -m openrazer-driver -k "$kver" 2>/dev/null) || dkms_out=active
    fi
    if [[ -z $dkms_out ]]; then
      for file in "$dir/updates/dkms/"{razerkbd,razermouse,razerkraken,razeraccessory}.ko{,.zst,.xz,.gz}; do
        if [[ -f $file && ! -L $file ]] &&
          ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
          [[ $owner == "error: No package owns $file" ]]; then
          sudo rm -f -- "$file"
        fi
      done
    fi
    sudo depmod "$kver"
  done
fi

# Only lands now if this session already holds the group; otherwise at the first theme change after a reboot.
omarchy-theme-set-keyboard-razer
