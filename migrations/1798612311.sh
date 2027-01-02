echo "Seed Google Chrome flags when Chrome is installed without them"

omarchy-pkg-present google-chrome || exit 0

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
flags_file="$config_home/chrome-flags.conf"

[[ -e $flags_file || -L $flags_file ]] && exit 0

# A managed config directory may stay read-only across updates.
mkdir -p "$config_home" || exit 0
[[ -w $config_home && -x $config_home ]] || exit 0

cp "$OMARCHY_PATH/config/chrome-flags.conf" "$flags_file"
