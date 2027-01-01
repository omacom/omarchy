echo "Keep starting the default agent in the Quake console"

# New installs start a terminal there instead.
if [[ ! -f $HOME/.config/omarchy/defaults/qconsole ]]; then
  omarchy-default-qconsole agent
fi
