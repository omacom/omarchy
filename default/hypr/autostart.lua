hl.on("hyprland.start", function()
  -- Slow app launch fix -- set systemd and D-Bus activation vars before
  -- starting session services.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")

  hl.exec_cmd("omarchy-launch-shell")
  hl.exec_cmd("omarchy-provision-first-run")
  -- The hidden browser keeps the environment it starts with all session, and a
  -- queued command may need the browser closed, so it starts after both and
  -- out of the way of the first frame.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all; omarchy-provision-next-boot; sleep 2; systemctl --user start omarchy-browser-prewarm.service")
  hl.exec_cmd("omarchy-powerprofiles-init")
  hl.exec_cmd("omarchy-hyprland-software-rendering")
  hl.exec_cmd(o.launch("omarchy-hyprland-monitor-watch"))

  -- Defer background daemons that aren't needed for the first frame so
  -- omarchy-shell brings up the desktop without competing for CPU and I/O.
  -- Encrypted drives unlock with their keyfile or ask for their password in the shell (omarchy-drive-unlock).
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-drive-automount"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && omarchy-hook post-boot")
end)

-- The driver may arrive with a dock after setup, or for an existing user.
local function apply_displaylink_cursor()
  hl.exec_cmd("omarchy-hyprland-evdi-cursor")
end
hl.on("hyprland.start", apply_displaylink_cursor)
hl.on("monitor.added", apply_displaylink_cursor)
