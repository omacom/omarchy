source "$OMARCHY_PATH/default/systemd/user-environment-generators/60-omarchy-podman"

# An older terminal or TTY need not have inherited the manager's choice.
# Don't evaluate shell escapes or guess at another client's configuration.
docker_manager_selection() {
  systemctl --user show-environment | awk '
    /^DOCKER_(HOST|CONTEXT)=./ { print }
    /^DOCKER_CONFIG=./ && $0 != "DOCKER_CONFIG=" ENVIRON["DOCKER_CONFIG"] { print }
  '
}

publish_docker_default() {
  local before=$1 current endpoint="unix://$XDG_RUNTIME_DIR/podman/podman.sock"
  [[ -z ${DOCKER_HOST:-} && -z ${DOCKER_CONTEXT:-} && -z $before ]] || return 0

  # The transfer may have taken a while. A reload can also have provisioned
  # our own default via the generator; it still needs publishing to D-Bus.
  current=$(docker_manager_selection)
  if [[ -z $current || $current == "DOCKER_HOST=$endpoint" ]] && docker_uses_default_context; then
    DOCKER_HOST="$endpoint" dbus-update-activation-environment --systemd DOCKER_HOST
  fi
}
