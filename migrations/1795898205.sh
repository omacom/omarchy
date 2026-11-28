echo "Install omarchy-gamepad service for Steam/Xbox users and add gamepad bar indicator"

plugin_manifest="$OMARCHY_PATH/shell/plugins/panels/gamepad/manifest.json"
if [[ ! -r $plugin_manifest ]]; then
  echo "Waiting for omarchy to ship the gamepad bar widget"
  exit 75
fi

if omarchy-pkg-present steam || omarchy-pkg-present xpadneo || omarchy-pkg-present xpadneo-dkms; then
  if omarchy-pkg-missing omarchy-gamepad; then
    if ! pacman -Si omarchy-gamepad >/dev/null 2>&1; then
      echo "Waiting for omarchy-gamepad package to publish to the Omarchy repository"
      exit 75
    fi
    omarchy-pkg-add omarchy-gamepad
  fi

  systemctl --user daemon-reload 2>/dev/null || true
  systemctl --user enable --now omarchy-gamepad.service 2>/dev/null || true
fi

# Best-effort rescan and bar placement; the widget stays hidden until a controller connects.
omarchy-shell -q shell rescanPlugins 2>/dev/null || true

config_file="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/shell.json"
if [[ -s $config_file ]] && jq -e '(.disabledPlugins // []) | index("omarchy.gamepad")' "$config_file" >/dev/null 2>&1; then
  echo "Gamepad bar indicator is disabled in shell.json; skipping bar placement"
  exit 0
fi

omarchy-bar put omarchy.gamepad --before omarchy.bluetooth
