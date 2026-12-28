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
local held = {}

local function virtual(name)
  return name == "FALLBACK" or name:match("^HEADLESS") or name:match("^hypr%-")
end

local function external(name)
  return not virtual(name) and not name:match("^eDP%-") and not name:match("^LVDS%-") and not name:match("^DSI%-")
end

-- True when some unheld real display other than skip is present and none is
-- lit. A disabled panel counts as present and blanked, so a disabled laptop
-- panel keeps the hold alive when its external outputs disconnect. If no
-- unheld real display remains at all (a desktop whose only monitors are
-- already held), return false so the reload can bring them back on wake.
local function all_blanked(skip)
  local seen = false
  for _, monitor in ipairs(hl.get_monitors()) do
    if monitor.name ~= skip and not held[monitor.name] and not virtual(monitor.name) then
      if monitor.enabled ~= false and monitor.dpms_status then
        return false
      end
      seen = true
    end
  end
  return seen
end

-- A display turned back on raises no event, so the hold polls while it lasts.
local function watch()
  if all_blanked() then
    hl.timer(watch, { timeout = 1000, type = "oneshot" })
    return
  end

  held = {}
  if marker then
    os.remove(marker)
  end
  -- Let the update guard reload on resume or defer to the next session.
  hl.exec_cmd("omarchy-hyprland-reload-guard paused || OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl")
end

hl.on("monitor.removed", function(monitor)
  local name = monitor and monitor.name
  if not name or held[name] or not external(name) or not all_blanked(name) then
    return
  end

  local first = next(held) == nil
  held[name] = true
  hl.monitor({ output = name, disabled = true })
  local file = marker and io.open(marker, "w")
  if file then
    for output in pairs(held) do
      file:write(output, "\n")
    end
    file:close()
  end
  if first then
    hl.timer(watch, { timeout = 1000, type = "oneshot" })
  end
end)

local file = marker and io.open(marker, "r")
if not file then
  return
end

-- The keybinding scan has no monitors and leaves the marker alone.
if #hl.get_monitors() == 0 then
  file:close()
  return
end

for name in file:lines() do
  if external(name) then
    held[name] = true
  end
end
file:close()

if next(held) and all_blanked() then
  for name in pairs(held) do
    hl.monitor({ output = name, disabled = true })
  end
  hl.timer(watch, { timeout = 1000, type = "oneshot" })
else
  held = {}
  os.remove(marker)
end
