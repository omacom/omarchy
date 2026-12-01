-- Tag the built-in Windows VM RDP window so Hyprland switches to keyboard
-- passthrough automatically while it has focus (see default/hypr/bindings/passthrough.lua).
-- Users can tag other VMs or remote desktop clients with +passthrough for the same behavior.
o.window({ title = "^Windows VM - Omarchy$" }, { tag = "+passthrough" })
