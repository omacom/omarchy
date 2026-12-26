echo "Install Reach, for one keyboard and mouse across your Circle machines"

# Reach runs idle until it's given a row of machines (in the Circle panel, or on
# another machine), and other machines only get to it through Circle's SSH.
if omarchy-pkg-missing reach; then
  # Until the package lands, stay pending without stopping the update.
  if ! pacman -Si reach >/dev/null 2>&1; then
    echo "Waiting for the reach package"
    exit 75
  fi
  omarchy-pkg-add reach
fi

# Reach requires a graphical session. --root=/ reads and writes unit files even without a user bus.
state=$(systemctl --user --root=/ is-enabled reach.service 2>/dev/null || true)
if [[ $state != "masked" && $state != "masked-runtime" ]]; then
  if systemctl --user is-active --quiet graphical-session.target; then
    systemctl --user enable --now reach.service
  else
    systemctl --user --root=/ enable reach.service
  fi
fi
