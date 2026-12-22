echo "Move legacy Apple Silicon screen-share picker and voxtype builds to packaged builds"

# Legacy omarchy-mac installed hyprland-preview-share-picker-git and built
# voxtype from AUR source on aarch64. Match exact package names on Apple
# Silicon only so x86 user opt-ins and voxtype-bin (which provides voxtype)
# stay untouched, while still catching packages backed by a leftover
# [omarchy-aarch64] sync database.
omarchy-hw-aarch64-apple || exit 0

installed=$(pacman -Qq)

if grep -Fxq 'voxtype' <<<"$installed"; then
  if ! pacman -Si omarchy/voxtype-bin >/dev/null 2>&1; then
    echo "Waiting for omarchy/voxtype-bin before replacing voxtype"
    exit 75
  fi
  omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/voxtype-bin
fi

if grep -Fxq 'hyprland-preview-share-picker-git' <<<"$installed"; then
  picker_ver=$(LC_ALL=C pacman -Si omarchy/hyprland-preview-share-picker 2>/dev/null | awk '/^Version[[:space:]]*:/ { print $NF; exit }') || picker_ver=""
  if [[ -z $picker_ver ]] || (( $(vercmp "$picker_ver" 0.3.0.r3.g07602ef-3) < 0 )); then
    echo "Waiting for omarchy/hyprland-preview-share-picker >= 0.3.0.r3.g07602ef-3 before replacing hyprland-preview-share-picker-git"
    exit 75
  fi
  omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/hyprland-preview-share-picker
fi
