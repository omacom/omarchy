-- Keep an external monitor dark while the other displays are blanked.
--
-- Some monitors drop hotplug a few seconds after their signal stops. Blanked
-- by the lock, such a monitor leaves, Hyprland adds it back lit, and the
-- lock's blank cuts it again, so a locked desktop relights every ~12 s for as
-- long as nobody is there (#19323). An external output that leaves while every
-- other display is blanked is therefore disabled: when it returns it gets no
-- signal and stays asleep. The first wake (any display lit again) reloads the
-- config, which brings the monitor back under its usual rules.
--
-- Hyprland starts a fresh Lua state on every reload, so a marker in this
-- Hyprland instance's runtime directory carries the hold across reloads.

local runtime = os.getenv("XDG_RUNTIME_DIR")
local signature = os.getenv("HYPRLAND_INSTANCE_SIGNATURE")
local marker = runtime and runtime ~= "" and signature and signature ~= ""
  and runtime .. "/hypr/" .. signature .. "/omarchy-blank-hold"
local held = nil

local function virtual(name)
  return name == "FALLBACK" or name:match("^HEADLESS") or name:match("^hypr%-")
end

local function external(name)
  return not virtual(name) and not name:match("^eDP%-") and not name:match("^LVDS%-") and not name:match("^DSI%-")
end

-- True when some real display other than skip is enabled and none is lit.
local function all_blanked(skip)
  local seen = false
  for _, monitor in ipairs(hl.get_monitors()) do
    if monitor.name ~= skip and not virtual(monitor.name) and monitor.enabled ~= false then
      if monitor.dpms_status then
        return false
      end
      seen = true
    end
  end
  return seen
end

-- A display turned back on raises no event, so the hold polls while it lasts.
local function watch()
  if not held then
    return
  end

  if all_blanked(held) then
    hl.timer(watch, { timeout = 1000, type = "oneshot" })
  else
    held = nil
    if marker then
      os.remove(marker)
    end
    hl.exec_cmd("hyprctl reload")
  end
end

local function hold(name)
  held = name
  hl.monitor({ output = name, disabled = true })
  if marker then
    local file = io.open(marker, "w")
    if file then
      file:write(name)
      file:close()
    end
  end
  hl.timer(watch, { timeout = 1000, type = "oneshot" })
end

hl.on("monitor.removed", function(monitor)
  local name = monitor and monitor.name
  if not held and name and external(name) and all_blanked(name) then
    hold(name)
  end
end)

-- After a reload, hold again while the displays are still blanked. The
-- keybinding scan (omarchy-menu-keybindings) runs this file too, against a
-- stub with no monitors, and leaves the marker alone.
local file = marker and io.open(marker, "r")
if file then
  local name = file:read("*l")
  file:close()
  if #hl.get_monitors() > 0 then
    if name and external(name) and all_blanked(name) then
      hold(name)
    else
      os.remove(marker)
    end
  end
end
