# Intel Macs before the T2 drive the keyboard backlight through the SMC, which
# applesmc exposes as smc::kbd_backlight. applesmc is not in the initramfs, so
# the keyboard stays dark at the LUKS prompt and only lights once the root
# filesystem is unlocked and systemd-backlight restores the saved level. An
# initramfs hook ahead of encrypt loads applesmc and lights the keyboard so the
# passphrase can be typed in the dark; systemd-backlight still restores the
# saved level after unlock.
#
# The LED itself is the predicate: it exists exactly where applesmc drives a
# keyboard backlight, and T2 Macs name theirs differently.
led=${OMARCHY_APPLE_KBD_BACKLIGHT_LED:-/sys/class/leds/smc::kbd_backlight}
initcpio_install_dir=${OMARCHY_APPLE_KBD_INITCPIO_INSTALL_DIR:-/etc/initcpio/install}
initcpio_hooks_dir=${OMARCHY_APPLE_KBD_INITCPIO_HOOKS_DIR:-/etc/initcpio/hooks}
mkinitcpio_dir=${OMARCHY_APPLE_KBD_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}

if [[ -e $led ]]; then
  echo "Detected an SMC keyboard backlight; lighting it for the LUKS prompt"

  mkdir -p "$initcpio_install_dir" "$initcpio_hooks_dir" "$mkinitcpio_dir"
  cat >"$initcpio_install_dir/omarchy-apple-kbd-backlight" <<'HOOK'
#!/bin/bash

build() {
    add_module applesmc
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
    modprobe -q applesmc
    if [ -w /sys/class/leds/smc::kbd_backlight/brightness ]; then
        echo 64 > /sys/class/leds/smc::kbd_backlight/brightness
    fi
}
HOOK
  cat >"$mkinitcpio_dir/zz-omarchy-apple-kbd-backlight.conf" <<'CONF'
# Intel Mac: light the keyboard for the LUKS prompt; see
# install/hardware/apple/fix-smc-kbd-backlight.sh.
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
