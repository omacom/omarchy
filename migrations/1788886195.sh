echo "Set up rootless Podman and transfer compatible Docker installations"

# A custom network needs the original project definition. Install Podman
# alongside Docker in that case; the owner can finish with omarchy migrate docker.
"$OMARCHY_PATH/bin/omarchy-migrate-docker" --keep-networks
