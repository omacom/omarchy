# Shared BCM43602 5 GHz NVRAM helpers for the install leaf and the migration.
#
# linux-firmware-broadcom ships the BCM43602 chip firmware but not a board
# calibration file. Without one, brcmfmac brings the card up with placeholder
# 5 GHz values (aa5g=1, no per-channel tx-power tables) and only 2.4 GHz
# networks are visible.
#
# The NVRAM is a community dump (kernel.org bugzilla attachment 290569) with
# ccode=00 / regrev=245, which defers channel legality to the host. Omarchy
# already persists that from the timezone via set-wireless-regdom.sh. It is
# calibration for one board, not every Apple BCM43602: this only runs on the
# 2017 Touch Bar MacBook Pros (MacBookPro14,2 / 14,3) where the dump has been
# seen to work. MacBookPro13,3 is the same PCI ID and is excluded — a report
# of this dump on that model described unusable range.
#
# Destinations live under /usr/lib/firmware/updates so they override, and do
# not collide with, linux-firmware-broadcom. A file already at either the
# override path or the packaged path when this runs wins, user-placed or
# package-shipped. Once this copy is installed the override path is searched
# first, so a board file linux-firmware ships later does not replace it.

brcmfmac43602_as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

brcmfmac43602_fwdir() {
  printf '%s\n' "${OMARCHY_BRCMFMAC_FWDIR:-/usr/lib/firmware/updates/brcm}"
}

brcmfmac43602_packaged_fwdir() {
  printf '%s\n' "${OMARCHY_BRCMFMAC_PACKAGED_FWDIR:-/usr/lib/firmware/brcm}"
}

brcmfmac43602_nvram_src() {
  printf '%s\n' "${OMARCHY_BRCMFMAC43602_NVRAM:-$OMARCHY_PATH/default/firmware/apple/brcmfmac43602-pcie.txt}"
}

brcmfmac43602_dmi_vendor() {
  cat "${OMARCHY_BRCMFMAC_DMI_VENDOR:-/sys/class/dmi/id/sys_vendor}" 2>/dev/null || true
}

brcmfmac43602_dmi_product() {
  cat "${OMARCHY_BRCMFMAC_DMI_PRODUCT:-/sys/class/dmi/id/product_name}" 2>/dev/null || true
}

brcmfmac43602_pci_devices() {
  printf '%s\n' "${OMARCHY_BRCMFMAC_PCI_DEVICES:-/sys/bus/pci/devices}"
}

# Dual-band BCM43602 (14e4:43ba) on the 2017 Touch Bar MacBook Pros. The 2 GHz
# only (43bb) and 5 GHz-only (43bc) variants are left alone, as are T2-era
# chips that already get board files from apple-bcm-firmware.
brcmfmac43602_needed() {
  local sys_vendor product
  sys_vendor=$(brcmfmac43602_dmi_vendor)
  product=$(brcmfmac43602_dmi_product)
  [[ $sys_vendor == Apple* ]] || return 1
  [[ $product =~ ^MacBookPro14,[23]$ ]] || return 1
  lspci -nn | grep "14e4:43ba" >/dev/null
}

brcmfmac43602_dmi_name() {
  local vendor product
  vendor=$(brcmfmac43602_dmi_vendor)
  product=$(brcmfmac43602_dmi_product)
  [[ -n $vendor && -n $product ]] || return 0
  printf '%s\n' "brcmfmac43602-pcie.${vendor}-${product}.txt"
}

# Arch compresses everything under /usr/lib/firmware, so a packaged board file
# arrives as brcmfmac43602-pcie.<dmi>.txt.zst, not under the name the driver
# asks for. Checking only the plain name would miss it and shadow it anyway.
brcmfmac43602_installed() {
  local name dir suffix
  name=$(brcmfmac43602_dmi_name)
  for dir in "$@"; do
    for suffix in "" .zst .xz; do
      # A locally managed board link can outlive its target.
      [[ -e $dir/brcmfmac43602-pcie.txt$suffix || -L $dir/brcmfmac43602-pcie.txt$suffix ]] && return 0
      [[ -n $name && ( -e $dir/$name$suffix || -L $dir/$name$suffix ) ]] && return 0
    done
  done
  return 1
}

