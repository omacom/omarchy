local function regular_file_exists(path)
  local file = io.open(path, "r")
  if not file then
    return false
  end
  local ok = file:read(0) ~= nil
  file:close()
  return ok
end

-- The native TTFX Plymouth splash left its last frame for the desktop, and its
-- continuity client is installed (default/hypr/plymouth-handoff.lua checks the
-- same paths before it holds that frame on screen).
local function plymouth_handoff_pending()
  local frame = os.getenv("OMARCHY_PLYMOUTH_HANDOFF_FRAME") or "/run/omarchy-plymouth-handoff.raw"
  local launcher = os.getenv("OMARCHY_PLYMOUTH_CONTINUITY_LAUNCHER")
    or "/usr/lib/omarchy/plymouth/omarchy-plymouth-continuity-run"
  for _, path in ipairs({ frame, launcher }) do
    local file = io.open(path, "r")
    if not file then
      return false
    end
    file:close()
  end
  return true
end

hl.on("hyprland.start", function()
  -- Start the shell first so it brings up the desktop without competing with
  -- session helpers. After a native Plymouth boot, omarchy-plymouth-handoff
  -- starts the continuity client over the boot frame, then the shell.
  if plymouth_handoff_pending() then
    hl.exec_cmd("omarchy-plymouth-handoff --launch-shell")
  else
    hl.exec_cmd("omarchy-launch-shell")
  end
  -- Export Wayland/Hyprland runtime vars to systemd and D-Bus so
  -- omarchy-system-session wait-ready can release graphical-session.target.
  hl.exec_cmd("omarchy-system-session finalize")

  local home = os.getenv("HOME")
  if not home or not regular_file_exists(home .. "/.local/state/omarchy/done/first-run-user") then
    hl.exec_cmd("omarchy-provision-first-run")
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
  hl.exec_cmd("sleep 1.5 && omarchy-powerprofiles-init")
  hl.exec_cmd("omarchy-provision-next-boot; sleep 2 && systemctl --user start omarchy-browser-prewarm.service")
  -- Encrypted drives unlock with their keyfile or ask for their password in the shell (omarchy-drive-unlock).
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-drive-automount"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && " .. o.launch("omarchy-hook post-boot"))
end)
