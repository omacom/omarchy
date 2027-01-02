# Disable hardware cursors when the vmwgfx driver is in use.
#
# The VMware SVGA II DRM driver (vmwgfx) does not display the hardware cursor
# plane, leaving the mouse pointer invisible under Hyprland.

if omarchy-cmd-present lspci &&
  LC_ALL=C lspci -k | grep -i 'Kernel driver in use: vmwgfx' >/dev/null; then
  looknfeel="$HOME/.config/hypr/looknfeel.lua"

  # Lua block comments can span lines and use matching brackets like --[=[ ... ]=].
  if [[ -f $looknfeel && -w $looknfeel ]] && perl -0777 -ne '
    s{--\[(=*)\[.*?\]\1\]|--[^\n]*}{ }gs;
    exit 1 if /\bno_hardware_cursors\s*=(?!=)/;
  ' <"$looknfeel"; then
    echo "Detected vmwgfx driver. Forcing software cursors so the mouse pointer stays visible."

    cat >>"$looknfeel" <<'EOF'

-- VMware SVGA II (vmwgfx) does not display the hardware cursor plane,
-- leaving the pointer invisible. Render it in software.
hl.config({
  cursor = {
    no_hardware_cursors = true,
  },
})
EOF
  fi
fi
