echo "Keep Git repositories readable after a sudden power loss on Btrfs"

git_config="${XDG_CONFIG_HOME:-$HOME/.config}/git/config"
[[ -f $git_config ]] || exit 0

# Respect any explicit core.fsync the user already configured in their global Git config.
if git config --global --get core.fsync >/dev/null 2>&1; then
  exit 0
fi

git config --file "$git_config" core.fsync loose-object
