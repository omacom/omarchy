echo "Install what screensavers run with and link the skill for making them"

# pacman -T resolves provides, so a machine already on bubblewrap-git keeps it rather than conflicting.
packages=(qt6-shadertools)
pacman -T bubblewrap >/dev/null || packages+=(bubblewrap)
omarchy-pkg-add "${packages[@]}"

# The skill for making one reaches the agents already set up.
"$OMARCHY_PATH/bin/omarchy-agent-skills-link"
