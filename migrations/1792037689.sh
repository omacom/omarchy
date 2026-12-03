echo "Install Intel BE200 sleep reset hook"

if lspci -nn 2>/dev/null | grep -q '\[8086:272b\]'; then
  hook_src="$OMARCHY_PATH/default/systemd/system-sleep/iwlwifi-reset"
  hook_dir="${OMARCHY_SYSTEM_SLEEP_DIR:-/usr/lib/systemd/system-sleep}"
  hook_dest="$hook_dir/iwlwifi-reset"

  if [[ ! -f $hook_src ]]; then
    printf 'Missing Intel BE200 sleep reset hook: %s\n' "$hook_src" >&2
    exit 1
  fi

  if [[ ! -f $hook_dest || -L $hook_dest || $(stat -c '%u:%g:%a' -- "$hook_dest") != "0:0:755" ]] ||
    ! cmp -s "$hook_src" "$hook_dest"; then
    # Root runs the hook on suspend, so the installed copy must be root-owned.
    sudo install -D -T -m 0755 -o root -g root "$hook_src" "$hook_dest"
  fi
fi
