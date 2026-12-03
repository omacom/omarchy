echo "Move legacy Apple Silicon AUR screen-share picker and voxtype builds to packaged builds"

# Legacy omarchy-mac installed hyprland-preview-share-picker-git and built
# voxtype from AUR source on aarch64. Swap only foreign (AUR) installs on Apple
# Silicon so official packages and x86 user opt-ins stay untouched.
omarchy-hw-aarch64-apple || exit 0

foreign=$(pacman -Qqm 2>/dev/null || true)

if grep -Fxq 'voxtype' <<<"$foreign" &&
  pacman -Si omarchy/voxtype-bin >/dev/null 2>&1; then
  if ! omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/voxtype-bin; then
    echo "Warning: could not replace voxtype with omarchy/voxtype-bin" >&2
  fi
fi

if grep -Fxq 'hyprland-preview-share-picker-git' <<<"$foreign"; then
  picker_ver=$(LC_ALL=C pacman -Si omarchy/hyprland-preview-share-picker 2>/dev/null | awk '/^Version[[:space:]]*:/ { print $NF; exit }') || picker_ver=""
  if [[ -n $picker_ver ]]; then
    if (( $(vercmp "$picker_ver" 0.3.0.r3.g07602ef-3) < 0 )); then
      echo "Waiting for omarchy/hyprland-preview-share-picker >= 0.3.0.r3.g07602ef-3 before replacing hyprland-preview-share-picker-git"
      exit 75
    fi
    if ! omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/hyprland-preview-share-picker; then
      echo "Warning: could not replace hyprland-preview-share-picker-git with omarchy/hyprland-preview-share-picker" >&2
    fi
  fi
fi
