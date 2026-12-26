# Only a new machine has no rootful workloads to transfer. On upgrade or a
# setup re-run, only the verified transfer can publish the machine marker.
if (( OMARCHY_FIRST_INSTALL && ! OMARCHY_UPGRADE )); then
  if [[ -n ${OMARCHY_INSTALL_USER:-} ]]; then
    source "$OMARCHY_INSTALL/helpers/rootless-docker.sh"
    rootless_docker_ensure_subids "$OMARCHY_INSTALL_USER"
  fi

  install -d -m 0755 /var/lib/omarchy/rootless-docker
  install -m 0644 /dev/null /var/lib/omarchy/rootless-docker/enabled
fi
