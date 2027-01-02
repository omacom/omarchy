echo "Switch single-kernel linux-omarchy systems to the prebuilt Intel IPU7 modules"

omarchy-pkg-present intel-ipu7-drivers-dkms linux-omarchy || exit 0

# The prebuilt driver has modules for linux-omarchy only.
pkgbases=$(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u || true)
[[ $pkgbases == "linux-omarchy" ]] || exit 0

# A kernel pinned with IgnorePkg never moves in step with the module package, which would then block updates; it stays on DKMS.
while read -r pattern; do
  case linux-omarchy in $pattern) exit 0 ;; esac
done < <(LC_ALL=C pacman-conf IgnorePkg 2>/dev/null || true)

hard_dependents=$(expac -Q '%n %D' | awk '
  {
    for (i = 2; i <= NF; i++) {
      if ($i ~ /^intel-ipu7-drivers-dkms([<>=]|$)/) {
        print $1
        break
      }
    }
  }
' | paste -sd ' ' -)
if [[ -n $hard_dependents ]]; then
  echo "Keeping intel-ipu7-drivers-dkms for packages that require it: $hard_dependents"
  exit 0
fi

kernel_version=$(expac -Q '%v' linux-omarchy)
# The driver package can have its own release number.
driver_targets_installed_kernel() {
  expac "$1" -l $'\n' '%D' linux-omarchy-ipu7 2>/dev/null | grep -Fx -- "linux-omarchy=$kernel_version" >/dev/null
}

reason_flag="--asdeps"
if pacman -Qqe intel-ipu7-drivers-dkms &>/dev/null; then
  reason_flag="--asexplicit"
fi

if ! driver_targets_installed_kernel -Q; then
  if ! driver_targets_installed_kernel -S1; then
    echo "Waiting for linux-omarchy-ipu7 matching linux-omarchy $kernel_version"
    exit 75
  fi

  sudo pacman -S --noconfirm "$reason_flag" linux-omarchy-ipu7
elif [[ $reason_flag == "--asexplicit" ]] && ! pacman -Qqe linux-omarchy-ipu7 &>/dev/null; then
  sudo pacman -D --asexplicit linux-omarchy-ipu7
fi

omarchy-state set reboot-required

# Both packages provide IPU7-DRIVERS-MODULE, so the camera keeps its dependency.
omarchy-pkg-drop intel-ipu7-drivers-dkms

# kernel-modules-hook restores removed DKMS modules for the running kernel during
# a same-version kernel transaction; DKMS then saves them as original_module and
# restores them on removal, shadowing extramodules/. Clean unowned leftovers.
for pkgbase in /usr/lib/modules/*/pkgbase; do
  [[ -f $pkgbase ]] || continue
  dir=${pkgbase%/pkgbase}
  owner_pkg=$(pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
  [[ $owner_pkg == "linux-omarchy" ]] || continue
  kver=${dir##*/}
  dkms_out=""
  if command -v dkms >/dev/null 2>&1; then
    dkms_out=$(dkms status -m ipu7-drivers -k "$kver" 2>/dev/null) || dkms_out=active
  fi
  if [[ -z $dkms_out ]] && ! omarchy-pkg-present intel-ipu7-drivers-dkms && omarchy-pkg-present linux-omarchy-ipu7; then
    for file in "$dir/updates/dkms/"{intel-ipu7,intel-ipu7-isys,intel-ipu7-psys,ipu-acpi,ipu-acpi-pdata,ipu-acpi-common}.ko{,.zst,.xz,.gz}; do
      if [[ -f $file && ! -L $file ]] &&
        ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
        [[ $owner == "error: No package owns $file" ]]; then
        sudo rm -f -- "$file"
      fi
    done
  fi
  sudo depmod "$kver"
done
