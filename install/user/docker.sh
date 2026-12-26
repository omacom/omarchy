rootless_state="$HOME/.local/state/omarchy/rootless-docker"

# Only these fresh-account paths allocated subordinate IDs as root. A later
# account needs the per-user migration, even if the machine is ready.
if [[ -f /var/lib/omarchy/rootless-docker/enabled &&
  ( $OMARCHY_SETUP_CONTEXT == "iso-chroot" || $OMARCHY_SETUP_CONTEXT == "provision-owner" ) ]]; then
  mkdir -p "$rootless_state" "$HOME/.config/docker"

  if [[ ! -e $HOME/.config/docker/daemon.json ]]; then
    install -m 0644 "$OMARCHY_PATH/config/docker/daemon.json" "$HOME/.config/docker/daemon.json"
  fi

  install -m 0600 /dev/null "$rootless_state/enabled"
fi
