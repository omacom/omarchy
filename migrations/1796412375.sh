echo "Raise tmux's input buffer so full-screen sixel images survive"

tmux_config="$HOME/.config/tmux/tmux.conf"
default_setting="set -s input-buffer-size 16777216"

[[ -f $tmux_config ]] || exit 0

# Resolve the target so replacing it leaves a symlinked config in place.
config_target=$(realpath -e -- "$tmux_config")
config_dir=$(dirname -- "$config_target")

if [[ ! -w $config_target || ! -w $config_dir ]]; then
  printf 'Skipping read-only tmux config at %s.\n' "$tmux_config"
  exit 0
fi

if ! grep -Fxq -- "$default_setting" "$tmux_config"; then
  updated_config=$(mktemp --tmpdir="$config_dir" .omarchy-tmux.XXXXXX)
  trap 'rm -f -- "$updated_config"' EXIT

  # Put the fallback first so later settings, including sourced files, still take precedence.
  {
    printf '%s\n%s\n\n' '# Allow larger sixel images through tmux.' "$default_setting"
    cat -- "$config_target"
  } >"$updated_config"

  cp --attributes-only --preserve=mode,ownership,xattr -- "$config_target" "$updated_config"
  mv -fT -- "$updated_config" "$config_target"
fi

if [[ $(tmux show-options -sv input-buffer-size 2>/dev/null) == 1048576 ]]; then
  omarchy-restart-tmux
fi
