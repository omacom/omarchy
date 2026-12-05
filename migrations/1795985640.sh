echo "Install what screensavers run with and link the skill for making them"

omarchy-pkg-add qt6-shadertools bubblewrap

# The skill for making one reaches the agents already set up.
"$OMARCHY_PATH/bin/omarchy-agent-skills-link"
