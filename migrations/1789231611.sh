echo "Restrict /boot so it is not world-accessible"

fstab_needs_boot_masks() {
  local fstab=$1
  awk '$1 !~ /^#/ && $2 == "/boot" && $3 == "vfat" && !($4 ~ /(^|,)fmask=0?[0-7]77(,|$)/ && $4 ~ /(^|,)dmask=0?[0-7]77(,|$)/) { found=1 } END { exit found ? 0 : 1 }' <<<"$fstab"
}

# Already private, and fstab does not need a mask rewrite: nothing to authorize.
# An unreadable fstab is not the same as "no rewrite needed".
if [[ -d /boot ]] && [[ $(stat -c %a /boot 2>/dev/null || stat -f %OLp /boot) == 700 ]]; then
  if [[ ! -e /boot/loader/random-seed ]] || [[ $(stat -c %a /boot/loader/random-seed 2>/dev/null || stat -f %OLp /boot/loader/random-seed) == 600 ]]; then
    if [[ ! -e /etc/fstab ]]; then
      exit 0
    elif [[ -r /etc/fstab ]]; then
      fstab_needs_boot_masks "$(cat /etc/fstab)" || exit 0
    elif (( EUID == 0 )) || sudo -n true 2>/dev/null; then
      if fstab_text=$(sudo -n cat /etc/fstab); then
        fstab_needs_boot_masks "$fstab_text" || exit 0
      fi
    fi
  fi
fi

# A non-wheel user can never authorize the repair, so leave it to a wheel user
# rather than deferring this migration forever.
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

# Migrations must never prompt for sudo. Without a cached ticket, defer (75):
# the migration stays pending and runs once omarchy update has authorized,
# like migrations/1795943076.sh.
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to restrict /boot. Run omarchy update as a wheel user."
  exit 75
fi

# A fresh bash without -e hides a failed chmod/cp/install behind the successful
# rm of the temp file, and the migration would be marked complete with /boot
# still world-readable. Run the repair with -e and defer on any failure so it
# stays pending and retries on the next update.
if ! bash -euo pipefail "$OMARCHY_PATH/install/post-install/boot-permissions.sh"; then
  echo "Could not restrict /boot; will retry on the next update." >&2
  exit 75
fi
