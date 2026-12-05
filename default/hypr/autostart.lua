local function regular_file_exists(path)
  local file = io.open(path, "r")
  if not file then
    return false
  end
  local ok = file:read(0) ~= nil
  file:close()
  return ok
end

hl.on("hyprland.start", function()
  -- Start the shell first so it brings up the desktop without competing with
  -- session helpers.
  hl.exec_cmd("omarchy-launch-shell")
  -- Slow app launch fix -- set systemd and D-Bus activation vars before
  -- starting session services.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")

  local home = os.getenv("HOME")
  if not home or not regular_file_exists(home .. "/.local/state/omarchy/done/first-run-user") then
    hl.exec_cmd("omarchy-provision-first-run")
  end

  hl.exec_cmd("omarchy-hyprland-software-rendering")
  hl.exec_cmd(o.launch("omarchy-hyprland-monitor-watch"))

  -- Defer background daemons and non-first-frame helpers so omarchy-shell
  -- brings up the desktop without competing for CPU and I/O. The hidden
  -- browser keeps the environment it starts with all session, and a queued
  -- command may need the browser closed, so it starts after next-boot.
  hl.exec_cmd("sleep 1.5 && omarchy-powerprofiles-init")
  hl.exec_cmd("sleep 1.5 && omarchy-provision-next-boot; sleep 0.5; systemctl --user start omarchy-browser-prewarm.service")
  -- Encrypted drives unlock with their keyfile or ask for their password in the shell (omarchy-drive-unlock).
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-drive-automount"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && omarchy-hook post-boot")
end)
