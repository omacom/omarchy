-- On Apple Silicon, wide-gamut displays like the Pro Display XDR show sRGB
-- oversaturated. macOS matches colors to the display itself, so the Mac's
-- display controller sends the panel's native gamut, and Asahi's driver has no
-- Colorspace property to tell the display the signal is sRGB instead. Have
-- Hyprland map sRGB into the gamut each display's EDID reports, which changes
-- nothing on an sRGB display. A PC signals sRGB and the display maps it, so
-- doing this there would convert twice and wash the colors out.
--
-- Intel MacBook Pros with P3 panels also send the built-in panel its native
-- gamut. Map that eDP output only, and only if the EDID has usable primaries.
--
-- Every monitor rule goes through hl.monitor, from the config and from the
-- bin/ commands' hyprctl eval alike, and a rule without cm puts the display
-- back on sRGB. So wrap it. A cm chosen in hypr/monitors.lua still wins: the
-- panel's rules name the port and carry no cm, so they take the choice made
-- for that port, for the monitor's description, or for every monitor.

local paths = require("default.hypr.paths")

local chosen = {}

local function chosen_for(output)
  if chosen[output] then
    return chosen[output]
  end

  for _, monitor in ipairs(hl.get_monitors()) do
    if monitor.name == output then
      local description = monitor.description or ""
      for key, cm in pairs(chosen) do
        local prefix = key:match("^desc:(.+)$")
        if prefix and description:sub(1, #prefix) == prefix then
          return cm
        end
      end
    end
  end

  return chosen[""]
end

local function has_primaries(edid)
  if not edid or #edid < 128 or edid:sub(1, 8) ~= "\0\255\255\255\255\255\255\0" then
    return false
  end

  -- EDID base block: each chromaticity coordinate has eight high bits and
  -- two packed low bits. Reject degenerate triangles, which can't map color.
  local function coordinate(high, low, shift)
    return (edid:byte(high) * 4 + ((edid:byte(low) >> shift) & 3)) / 1024
  end
  local rx, ry = coordinate(28, 26, 6), coordinate(29, 26, 4)
  local gx, gy = coordinate(30, 26, 2), coordinate(31, 26, 0)
  local bx, by = coordinate(32, 27, 6), coordinate(33, 27, 4)
  return math.abs((gx - rx) * (by - ry) - (gy - ry) * (bx - rx)) / 2 > 0.01
end

local function read(path, format)
  local file = io.open(path, "rb")
  if file then
    local value = file:read(format)
    file:close()
    return value
  end
end

-- The Intel MacBook Pro families with P3 panels span late 2016 through 2020.
local function intel_macbook_pro()
  for _, field in ipairs({ "product_name", "product_family" }) do
    local model = read("/sys/class/dmi/id/" .. field, "l")
    if model and model:lower():match("^macbookpro1[3-6],%d$") then
      return true
    end
  end
end

local function lookup_make(id)
  local file = io.open("/usr/share/hwdata/pnp.ids", "r")
  if not file then
    return
  end
  for line in file:lines() do
    local key, make = line:match("^(%S+)%s+(.+)$")
    if key == id then
      file:close()
      return make
    end
  end
  file:close()
  return id
end

local function descriptions(edid, port)
  -- Aquamarine resolves the EDID vendor through hwdata and uses libdisplay-info
  -- for the model and serial. Hyprland accepts both short and full descriptions.
  local vendor = string.unpack(">I2", edid, 9)
  local id = string.char(64 + ((vendor >> 10) & 31), 64 + ((vendor >> 5) & 31), 64 + (vendor & 31))
  local make = lookup_make(id)
  if not make then
    return {}
  end
  local function descriptor(tag)
    for offset = 55, 109, 18 do
      if edid:sub(offset, offset + 3) == "\0\0\0" .. string.char(tag) then
        local value = edid:sub(offset + 5, offset + 17):match("^[^\0\n]+")
        if value then
          return (value:gsub("[^\32-\126]", function(byte) return ("\\x%02x"):format(byte:byte()) end))
        end
      end
    end
  end
  local model = descriptor(0xfc) or ("0x%04X"):format(string.unpack("<I2", edid, 11))
  local serial_number = string.unpack("<I4", edid, 13)
  local serial = descriptor(0xff) or (serial_number ~= 0 and ("0x%08X"):format(serial_number) or "")
  local description = (make .. " " .. model .. " " .. serial):gsub(",", "")
  return { short = description:match("^%s*(.-)%s*$"), full = description .. " (" .. port .. ")" }
end

local function p3_ports()
  local ports = {}
  -- Read the laptop's DRM nodes directly, even before Hyprland discovers them.
  for card = 0, 15 do
    for connector = 1, 4 do
      local port = "eDP-" .. connector
      local edid = read("/sys/class/drm/card" .. card .. "-" .. port .. "/edid", 128)
      if has_primaries(edid) then
        ports[port] = descriptions(edid, port)
      end
    end
  end
  return ports
end

local apple_silicon = o.shell_succeeds(o.shell_quote(paths.omarchy_path .. "/bin/omarchy-hw-aarch64-apple"))
if apple_silicon or intel_macbook_pro() then
  local monitor = hl.monitor
  local ports = not apple_silicon and p3_ports() or {}
  local named, described, description_choices = {}, {}, {}

  local function matches_panel(port, prefix)
    local short, full = ports[port].short, ports[port].full
    if not short then
      for _, connected in ipairs(hl.get_monitors()) do
        if connected.name == port and connected.description and connected.description ~= "" then
          short = connected.description
          break
        end
      end
    end
    if short then
      return short:sub(1, #prefix) == prefix or (full ~= nil and full:sub(1, #prefix) == prefix)
    end
  end

  local function has_specific_rule(port)
    if named[port] or not next(described) then
      return named[port]
    end

    for prefix in pairs(described) do
      if matches_panel(port, prefix) ~= false then
        return true
      end
    end
    return false
  end

  local function panel_color(port)
    if chosen[port] then
      return chosen[port]
    end
    for i = #description_choices, 1, -1 do
      local choice = description_choices[i]
      if matches_panel(port, choice.prefix) then
        return choice.cm
      end
    end
    return chosen[""] or "edid"
  end

  local function apply_panel_rule(rule, output, cm)
    local panel_rule = {}
    for key, value in pairs(rule) do
      panel_rule[key] = value
    end
    panel_rule.output, panel_rule.cm = output, cm
    monitor(panel_rule)
  end

  hl.monitor = function(rule)
    if type(rule) ~= "table" then
      return monitor(rule)
    end

    local output = rule.output or ""
    local prefix = not apple_silicon and output:match("^desc:%s*(.-)%s*$")
    if prefix then
      described[prefix] = true
      if rule.cm ~= nil then
        description_choices[#description_choices + 1] = { prefix = prefix, cm = rule.cm }
      end
    elseif ports[output] then
      named[output] = true
    end

    if rule.cm ~= nil then
      chosen[output] = rule.cm
    elseif apple_silicon then
      rule.cm = chosen_for(output) or "edid"
    elseif ports[output] then
      rule.cm = panel_color(output)
    end

    local result = monitor(rule)
    if output == "" then
      -- Keep the catch-all intact for external displays and copy its options
      -- only for panels that don't already have a more specific rule.
      for port in pairs(ports) do
        if not has_specific_rule(port) then
          apply_panel_rule(rule, port, chosen[""] or "edid")
        end
      end
    elseif prefix and chosen[output] == nil then
      -- A description can also match an external display. Use Hyprland's
      -- connector-qualified description to apply the default just to the panel.
      for port, description in pairs(ports) do
        if description.full and matches_panel(port, prefix) then
          apply_panel_rule(rule, "desc:" .. description.full, panel_color(port))
        end
      end
    end
    return result
  end
end
