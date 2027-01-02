# Restrict /boot so it is not world-accessible (bootctl warns about the mount and
# the random seed). Runs at install and from migrations/1789231611.sh.
fstab="${OMARCHY_FSTAB:-/etc/fstab}"

[[ -d /boot ]] && sudo chmod 0700 /boot || true
[[ -e /boot/loader/random-seed ]] && sudo chmod 0600 /boot/loader/random-seed || true

# chmod does not stick on vfat: the masks in fstab decide, including the ISO's
# permissive fmask=0022,dmask=0022.
if [[ -f $fstab ]]; then
  tmp=$(mktemp)
  if [[ -r $fstab ]]; then
    fstab_text=$(cat "$fstab")
  else
    fstab_text=$(sudo -n cat "$fstab")
  fi
  awk '
    $1 !~ /^#/ && $2 == "/boot" && $3 == "vfat" &&
      !($4 ~ /(^|,)fmask=0?[0-7]77(,|$)/ && $4 ~ /(^|,)dmask=0?[0-7]77(,|$)/) {
      count = split($4, options, ",")
      kept = ""
      for (i = 1; i <= count; i++)
        if (options[i] !~ /^(fmask|dmask|umask)=/) kept = kept options[i] ","
      $4 = kept "fmask=0077,dmask=0077"
    }
    { print }
  ' <<<"$fstab_text" >"$tmp"
  if [[ $fstab_text != "$(cat "$tmp")" ]]; then
    sudo cp "$fstab" "$fstab.omarchy-boot-perms.bak"
    sudo install -m 0644 "$tmp" "$fstab"
    echo "Updated /boot vfat fstab options (backup: $fstab.omarchy-boot-perms.bak)"
  fi
  rm -f "$tmp"
fi
