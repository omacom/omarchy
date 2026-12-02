-- The login screen and the drive-unlock prompt turn and arrange the monitors
-- the way the desktop does, from a copy of each monitor's transform, position
-- and scale in /var/lib/omarchy/login/monitors (default/splash/greeter.lua
-- reads it, and the boot splash a copy on the ESP). Whenever a monitor may have
-- changed, this compares the running monitors with that copy, here where it
-- costs nothing, and only on a difference runs omarchy-hyprland-monitor-login
-- to bring both copies up to date.

local COPY = os.getenv("OMARCHY_LOGIN_MONITORS_PATH") or "/var/lib/omarchy/login/monitors"

local M = {}

-- The identities omarchy-system-login-monitors accepts; any other monitor
-- isn't carried over, so it never counts as out of date.
local function carried(identity)
  return type(identity) == "string" and #identity <= 128
    and identity:match("^[%w._()+/-][%w ._()+/-]*$") ~= nil
    and identity:match(" $") == nil
end

local function published()
  local layouts = {}
  local file = io.open(COPY, "r")
  if not file then
    return layouts
  end
  for line in file:lines() do
    local transform, x, y, scale, identity = line:match("^([0-7])\t(%-?%d+)\t(%-?%d+)\t([%d.]+)\t(.+)$")
    if identity then
      layouts[identity] = { transform = tonumber(transform), x = tonumber(x), y = tonumber(y), scale = tonumber(scale) }
    end
  end
  file:close()
  return layouts
end

-- Whether a running monitor is turned or placed otherwise than the copy says.
-- As omarchy-hyprland-monitor-login writes it, a monitor has a line when it is
-- turned or runs beside another, and a lone upright one has none.
function M.stale()
  local layouts = published()
  local running = {}
  for _, monitor in ipairs(hl.get_monitors()) do
    if not monitor.is_mirror then
      running[#running + 1] = monitor
    end
  end
  for _, monitor in ipairs(running) do
    if carried(monitor.description) then
      local line = layouts[monitor.description]
      local transform = monitor.transform or 0
      if #running == 1 and transform == 0 then
        if line then
          return true
        end
      elseif not line or line.transform ~= transform or line.x ~= monitor.x or line.y ~= monitor.y
          or not line.scale or math.abs(line.scale - (monitor.scale or 1)) > 0.000001 then
        return true
      end
    end
  end
  return false
end

function M.sync()
  if M.stale() then
    hl.exec_cmd("omarchy-hyprland-monitor-login")
  end
end

for _, event in ipairs({ "hyprland.start", "config.reloaded", "monitor.added", "monitor.layout_changed" }) do
  hl.on(event, function()
    M.sync()
  end)
end

return M
