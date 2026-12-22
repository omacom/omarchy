echo "Grant active desktop user access to Qualcomm Hexagon NPU"

if omarchy-hw-aarch64-qualcomm; then
  rule_source="$OMARCHY_PATH/default/udev/qualcomm-hexagon-npu.rules"
  rule_target=/etc/udev/rules.d/70-qualcomm-hexagon-npu.rules

  if [[ ! -r $rule_source ]]; then
    echo "Waiting for omarchy to ship the Qualcomm Hexagon NPU udev rule"
    exit 75
  fi

  if [[ ! -f $rule_target ]] || ! cmp -s "$rule_source" "$rule_target"; then
    sudo install -Dm644 "$rule_source" "$rule_target"
    sudo udevadm control --reload-rules
    sudo udevadm trigger --action=add --sysname-match=fastrpc-cdsp
    sudo udevadm trigger --action=add --subsystem-match=dma_heap --sysname-match=system
    sudo udevadm settle
  fi
fi
