# Use the initialized account's socket even in a session that predates setup.
# Before cutover the old store is still usable behind authentication. Never
# create workloads in a claimed migration or in another user's recovery store.
unset DOCKER_CONTEXT
if [[ -f $HOME/.local/state/omarchy/rootless-docker/enabled ]]; then
  export DOCKER_HOST="unix://${XDG_RUNTIME_DIR:-/run/user/$UID}/docker.sock"
  rootless=1
elif [[ -f /var/lib/omarchy/rootless-docker/migration-owner || -f /var/lib/omarchy/rootless-docker/enabled ]]; then
  echo "Complete omarchy-migrate for this account before using Docker. The recovery store was left untouched." >&2
  exit 1
else
  echo "Rootless Docker setup is pending. Using the system daemon with administrator authorization." >&2
  export DOCKER_HOST=unix:///run/docker.sock
  rootless=0
fi
