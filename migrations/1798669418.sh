echo "Let the Claude Code service reconnect after a crash or power loss"

unit="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/omarchy-agent-claude.service"
grep -qs '^ExecStart=.* --no-create-session-in-dir$' "$unit" || exit 0

# Takes effect on the next start, so sessions running now aren't cut off.
sed -i '/^ExecStart=/s/ --no-create-session-in-dir$//' "$unit"
systemctl --user daemon-reload
