# Touchpad quirks for ASUS ExpertBook B9406 (Pixart 093A:4F05 on i2c-hid).
#
# The kernel produces perfect Precision Touchpad reports but libinput's
# jump-detection heuristic discards every motion event as "kernel bug:
# Touch jump detected and discarded" because the pad reports pressure
# values of 0-1, confusing the contact stability check. Button events
# still pass, so clicks register but motion does not.
#
# Mask the pressure axes with a quirks override, same pattern as the
# Asus UX302LA entry in libinput's shipped 50-system-asus.quirks.
#
# libinput scans /usr/share/libinput for drop-ins and reserves
# /etc/libinput/local-overrides.quirks for local configuration.
#
# The device exposes separate mouse and touchpad event nodes. Match the
# touchpad node, which is tagged ID_INPUT_TOUCHPAD; bus, vendor, product
# and DMI restrict the quirk to this model.

if omarchy-hw-asus-expertbook-b9406; then
  (
    # Keep incomplete writes out of libinput's quirk scan.
    quirks_dir=/usr/share/libinput
    mkdir -p "$quirks_dir"
    quirks_tmp=$(mktemp "$quirks_dir/.omarchy-asus-b9406-touchpad.XXXXXX")
    trap 'rm -f -- "$quirks_tmp"' EXIT
    cat >"$quirks_tmp" <<'EOF'
[ASUS ExpertBook B9406 Touchpad]
MatchBus=i2c
MatchUdevType=touchpad
MatchVendor=0x093A
MatchProduct=0x4F05
MatchDMIModalias=dmi:*svnASUS*:pn*B9406*
AttrEventCode=-ABS_MT_PRESSURE;-ABS_PRESSURE;
EOF
    chmod 0644 "$quirks_tmp"
    mv -fT -- "$quirks_tmp" "$quirks_dir/99-omarchy-asus-b9406-touchpad.quirks"
  )
fi