# The NIC bound to 14e4:43ba, not the first wireless interface in glob order
# (a USB adapter at install time would otherwise donate its address). The
# wiphy's macaddress is the permanent address; net/*/address is whatever is
# current, which NetworkManager randomises while scanning. 00:90:4c is the
# Broadcom OUI, not a board identity, so it is not substituted in — install
# then writes a per-machine locally-administered address instead of the dump
# donor. The macaddr= key still has to exist in the file: without it, BCM43602
# firmware times out on cur_etheraddr and crashes the dongle (MacBookPro14,3).
brcmfmac43602_wifi_mac() {
  local bdf pci_devices candidate mac
  pci_devices=$(brcmfmac43602_pci_devices)
  bdf=$(lspci -Dnn | awk '/14e4:43ba/ { if (!found) { print $1; found=1 } }')
  [[ -n $bdf ]] || return 1
  for candidate in "$pci_devices/$bdf"/ieee80211/phy*/macaddress "$pci_devices/$bdf"/net/*/address; do
    mac=$(cat "$candidate" 2>/dev/null || true)
    [[ $mac =~ ^([0-9a-fA-F]{2}:){5}[0-9a-fA-F]{2}$ ]] || continue
    if [[ ${mac,,} == 00:90:4c:* ]]; then
      return 1
    fi
    printf '%s\n' "$mac"
    return 0
  done
  return 1
}

brcmfmac43602_machine_id() {
  cat "${OMARCHY_BRCMFMAC_MACHINE_ID:-/etc/machine-id}" 2>/dev/null || true
}

# Locally-administered unicast address unique to this machine. Used when the
# 43ba wiphy has no real permanent address so macaddr= stays present without
# persisting the dump's shared 00:90:4c:0d:f4:3e. Salt is this helper's, not
# #10141's mbp133-wifi — do not copy that PR's 13,3-only restriction.
brcmfmac43602_stable_mac() {
  local id seed
  id=$(brcmfmac43602_machine_id)
  # "uninitialized" is systemd's first-boot placeholder, not an id. Hashing
  # any non-empty string would give every such machine the same address, and
  # the install skip guard would keep it after a real id is written.
  [[ $id =~ ^[0-9a-f]{32}$ ]] || return 1
  seed=$(printf '%s' "$id:bcm43602-wifi" | sha256sum | cut -c1-10)
  [[ ${#seed} == 10 ]] || return 1
  printf '02:%s:%s:%s:%s:%s\n' \
    "${seed:0:2}" "${seed:2:2}" "${seed:4:2}" "${seed:6:2}" "${seed:8:2}"
}

# Both names are staged under temporary names and renamed into place together.
# A write that fails part-way (ENOSPC truncates its destination) must not leave
# a partial file under the name the driver loads, where brcmfmac43602_installed
# would keep it forever and the migration would never ask for the reboot.
brcmfmac43602_install() {
  local fwdir=$1 src mac work name target
  local -a targets
  shift

  src=$(brcmfmac43602_nvram_src)
  [[ -f $src ]] || return 1

  targets=("$fwdir/brcmfmac43602-pcie.txt")
  name=$(brcmfmac43602_dmi_name)
  if [[ -n $name ]]; then
    targets+=("$fwdir/$name")
  fi

  work=$(mktemp) || return 1
  # Copy first so macaddr= always survives. Substitute the 43ba wiphy's
  # permanent address when it is not a Broadcom placeholder; otherwise a
  # machine-id-derived locally-administered address. Never drop the key
  # (dongle crash) and never persist the dump's 00:90:4c:0d:f4:3e.
  if ! cat "$src" >"$work"; then
    rm -f "$work"
    return 1
  fi
  if mac=$(brcmfmac43602_wifi_mac) || mac=$(brcmfmac43602_stable_mac); then
    if ! sed -i "s/^macaddr=.*/macaddr=$mac/" "$work"; then
      rm -f "$work"
      return 1
    fi
  else
    rm -f "$work"
    return 1
  fi

  for target in "${targets[@]}"; do
    if ! brcmfmac43602_as_root install -m 644 "$work" "$target.tmp"; then
      brcmfmac43602_as_root rm -f "${targets[@]/%/.tmp}"
      rm -f "$work"
      return 1
    fi
  done
  rm -f "$work"
  for target in "${targets[@]}"; do
    if ! brcmfmac43602_as_root mv -f "$target.tmp" "$target"; then
      brcmfmac43602_as_root rm -f "${targets[@]}" "${targets[@]/%/.tmp}"
      return 1
    fi
  done
  if ! "$@"; then
    # Leave the migration able to retry if it could not mark reboot-required.
    brcmfmac43602_as_root rm -f "${targets[@]}"
    return 1
  fi
}

brcmfmac43602_apply() (
  local fwdir packaged dir lock_fd
  fwdir=$(brcmfmac43602_fwdir)
  packaged=$(brcmfmac43602_packaged_fwdir)

  # Private firmware is locally managed. Without search access we cannot
  # rule out an existing board file, and opening the lock also needs read access.
  for dir in "${packaged%/*}" "$packaged" "${fwdir%/*}" "$fwdir"; do
    if [[ -d $dir && ( ! -x $dir || ( $dir == "$fwdir" && ! -r $dir ) ) ]]; then
      echo "Leaving private BCM43602 firmware directory alone ($dir)" >&2
      return 0
    fi
  done

  if [[ ! -d $fwdir ]]; then
    brcmfmac43602_installed "$packaged" && return 0
    brcmfmac43602_as_root install -d -m 0755 "$fwdir" || return 1
  fi

  # The setup leaf and every user's migration share this directory.
  # Lock before checking either name so rollback cannot remove another run's files.
  exec {lock_fd}<"$fwdir" || return 1
  flock -w 30 "$lock_fd" || return 1
  brcmfmac43602_installed "$fwdir" "$packaged" && return 0

  brcmfmac43602_install "$fwdir" "$@"
)
