echo "Isolate /var/lib/containerd and /var/lib/docker into their own Btrfs subvolumes"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

status=0
moved=$("$OMARCHY_PATH/bin/omarchy-apply-docker" --migrate) || status=$?

if (( status == 2 )); then
  if [[ -t 0 && -t 1 ]] && gum confirm --default=false --affirmative "$(omarchy-i18n common.yes)" --negative "$(omarchy-i18n common.no)" \
    "Docker containers are running. Briefly stop and restart them to move container data out of root snapshots?"; then
    moved=$("$OMARCHY_PATH/bin/omarchy-apply-docker" --migrate --stop-containers)
    status=0
  else
    echo "Skipping Docker subvolume migration while containers are running; run 'sudo omarchy-apply-docker --migrate --stop-containers' when ready."
    exit 0
  fi
elif (( status != 0 )); then
  exit "$status"
fi

if [[ -n $moved ]]; then
  echo "$moved"
fi
