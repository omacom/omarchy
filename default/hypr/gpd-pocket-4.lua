-- Fixed orientation for the portrait-mounted panel, independent of sensors.
-- User monitor/input overrides load after these defaults; reload reapplies it.
-- Match the same DMI names as omarchy-hw-gpd-pocket-4 directly: Hyprland
-- evaluates this config on its main thread, so spawning the detector here
-- could freeze login and every reload if the child stalls.
local function dmi_matches(pattern)
  for _, name in ipairs({ "product_name", "product_family" }) do
    local file = io.open("/sys/class/dmi/id/" .. name, "r")
    if file then
      local value = file:read("*a") or ""
      file:close()
      if value:lower():find(pattern, 1, true) then
        return true
      end
    end
  end
  return false
end

if dmi_matches("g1628-04") or dmi_matches("pocket 4") then
  -- Hyprland replaces the udev matrix. Both live and saved Display panel
  -- rotations go through hl.monitor, so turn the digitizer with the panel.
  local monitor = hl.monitor
  hl.monitor = function(rule)
    local result = monitor(rule)
    if type(rule) == "table" and rule.output == "eDP-1" and rule.transform ~= nil then
      hl.device({ name = "nvtk0603:00-0603:f001", transform = rule.transform })
    end
    return result
  end

  hl.monitor({ output = "eDP-1", transform = 3 })
end
