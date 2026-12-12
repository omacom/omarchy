# Shared BCM43602 5 GHz NVRAM helpers for the install leaf and the migration.
#
# linux-firmware-broadcom ships the BCM43602 chip firmware but not a board
# calibration file. Without one, brcmfmac brings the card up with placeholder
# 5 GHz values (aa5g=1, no per-channel tx-power tables) and only 2.4 GHz
# networks are visible.
#
# MacBookPro14,2 and 14,3 use kernel.org attachment 290569 with the 2.4 GHz
# switch map from #7671. MacBookPro13,3 uses its own attachment 285753 with
# the regulatory country configured by set-wireless-regdom.sh.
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
  local product default_source
  product=$(brcmfmac43602_dmi_product)
  if [[ $product == "MacBookPro13,3" ]]; then
    default_source="$OMARCHY_PATH/default/firmware/apple/brcmfmac43602-pcie-mbp133.txt"
  else
    default_source="$OMARCHY_PATH/default/firmware/apple/brcmfmac43602-pcie.txt"
  fi
  printf '%s\n' "${OMARCHY_BRCMFMAC43602_NVRAM:-$default_source}"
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

brcmfmac43602_regdom() {
  local regdom_file country
  regdom_file="${OMARCHY_BRCMFMAC_REGDOM_FILE:-/etc/conf.d/wireless-regdom}"
  country=$(sed -nE 's/^WIRELESS_REGDOM="?([A-Z]{2})"?$/\1/p' "$regdom_file" 2>/dev/null | head -n 1)
  [[ $country =~ ^[A-Z]{2}$ ]] || return 1
  printf '%s\n' "$country"
}

# Dual-band BCM43602 (14e4:43ba) on supported Touch Bar MacBook Pros. The 2 GHz
# only (43bb) and 5 GHz-only (43bc) variants are left alone, as are T2-era
# chips that already get board files from apple-bcm-firmware.
brcmfmac43602_needed() {
  local sys_vendor product
  sys_vendor=$(brcmfmac43602_dmi_vendor)
  product=$(brcmfmac43602_dmi_product)
  [[ $sys_vendor == Apple* ]] || return 1
  [[ $product =~ ^MacBookPro(13,3|14,[23])$ ]] || return 1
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
      # A dangling link is still a locally managed calibration path.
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

# Stable locally-administered unicast address for this installation. Keep the
# established 13,3 salt so an existing installation does not change identity.
# Cloned machine IDs produce the same address: images must generate a fresh ID.
brcmfmac43602_stable_mac() {
  local id seed salt
  id=$(brcmfmac43602_machine_id)
  # Reject systemd's "uninitialized" placeholder as well as malformed/zero IDs.
  # Persisting a hash of a placeholder would give different hosts the same MAC.
  [[ $id =~ ^[0-9a-f]{32}$ && $id != 00000000000000000000000000000000 ]] || return 1
  if [[ $(brcmfmac43602_dmi_product) == "MacBookPro13,3" ]]; then
    salt=mbp133-wifi
  else
    salt=bcm43602-wifi
  fi
  seed=$(printf '%s' "$id:$salt" | sha256sum) || return 1
  [[ $seed =~ ^[0-9a-f]{64}[[:space:]] ]] || return 1
  seed=${seed:0:10}
  printf '02:%s:%s:%s:%s:%s\n' \
    "${seed:0:2}" "${seed:2:2}" "${seed:4:2}" "${seed:6:2}" "${seed:8:2}"
}

# Both names are staged under temporary names and renamed into place together.
# A write that fails part-way (ENOSPC truncates its destination) must not leave
# a partial file under the name the driver loads, where brcmfmac43602_installed
# would keep it forever and the migration would never ask for the reboot.
brcmfmac43602_install() {
  local fwdir=$1 src mac work name target product country
  local -a targets sed_args
  shift

  src=$(brcmfmac43602_nvram_src)
  [[ -f $src ]] || return 1

  targets=("$fwdir/brcmfmac43602-pcie.txt")
  name=$(brcmfmac43602_dmi_name)
  if [[ -n $name ]]; then
    targets+=("$fwdir/$name")
  fi

  work=$(mktemp) || return 1
  product=$(brcmfmac43602_dmi_product)
  # Preserve the required key, substituting a real address or a stable fallback.
  # Stripping macaddr crashes 14,3 firmware; retaining the shared default is not
  # a unique identity. Refuse installation if neither source is usable.
  if mac=$(brcmfmac43602_wifi_mac) || mac=$(brcmfmac43602_stable_mac); then
    sed_args=(-e "s/^macaddr=.*/macaddr=$mac/")
  else
    echo "Cannot install BCM43602 NVRAM without a usable MAC or machine-id" >&2
    rm -f "$work"
    return 1
  fi

  if [[ $product == "MacBookPro13,3" ]]; then
    country=$(brcmfmac43602_regdom) || {
      echo "Cannot install MacBookPro13,3 BCM43602 NVRAM without a wireless regulatory country" >&2
      rm -f "$work"
      return 1
    }
    sed_args+=(-e "s/^ccode=.*/ccode=$country/" -e 's/^regrev=.*/regrev=0/')
  fi

  if ! grep -q '^macaddr=' "$src" || ! sed "${sed_args[@]}" "$src" >"$work"; then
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
  local fwdir packaged lock_fd
  fwdir=$(brcmfmac43602_fwdir)
  packaged=$(brcmfmac43602_packaged_fwdir)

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
