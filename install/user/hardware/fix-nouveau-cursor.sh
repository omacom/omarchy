# Disable hardware cursors when nouveau drives at least one display connector.
#
# The nouveau DRM driver does not display the hardware cursor plane on many
# older NVIDIA GPUs, leaving the mouse pointer invisible under Hyprland.
# Hybrid laptops where nouveau is render-only expose no display connectors and
# scan out through another GPU (such as Intel i915 or AMD amdgpu), so leave
# their hardware cursors enabled.
# Skip the fix when the proprietary driver was configured: supported GPUs can
# still use nouveau during installation before switching drivers on reboot.
nvidia_config="${OMARCHY_NVIDIA_MODPROBE_CONFIG:-/etc/modprobe.d/nvidia.conf}"
nouveau_driver="${OMARCHY_NOUVEAU_DRIVER_PATH:-/sys/bus/pci/drivers/nouveau}"

has_nouveau_display=0
_had_nullglob=0
if shopt -q nullglob; then
  _had_nullglob=1
else
  shopt -s nullglob
fi
for connector in "$nouveau_driver"/*/drm/card[0-9]*/card[0-9]*-*; do
  if [[ -d $connector && ${connector##*/} != *-Writeback-* ]]; then
    has_nouveau_display=1
    break
  fi
done
(( _had_nullglob )) || shopt -u nullglob
unset _had_nullglob

if [[ ! -f $nvidia_config ]] && (( has_nouveau_display )); then
  looknfeel="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/looknfeel.lua"

  if [[ -f $looknfeel ]] && ! grep -q 'no_hardware_cursors' "$looknfeel"; then
    echo "Detected nouveau driver. Forcing software cursors so the mouse pointer stays visible."

    cat >>"$looknfeel" <<'EOF'

-- nouveau does not display the hardware cursor plane on many older NVIDIA GPUs,
-- leaving the pointer invisible on the physical display. Render it in software.
hl.config({
  cursor = {
    no_hardware_cursors = true,
  },
})
EOF
  fi
fi
