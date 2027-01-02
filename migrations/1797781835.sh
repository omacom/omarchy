echo "Enable external monitor brightness on Qualcomm laptops"

omarchy-hw-aarch64-qualcomm || exit 0

rule_dst=/etc/udev/rules.d/70-qualcomm-ddc.rules
[[ ! -e $rule_dst && ! -L $rule_dst ]] || exit 0

rule_src="$OMARCHY_PATH/default/udev/qualcomm-ddc.rules"
if [[ ! -f $rule_src ]]; then
  echo "Waiting for the omarchy-settings package that ships the Qualcomm DDC rule" >&2
  exit 75
fi

sudo install -Dm644 "$rule_src" "$rule_dst"

if ! sudo udevadm control --reload ||
  ! sudo udevadm trigger --action=add --subsystem-match=i2c-dev --attr-match=name=dpu_dp_aux; then
  echo "Reboot to apply the Qualcomm display brightness rule."
fi
