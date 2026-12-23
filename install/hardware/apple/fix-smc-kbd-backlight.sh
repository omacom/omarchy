# Intel Macs before the T2 drive the keyboard backlight through the SMC, which
# applesmc exposes as smc::kbd_backlight. applesmc is not in the initramfs, so
# the keyboard stays dark at the LUKS prompt and only lights once the root
# filesystem is unlocked and systemd-backlight restores the saved level. An
# initramfs loads applesmc early and lights the keyboard before encrypt.
# systemd-backlight restores the saved level after unlock.
#
# The LED exists exactly where applesmc drives a keyboard backlight, and T2
# Macs name theirs differently. The live ISO blacklists applesmc, though: on a
# pre-T2 Mac the ISO's linux-t2 copy oopses while registering that LED. Install
# runs in a chroot on that live kernel, so the LED is missing even on a Mac
# that has one. Do not load the driver here. When the LED is absent, an Intel
# MacBook without the T2 bridge is the same machine, and DMI and PCI stay
# visible in the chroot.
led=${OMARCHY_APPLE_KBD_BACKLIGHT_LED:-/sys/class/leds/smc::kbd_backlight}
dmi_vendor=${OMARCHY_APPLE_KBD_DMI_VENDOR:-/sys/class/dmi/id/sys_vendor}
dmi_product=${OMARCHY_APPLE_KBD_DMI_PRODUCT:-/sys/class/dmi/id/product_name}
initcpio_install_dir=${OMARCHY_APPLE_KBD_INITCPIO_INSTALL_DIR:-/etc/initcpio/install}
initcpio_hooks_dir=${OMARCHY_APPLE_KBD_INITCPIO_HOOKS_DIR:-/etc/initcpio/hooks}
mkinitcpio_dir=${OMARCHY_APPLE_KBD_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}

apple_smc_kbd_backlight() {
  local vendor="" product=""

  [[ -e $led ]] && return 0
  omarchy-hw-aarch64-apple && return 1

  [[ -r $dmi_vendor ]] && vendor=$(<"$dmi_vendor")
  [[ -r $dmi_product ]] && product=$(<"$dmi_product")
  [[ $vendor == Apple* && $product == MacBook* ]] || return 1
  omarchy-hw-pci 106b:1801 106b:1802 && return 1
  return 0
}

if apple_smc_kbd_backlight; then
  echo "Detected an SMC keyboard backlight; lighting it for the LUKS prompt"

  mkdir -p "$initcpio_install_dir" "$initcpio_hooks_dir" "$mkinitcpio_dir"
  cat >"$initcpio_install_dir/omarchy-apple-kbd-backlight" <<'HOOK'
#!/bin/bash

build() {
    add_runscript
}

help() {
    cat <<HELPEOF
Light the SMC keyboard backlight of Intel Macs for the LUKS prompt.
HELPEOF
}
HOOK
  cat >"$initcpio_hooks_dir/omarchy-apple-kbd-backlight" <<'HOOK'
#!/usr/bin/ash

# systemd-backlight only restores the keyboard backlight once the root
# filesystem is unlocked. Light it here so the passphrase can be typed in the
# dark; the saved level replaces this one after unlock.
run_hook() {
    if [ -w /sys/class/leds/smc::kbd_backlight/brightness ]; then
        echo 64 > /sys/class/leds/smc::kbd_backlight/brightness
    fi
}
HOOK
  cat >"$mkinitcpio_dir/zz-omarchy-apple-kbd-backlight.conf" <<'CONF'
# Intel Mac: light the keyboard for the LUKS prompt; see
# install/hardware/apple/fix-smc-kbd-backlight.sh.
# Listing the module here tells the ISO to rebuild instead of reusing its prebuilt boot image.
MODULES+=('applesmc?')

# Sorts after omarchy_hooks.conf so HOOKS is already set.
_omarchy_kbd_hooks=()
for _omarchy_kbd_hook in "${HOOKS[@]}"; do
  [[ $_omarchy_kbd_hook == "encrypt" ]] && _omarchy_kbd_hooks+=(omarchy-apple-kbd-backlight)
  _omarchy_kbd_hooks+=("$_omarchy_kbd_hook")
done
HOOKS=("${_omarchy_kbd_hooks[@]}")
unset _omarchy_kbd_hooks _omarchy_kbd_hook
CONF
fi
