echo "Switch single-kernel linux-omarchy systems to the prebuilt Intel IPU7 modules"

omarchy-pkg-present intel-ipu7-drivers-dkms linux-omarchy || exit 0

# The prebuilt driver has modules for linux-omarchy only.
pkgbases=$(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u || true)
[[ $pkgbases == "linux-omarchy" ]] || exit 0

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
installed_driver_version=$(expac -Q '%v' linux-omarchy-ipu7 2>/dev/null || true)

reason_flag="--asdeps"
if pacman -Qqe intel-ipu7-drivers-dkms &>/dev/null; then
  reason_flag="--asexplicit"
fi

# The signed split package is built at the same version as its kernel.
if [[ $installed_driver_version != "$kernel_version" ]]; then
  repo_driver_version=$(expac -S1 '%v' linux-omarchy-ipu7 2>/dev/null || true)
  if [[ $repo_driver_version != "$kernel_version" ]]; then
    echo "Waiting for linux-omarchy-ipu7 matching linux-omarchy $kernel_version"
    exit 75
  fi

  sudo pacman -S --needed --noconfirm "$reason_flag" linux-omarchy-ipu7
elif [[ $reason_flag == "--asexplicit" ]] && ! pacman -Qqe linux-omarchy-ipu7 &>/dev/null; then
  sudo pacman -D --asexplicit linux-omarchy-ipu7
fi

omarchy-state set reboot-required

# Both packages provide IPU7-DRIVERS-MODULE, so the camera keeps its dependency.
omarchy-pkg-drop intel-ipu7-drivers-dkms

for pkgbase in /usr/lib/modules/*/pkgbase; do
  [[ -f $pkgbase ]] || continue
  kver=$(basename "$(dirname "$pkgbase")")
  mod_path=$(modinfo -k "$kver" -n intel_ipu7 2>/dev/null || true)
  if [[ $mod_path == */updates/* ]]; then
    sudo depmod "$kver"
  fi
done
