local function start_session()
  if not os.getenv("WAYLAND_DISPLAY") then
    return
  end
  -- The helper claims this instance's startup marker, adopts sessions that
  -- were already running before it existed, and spawns every startup command
  -- itself. Launch it async so Hyprland never blocks on a subprocess pipe.
  hl.exec_cmd("omarchy-hyprland-autostart")
end

hl.on("hyprland.start", start_session)
-- Safe-mode recovery reloads the user config without another hyprland.start.
hl.on("config.reloaded", start_session)
