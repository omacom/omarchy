# Apply the ported CachyOS chwd fallback GPU profile for a bare-metal display
# device that no vendor profile matches. VMs are owned by hardware/vm-gpu.sh.

if ! omarchy-hw-vm; then
  engine_cli="${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py"
  if selected=$(
    python3 "$engine_cli" plan --autoconfigure --class 03 --force --json |
      python3 -c 'import json,sys; data=json.load(sys.stdin); print("1" if "fallback" in data.get("selected", []) else "0")'
  ); then
    if [[ $selected == "1" ]]; then
      OMARCHY_PKG_DEFER=1 python3 "$engine_cli" apply --profile fallback
    fi
  fi
fi
