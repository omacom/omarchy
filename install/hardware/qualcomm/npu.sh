# Grant active local desktop session access to the Qualcomm Hexagon NPU
# (/dev/fastrpc-cdsp) and system DMA heap (/dev/dma_heap/system).

if omarchy-hw-aarch64-qualcomm; then
  sudo install -Dm644 "$OMARCHY_PATH/default/udev/qualcomm-hexagon-npu.rules" \
    /etc/udev/rules.d/70-qualcomm-hexagon-npu.rules
fi
