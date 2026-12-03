-- Syncs the desktop's monitor transform, position and scale to
-- /var/lib/omarchy/login/monitors (for the greeter) and the ESP credential
-- (for the boot splash) by spawning omarchy-hyprland-monitor-login only when
-- the running layout differs from the published copy or an ESP retry is queued.

local COPY = os.getenv("OMARCHY_LOGIN_MONITORS_PATH") or "/var/lib/omarchy/login/monitors"

local M = {}

local function carried(identity)
  return type(identity) == "string" and #identity <= 128
    and identity:match("^[%w._()+/-][%w ._()+/-]*$") ~= nil
end

local function published()
  local layouts, count, retry = {}, 0, false
  local file = io.open(COPY, "r")
  if not file then
    return layouts, 0, false
  end
  for line in file:lines() do
    local transform, x, y, scale, identity = line:match("^([0-7])\t(%-?%d+)\t(%-?%d+)\t([%d.]+)\t(.+)$")
    if identity then
      local desc = identity:gsub(",", ""):gsub("^Unknown ", ""):gsub(" Unknown$", ""):gsub(" +$", "")
      layouts[desc] = { transform = tonumber(transform), x = tonumber(x), y = tonumber(y), scale = tonumber(scale) }
      count = count + 1
    elseif line:match("^#") then
      retry = true
    end
  end
  file:close()
  return layouts, count, retry
end

function M.stale()
  local layouts, saved_count, retry = published()
  if retry then
    return true
  end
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
      local scale_changed = not line or not line.scale or math.abs(line.scale - (monitor.scale or 1)) > 0.000001
      if #running == 1 and transform == 0 then
        if line and (saved_count == 1 or line.transform ~= 0 or scale_changed) then
          return true
        end
      elseif not line or line.transform ~= transform or line.x ~= monitor.x or line.y ~= monitor.y or scale_changed then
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
  hl.on(event, M.sync)
end

return M
