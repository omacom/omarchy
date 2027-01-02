echo "Keep Hunk following the Omarchy theme"

config="${XDG_CONFIG_HOME:-$HOME/.config}/hunk/config.toml"

# Dotfile managers may own the file or a parent directory through a symlink.
# Preserve that layout rather than detaching or editing its target.
path="$config"
while [[ $path != "$HOME" && $path != "/" && $path != "." ]]; do
  if [[ -L $path ]]; then
    echo "Preserving symlink-managed hunk config: $config"
    exit 0
  fi
  if [[ $path != "$config" && -e $path && ! -d $path ]]; then
    exit 0
  fi
  path=$(dirname -- "$path")
done

# Omarchy ships the config now, so a user with none of their own gets it.
if [[ ! -e $config ]]; then
  mkdir -p -- "${config%/*}"
  cp --update=none -- "$OMARCHY_PATH/config/hunk/config.toml" "$config"
  exit 0
fi

[[ -f $config ]] || exit 0

# Hunk 0.25 made GitHub Dark its default again, and only the terminal theme re-reads
# the palette on the SIGWINCH that omarchy-theme-set-hunk sends. Read the config as
# TOML, not as text, so quoted keys and strings can't fool the check. A theme the
# user chose is kept, and a config Hunk can't parse is theirs to fix.
state=$(python3 - "$config" <<'PY'
import sys
import tomllib

try:
    with open(sys.argv[1], "rb") as config:
        print("set" if "theme" in tomllib.load(config) else "unset")
except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError):
    print("unreadable")
PY
)

if [[ $state == "unset" ]]; then
  if [[ -s $config ]]; then
    # Ahead of every table, where Hunk reads it.
    sed -i '1i theme = "terminal"\n' "$config"
  else
    printf 'theme = "terminal"\n' > "$config"
  fi
fi
