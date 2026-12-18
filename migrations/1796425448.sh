echo "Put the boot splash colors where the initramfs reads them"

# The initramfs now reads them from EFI/omarchy/splash-colors on the ESP the
# boot loader starts from. Write them there from the copy the login screen
# reads. The credential systemd-stub hands over stays for the boot images from
# before this change, a previous entry's or a snapshot's, which read only that.
# The colors are the machine's, which only wheel changes
# (omarchy-theme-set-splash).
[[ " $(id -Gn) " == *" wheel "* ]] || exit 0

# A checkout can run ahead of the package whose writer does this.
if ! grep -qF EFI/omarchy/splash-colors /usr/bin/omarchy-theme-set-splash-colors; then
  echo "Waiting for omarchy update with the boot splash colors on the ESP" >&2
  exit 75
fi

login_colors=/var/lib/omarchy/login/colors
if [[ -f $login_colors ]]; then
  colors=()
  for key in background foreground accent error; do
    value=$(sed -n "s/^$key=#\([0-9a-f]\{6\}\)\$/\1/p" "$login_colors" | head -n 1)
    [[ -z $value ]] || colors+=("$value")
  done
  # A copy the writer can't place is marked in the login screen's, so the next
  # theme change writes it again.
  if (( ${#colors[@]} == 4 )); then
    omarchy-theme-set-splash-colors "${colors[@]}" || true
  fi
fi
