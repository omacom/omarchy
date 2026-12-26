# Enable Wayland IME (for Squeekboard tablet-mode OSK) and ANGLE GLES on
# Xiaomi Pad 9 Pro Max (yingtian).
if omarchy-hw-aarch64-android && omarchy-hw-match-device-tree "xiaomi,xring_o3-q81a-pad"; then
  for conf in ~/.config/chromium-flags.conf ~/.config/chrome-flags.conf; do
    [[ -f $conf ]] || continue
    for flag in --use-gl=angle --use-angle=gles --ignore-gpu-blocklist --enable-wayland-ime --wayland-text-input-version=3; do
      if ! sed -E 's/(^|[[:space:]])#.*$//' "$conf" | grep -Eq "(^|[[:space:]])${flag%%=*}(=|[[:space:]]|$)"; then
        [[ -z $(tail -c1 "$conf") ]] || echo >>"$conf"
        printf '%s\n' "$flag" >>"$conf"
      fi
    done
  done
fi
