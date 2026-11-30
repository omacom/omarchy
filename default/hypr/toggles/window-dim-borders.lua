-- Halve the brightness of the focused window's border, whatever the theme sets.
-- A bright border stays in one place for hours, which leaves image retention
-- on some LCDs and wears an OLED unevenly.
local brightness = 0.5

-- Hyprland reports a border as { colors = { "0xAARRGGBB", ... }, angle = ... }.
-- Each color keeps its alpha, and a gradient keeps its angle.
local function dimmed(option)
  local border = hl.get_config(option)
  if type(border) ~= "table" or type(border.colors) ~= "table" then
    return nil
  end

  for index, color in ipairs(border.colors) do
    local alpha, rgb = color:match("^0x(%x%x)(%x%x%x%x%x%x)$")
    if not alpha then
      return nil
    end

    local channels = rgb:gsub("%x%x", function(channel)
      return string.format("%02x", math.floor(tonumber(channel, 16) * brightness + 0.5))
    end)
    border.colors[index] = "rgba(" .. channels .. alpha .. ")"
  end

  return border
end

hl.config({
  general = {
    col = {
      active_border = dimmed("general.col.active_border"),
    },
  },

  group = {
    col = {
      border_active = dimmed("group.col.border_active"),
    },
  },
})
