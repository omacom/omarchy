echo "Isolate /var/lib/containerd and /var/lib/docker into their own Btrfs subvolumes"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

status=0
moved=$("$OMARCHY_PATH/bin/omarchy-apply-docker" --migrate) || status=$?

if (( status == 2 )); then
  echo "Skipping Docker subvolume migration while containers or daemons are active; stop your containers and run 'sudo omarchy-apply-docker --migrate' when ready."
  exit 0
elif (( status == 3 )); then
  echo "Existing @containerd/@docker subvolumes already contain data alongside /var/lib; stop containers and run 'sudo omarchy-apply-docker --reattach' to remount them."
  exit 0
elif (( status != 0 )); then
  exit "$status"
fi

if [[ -n $moved ]]; then
  echo "$moved"
fi
