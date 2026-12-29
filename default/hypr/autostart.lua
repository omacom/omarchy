local function regular_file_exists(path)
  local file = io.open(path, "r")
  if not file then
    return false
  end
  local ok = file:read(0) ~= nil
  file:close()
  return ok
end

local function start_session()
  if not os.getenv("WAYLAND_DISPLAY") then
    return
  end
  if not o.shell_succeeds("omarchy-hyprland-autostart-claim") then
    return
  end

  -- Start the shell first so it brings up the desktop without competing with
  -- session helpers.
  hl.exec_cmd("omarchy-launch-shell")
  -- Export Wayland/Hyprland runtime vars to systemd and D-Bus so
  -- omarchy-system-session wait-ready can release graphical-session.target.
  hl.exec_cmd("omarchy-system-session finalize")

  local home = os.getenv("HOME")
  if not home or not regular_file_exists(home .. "/.local/state/omarchy/done/first-run-user") then
    hl.exec_cmd("omarchy-provision-first-run")
  end

  if home and regular_file_exists(home .. "/.local/state/omarchy/current/cursors.name") then
    hl.exec_cmd("omarchy-theme-set-cursors")
  end

  hl.exec_cmd("omarchy-hyprland-software-rendering")
  hl.exec_cmd(o.launch("omarchy-hyprland-monitor-watch"))

  if
    regular_file_exists("/sys/class/leds/asus::camera/brightness")
    or regular_file_exists("/sys/class/leds/platform::camera/brightness")
    or (
      regular_file_exists("/sys/class/leds/orange:indicator/brightness")
      and regular_file_exists("/proc/device-tree/compatible")
    )
  then
    hl.exec_cmd("omarchy-camera-privacy sync")
  end

  -- Queued next-boot repairs (such as browser settings migrations) must land
  -- before the user opens affected apps; with nothing queued this returns
  -- immediately. Defer background daemons and browser prewarm so omarchy-shell
  -- brings up the desktop without competing for CPU and I/O, and prewarm still
  -- starts after next-boot.
  if o.cloud() then
    hl.exec_cmd("omarchy-provision-next-boot")
  else
    hl.exec_cmd("sleep 1.5 && omarchy-powerprofiles-init")
    hl.exec_cmd("omarchy-provision-next-boot; sleep 2 && systemctl --user start omarchy-browser-prewarm.service")
    -- Encrypted drives unlock with their keyfile or ask for their password in the shell (omarchy-drive-unlock).
    hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-drive-automount"))
    hl.exec_cmd("omarchy-toggle-enabled startup-sound-on && omarchy-theme-startup-sound play")
  end

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-hook post-boot"))
end

hl.on("hyprland.start", start_session)
-- Safe-mode recovery reloads the user config without another hyprland.start.
hl.on("config.reloaded", start_session)
