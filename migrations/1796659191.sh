echo "Link Omarchy's agent skills into Mistral Vibe's skills directory"

# Vibe reads user-level skills from ~/.vibe/skills, which
# omarchy-agent-skills-link now links like every other harness's. Existing
# installs predate that directory, so relink to add it.
"$OMARCHY_PATH/bin/omarchy-agent-skills-link"
