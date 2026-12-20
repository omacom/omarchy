echo "Remember an enabled battery charge limit across reboot"

# T2 MacBooks can clear the kernel threshold on reboot. Save the current
# enabled state so the battery service can restore it at the next login.
if [[ $(omarchy-battery-limit status 2>/dev/null || true) == "on" ]]; then
  state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/battery"
  mkdir -p "$state_dir"
  printf 'on\n' >"$state_dir/limit-enabled"
fi
