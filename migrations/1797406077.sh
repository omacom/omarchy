echo "Try the passwordless login boot key before the disk password at boot"

state=/var/lib/omarchy/passwordless-login
[[ -f $state ]] || exit 0

uuid=$(sed -n 's/^DEVICE_UUID=//p' "$state")
slot=$(sed -n 's/^KEY_SLOT=//p' "$state")
device=/dev/disk/by-uuid/$uuid
[[ -n $uuid && -n $slot && -e $device ]] || exit 0

# Empty on LUKS1, which has no keyslot priority, and when the slot is gone.
# Anything but normal is already preferred or was chosen by hand.
priority=$(sudo cryptsetup luksDump "$device" | awk -v slot="$slot:" '
  /^[^ \t]/ { keyslots = ($0 == "Keyslots:") }
  keyslots && /^ +[0-9]+: / { current = $1 }
  keyslots && current == slot && $1 == "Priority:" { print $2 }
')
[[ $priority == "normal" ]] || exit 0

sudo cryptsetup config --key-slot "$slot" --priority prefer "$device"
