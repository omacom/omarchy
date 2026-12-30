echo "Load the audio profiles on the Google Pixelbook (Eve)"

# This repair is machine-wide. Other users must not need sudo to migrate.
omarchy-hw-google-pixelbook-eve || exit 0
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

# All users run the same installed migration. Lock it before checking the
# drop-in so a second writer cannot clear another user's pending rebuild.
exec {lock_fd}<"${BASH_SOURCE[0]}"
flock -w 300 "$lock_fd"

pending=/var/lib/omarchy/migrations/1798584868-rebuild
source "$OMARCHY_PATH/install/hardware/google/fix-pixelbook-eve-audio.sh" --rebuild-marker "$pending"
if [[ ! -e $pending ]]; then
  # A missing directory needs no sudo. An unsearchable ancestor can
  # hide an existing marker, so check again as root only in that case.
  parent=$(dirname -- "$pending")
  while [[ ! -e $parent ]]; do
    parent=$(dirname -- "$parent")
  done
  [[ ! -x $parent ]] || exit 0
fi

# A pending marker can predate publication. A mask or new opt-out cancels
# the rebuild, but comments and formatting changes should not.
state=$(sudo sh -c '
  if [ ! -e "$1" ]; then echo clear
  elif [ -L "$2" ] || [ ! -f "$2" ]; then echo stale
  else echo published
  fi
' sh "$pending" "$conf")
case $state in
  clear) exit 0 ;;
  stale) sudo rm -f -- "$pending"; exit 0 ;;
  published) avs_options=$(read_avs_card_names sudo) ;;
  *) exit 1 ;;
esac

# AVS can load before the root filesystem when included in mkinitcpio's MODULES.
if [[ $avs_options == "enabled" ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi
  omarchy-state set reboot-required
fi
sudo rm -f -- "$pending"
