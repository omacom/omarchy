# Grant active local desktop session access to the Qualcomm Hexagon NPU
# (/dev/fastrpc-cdsp) and system DMA heap (/dev/dma_heap/system).

if omarchy-hw-aarch64-qualcomm; then
  sudo install -Dm644 "$OMARCHY_PATH/default/udev/qualcomm-hexagon-npu.rules" \
    /etc/udev/rules.d/70-qualcomm-hexagon-npu.rules

  if [[ -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null; then
    sudo udevadm control --reload-rules || true
    sudo udevadm trigger --action=add --sysname-match=fastrpc-cdsp || true
    sudo udevadm trigger --action=add --subsystem-match=dma_heap --sysname-match=system || true
    sudo udevadm settle || true
  fi
fi
