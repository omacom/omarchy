echo "Add Keychron hidraw udev rule so keyboard lighting follows the theme"

rule_source="$OMARCHY_PATH/default/udev/keychron.rules"
if [[ ! -r $rule_source ]]; then
  echo "Waiting for omarchy to ship the Keychron udev rule"
  exit 75
fi

rule_target=/etc/udev/rules.d/62-keychron.rules
if [[ ! -f $rule_target ]] || ! cmp -s "$rule_source" "$rule_target"; then
  sudo install -Dm644 "$rule_source" "$rule_target"
  sudo udevadm control --reload-rules 2>/dev/null || true
  sudo udevadm trigger --subsystem-match=hidraw 2>/dev/null || true
  udevadm settle 2>/dev/null || true
fi

omarchy-theme-set-keyboard-keychron
