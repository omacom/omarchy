echo "Move legacy Apple Silicon AUR screen-share picker and voxtype builds to packaged builds"

# Legacy omarchy-mac installed hyprland-preview-share-picker-git and built
# voxtype from AUR source on aarch64. Swap only foreign (AUR) installs on Apple
# Silicon so official packages and x86 user opt-ins stay untouched.
omarchy-hw-aarch64-apple || exit 0

foreign=$(pacman -Qqm 2>/dev/null || true)

if grep -Fxq 'hyprland-preview-share-picker-git' <<<"$foreign" &&
  pacman -Si omarchy/hyprland-preview-share-picker >/dev/null 2>&1; then
  omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/hyprland-preview-share-picker || true
fi

if grep -Fxq 'voxtype' <<<"$foreign" &&
  pacman -Si omarchy/voxtype-bin >/dev/null 2>&1; then
  omarchy-update-pacman -S --needed --noconfirm --ask=4 omarchy/voxtype-bin || true
fi
