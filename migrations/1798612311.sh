echo "Seed Google Chrome flags when Chrome is installed without them"

omarchy-pkg-present google-chrome || exit 0

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
flags_file="$config_home/chrome-flags.conf"

if [[ -e $flags_file || -L $flags_file ]]; then
  exit 0
fi

mkdir -p "$config_home"
cp "$OMARCHY_PATH/config/chrome-flags.conf" "$flags_file"
