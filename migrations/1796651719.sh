echo "Clean leftover DKMS modules shadowing prebuilt linux-omarchy packages"

omarchy-pkg-present linux-omarchy || exit 0

pending="/var/lib/omarchy/migrations/1796651719.rebuild"

# Each entry: prebuilt_pkg:dkms_pkg:dkms_mod:module_basenames
entries=(
  "linux-omarchy-v4l2loopback:v4l2loopback-dkms:v4l2loopback:v4l2loopback"
  "linux-omarchy-nvidia-580xx:nvidia-580xx-dkms:nvidia:nvidia nvidia-modeset nvidia-uvm nvidia-drm nvidia-peermem"
  "linux-omarchy-ipu7:intel-ipu7-drivers-dkms:ipu7-drivers:intel-ipu7 intel-ipu7-isys intel-ipu7-psys ipu-acpi ipu-acpi-pdata ipu-acpi-common"
  "linux-omarchy-xpadneo:xpadneo-dkms:hid-xpadneo:hid-xpadneo"
  "linux-omarchy-openrazer:openrazer-driver-dkms:openrazer-driver:razerkbd razermouse razerkraken razeraccessory"
)

pkg_installed_exact() {
  [[ $(pacman -Qq -- "$1" 2>/dev/null || true) == "$1" ]]
}

clean_dkms_leftovers() {
  local dir=$1 kver=$2 prebuilt_pkg=$3 dkms_pkg=$4 dkms_mod=$5 ko_list=$6
  local mod file owner resolved dkms_out=""
  local -a ko_names=() candidates=()

  read -ra ko_names <<<"$ko_list"
  if [[ -d $dir/updates/dkms && ! -L $dir/updates/dkms ]]; then
    for mod in "${ko_names[@]}"; do
      for file in "$dir/updates/dkms/$mod.ko"{,.zst,.xz,.gz}; do
        if [[ -f $file && ! -L $file ]]; then
          candidates+=("$file")
        fi
      done
    done
  fi

  (( ${#candidates[@]} || has_dkms_dep )) || return 0
  pkg_installed_exact "$prebuilt_pkg" && ! pkg_installed_exact "$dkms_pkg" || return 0

  if (( ${#candidates[@]} )); then
    if command -v dkms >/dev/null 2>&1; then
      dkms_out=$(dkms status -m "$dkms_mod" -k "$kver" 2>/dev/null) || dkms_out=active
    fi
    if [[ -z $dkms_out ]]; then
      for file in "${candidates[@]}"; do
        if ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
          [[ $owner == "error: No package owns $file" ]]; then
          if [[ $prebuilt_pkg == "linux-omarchy-nvidia-580xx" && ! -e $pending ]]; then
            sudo install -Dm644 /dev/null "$pending"
          fi
          sudo rm -f -- "$file"
          depmod_needed=1
        fi
      done
    fi
  fi

  if (( ! depmod_needed && has_dkms_dep )); then
    for mod in "${ko_names[@]}"; do
      resolved=$(modinfo -k "$kver" -n "$mod" 2>/dev/null) || continue
      if [[ $resolved == */updates/dkms/* && ! -e $resolved ]]; then
        depmod_needed=1
        return 0
      fi
    done
  fi
}

owned_kvers=()
for pkgbase in /usr/lib/modules/*/pkgbase; do
  [[ -f $pkgbase ]] || continue
  dir=${pkgbase%/pkgbase}
  owner_pkg=$(LC_ALL=C pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
  [[ $owner_pkg == "linux-omarchy" ]] || continue
  kver=${dir##*/}
  owned_kvers+=("$kver")

  has_dkms_dep=0
  if grep -q "updates/dkms/" "$dir/modules.dep" 2>/dev/null; then
    has_dkms_dep=1
  fi
  if [[ ! -d $dir/updates/dkms || -L $dir/updates/dkms ]] && (( ! has_dkms_dep )); then
    continue
  fi

  depmod_needed=0
  for entry in "${entries[@]}"; do
    IFS=: read -r prebuilt_pkg dkms_pkg dkms_mod ko_list <<<"$entry"
    clean_dkms_leftovers "$dir" "$kver" "$prebuilt_pkg" "$dkms_pkg" "$dkms_mod" "$ko_list"
  done

  if (( depmod_needed )); then
    sudo depmod "$kver"
  fi
done

if [[ -e $pending ]]; then
  if pkg_installed_exact linux-omarchy-nvidia-580xx && ! pkg_installed_exact nvidia-580xx-dkms; then
    if (( ! ${#owned_kvers[@]} )); then
      echo "Waiting for linux-omarchy kernel tree before rebuilding boot images"
      exit 75
    fi
    for kver in "${owned_kvers[@]}"; do
      sudo depmod "$kver"
      for module in nvidia nvidia-modeset nvidia-uvm nvidia-drm; do
        file=$(modinfo -k "$kver" -n "$module" 2>/dev/null) || file=""
        if [[ -z $file || $(LC_ALL=C pacman -Qoq -- "$file" 2>/dev/null || true) != "linux-omarchy-nvidia-580xx" ]]; then
          echo "$kver does not resolve $module to linux-omarchy-nvidia-580xx; check for leftover DKMS modules" >&2
          exit 1
        fi
      done
    done
    sudo omarchy-boot-rebuild linux-omarchy
    omarchy-state set reboot-required
  fi
  sudo rm -f "$pending"
fi
