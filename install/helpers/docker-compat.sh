# An older terminal or TTY need not have inherited the user manager's choice.
# Read only the two selectors, without evaluating the manager's shell escapes.
docker_manager_selection() {
  systemctl --user show-environment | sed -nE '/^DOCKER_(HOST|CONTEXT)=./p'
}

publish_docker_default() {
  local before=$1 current endpoint="unix://$XDG_RUNTIME_DIR/podman/podman.sock"
  [[ -z ${DOCKER_HOST:-} && -z ${DOCKER_CONTEXT:-} && -z $before ]] || return 0

  # The transfer may have taken a while. A reload can also have provisioned
  # our own default via the generator; it still needs publishing to D-Bus.
  current=$(docker_manager_selection)
  if [[ -z $current || $current == "DOCKER_HOST=$endpoint" ]]; then
    DOCKER_HOST="$endpoint" dbus-update-activation-environment --systemd DOCKER_HOST
  fi
}
