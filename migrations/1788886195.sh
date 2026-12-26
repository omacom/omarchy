echo "Queue the Docker to Podman transfer after system migrations"

# Fresh installs skip shipped migrations and have no legacy engine to transfer.
touch "${OMARCHY_MIGRATION_STATE:-$HOME/.local/state/omarchy/migrations}/docker-transfer"
