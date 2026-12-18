-- Intel MacBook Pro P3 panels need EDID color only on the built-in eDP
-- output. Keep the Apple Silicon display and signalling policy separate.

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

return function()
  if not intel_macbook_pro() then
    return
  end

  local ports = p3_ports()
  if not next(ports) then
    return
  end

  local monitor = hl.monitor
  local named, described, description_choices = {}, {}, {}
  local chosen = {}
  local description_count = 0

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

    for _, description in pairs(described) do
      if matches_panel(port, description.prefix) ~= false then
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

  local function apply_rule(rule, output, cm)
    local copy = {}
    for key, value in pairs(rule) do
      copy[key] = value
    end
    copy.output, copy.cm = output, cm
    return monitor(copy)
  end

  hl.monitor = function(rule)
    if type(rule) ~= "table" or type(rule.output) ~= "string" then
      return monitor(rule)
    end

    local output = rule.output
    local prefix = output:match("^desc:%s*(.-)%s*$")
    if prefix then
      if not described[output] then
        description_count = description_count + 1
        -- Hyprland trims the spaces when matching, but merges exact strings.
        -- Reserve one space for the catch-all and reuse a selector for repeated rules.
        described[output] = { prefix = prefix, selector = "desc:" .. string.rep(" ", description_count + 1) }
      end
      if rule.cm ~= nil then
        description_choices[#description_choices + 1] = { prefix = prefix, cm = rule.cm }
      end
    elseif ports[output] then
      named[output] = true
    end

    if rule.cm ~= nil then
      chosen[output] = rule.cm
    elseif ports[output] then
      rule.cm = panel_color(output)
    end

    local result
    if prefix then
      -- Hyprland trims description selectors when matching, but merges only
      -- identical strings. Keep authored rules separate from panel copies.
      result = apply_rule(rule, output .. " ", rule.cm)
    else
      result = monitor(rule)
    end
    if output == "" then
      -- Keep the catch-all intact for external displays and copy its options
      -- only for panels that don't already have a more specific rule.
      -- Keep the fallback selector distinct from both connector rules and
      -- description copies. Hyprland merges fields for identical selectors.
      for port, description in pairs(ports) do
        if description.full and not has_specific_rule(port) then
          apply_rule(rule, "desc: " .. description.full, chosen[""] or "edid")
        end
      end
    elseif prefix and chosen[output] == nil then
      -- A description can also match an external display. Use Hyprland's
      -- connector-qualified description to apply the default just to the panel.
      for port, description in pairs(ports) do
        if description.full and matches_panel(port, prefix) then
          apply_rule(rule, described[output].selector .. description.full, panel_color(port))
        end
      end
    end
    return result
  end
end
