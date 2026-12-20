echo "Make Herdr follow the Omarchy terminal palette"

config_file="${HERDR_CONFIG_PATH:-${XDG_CONFIG_HOME:-$HOME/.config}/herdr/config.toml}"

# Standalone configs predate Omarchy's terminal default. An explicit name is
# the user's choice, even if it happens to match a former Herdr default.
[[ -f $config_file ]] || exit 0

if ! target=$(realpath "$config_file") || ! tmp=$(mktemp "$target.XXXXXX"); then
  echo "Skipping Herdr theme: cannot stage an update for $config_file." >&2
  exit 0
fi
trap 'rm -f "$tmp"' EXIT
if ! cp -p "$target" "$tmp" ||
  ! python3 "$OMARCHY_PATH/install/helpers/activate-theme.py" --default "$tmp" terminal theme name; then
  echo "Skipping unreadable Herdr settings: $config_file" >&2
  exit 0
fi

cmp -s "$tmp" "$target" && exit 0

# Do not turn a hand-edited but usable config into one Herdr refuses to load.
# HERDR_CONFIG_PATH also keeps this validation isolated from the running server.
if ! HERDR_CONFIG_PATH="$tmp" herdr config check >/dev/null; then
  echo "Skipping Herdr theme: the generated config for $config_file did not validate." >&2
  exit 0
fi

backup="$config_file.bak.$(date +%s)"
if ! cp -p "$target" "$backup" || ! mv -T "$tmp" "$target"; then
  echo "Skipping Herdr theme: cannot update $config_file." >&2
  exit 0
fi

echo "Set Herdr to follow Omarchy themes. Saved backup as $backup."
if ! omarchy-restart-herdr; then
  echo "Could not reload Herdr; the new theme will apply the next time Herdr starts." >&2
fi
