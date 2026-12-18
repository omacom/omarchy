echo "Turn off lazygit's update reminder, since Omarchy updates lazygit"

config="$HOME/.config/lazygit/config.yml"

# Omarchy shipped this file empty, so only an untouched one gets the new default
if [[ -f $config && ! -s $config ]]; then
  cp "$OMARCHY_PATH/config/lazygit/config.yml" "$config"
fi
