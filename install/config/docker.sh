# The Docker daemon runs as root and its socket is root-owned, so membership in
# the docker group is equivalent to passwordless root: any process in it can
# `docker run -v /:/host` and rewrite the host as root. We therefore do NOT add
# the install user to the docker group by default, so a single rogue process
# running as the user cannot silently escalate to root.
#
# The daemon is still enabled (docker.socket, in enable-services.sh) for system
# use. The Docker TUI (Super + Shift + D) and the Windows VM reach it through a
# polkit prompt, and the plain `docker` CLI runs under sudo. Users who want the
# convenience back can opt in, behind a warning, with:
#
#   omarchy-security-sudoless-docker   (Setup > Security > Sudoless Docker)
#
# Keep container images and volumes outside root Snapper snapshots so system
# rollbacks do not revert or desynchronize container state. Skips non-btrfs
# layouts, already-customized mounts, and existing non-empty trees on upgrade.
omarchy-apply-docker --if-empty
