install_apple_spi_keyboard_quirk() {
  local quirks_dir="$1" quirk
  quirk=$(<"$OMARCHY_PATH/default/libinput/99-omarchy-macbookpro13-3.quirks")

  sudo mkdir -p -m 755 -- "$quirks_dir"
  # Migrations run per user. Serialize updates to the system-wide file.
  sudo flock "$quirks_dir" bash -euc '
    file=$(realpath -m -- "$1")
    if grep -qxF "[Omarchy MacBookPro13,3 SPI Keyboard]" "$file" 2>/dev/null; then
      exit 0
    fi

    stage=$(mktemp -- "$file.XXXXXX")
    cleanup() { rm -f -- "$stage"; }
    trap cleanup EXIT
    printf "%s\n\n" "$2" > "$stage"
    # Libinput uses the last matching value. Keep user sections after ours.
    if [[ -e $file ]]; then
      cat -- "$file" >> "$stage"
      cp --attributes-only --preserve=mode,ownership,xattr -- "$file" "$stage"
    else
      chmod 644 "$stage"
    fi
    mv -T -- "$stage" "$file"
  ' bash "$quirks_dir/local-overrides.quirks" "$quirk"
}
