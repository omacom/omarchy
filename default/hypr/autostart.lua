local paths = require("default.hypr.paths")

local function file_exists(path)
  local f = io.open(path, "r")
  if f then
    f:close()
    return true
  end
  return false
end

hl.on("hyprland.start", function()
  -- Slow app launch fix -- set systemd and D-Bus activation vars before
  -- starting session services.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")

  hl.exec_cmd("omarchy-launch-shell")
  hl.exec_cmd("omarchy-hyprland-software-rendering")

  if not file_exists(paths.home .. "/.local/state/omarchy/done/first-run-user") then
    hl.exec_cmd("omarchy-provision-first-run")
  end

  hl.exec_cmd(o.launch("omarchy-hyprland-monitor-watch"))

  -- Defer non-first-frame startup helpers so omarchy-shell brings up the
  -- desktop without competing for CPU and I/O. The hidden browser keeps the
  -- environment it starts with all session, and a queued command may need the
  -- browser closed, so it starts after dbus-update-activation-environment and
  -- omarchy-provision-next-boot.
  hl.exec_cmd("sleep 1.5 && { omarchy-powerprofiles-init & { dbus-update-activation-environment --systemd --all; omarchy-provision-next-boot; sleep 0.5; systemctl --user start omarchy-browser-prewarm.service; } & }")

  -- Encrypted drives unlock with their keyfile or ask for their password in the shell (omarchy-drive-unlock).
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-drive-automount"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && omarchy-hook post-boot")
end)
