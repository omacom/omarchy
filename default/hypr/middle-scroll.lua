-- Apply middle-button scrolling to the mice captured when
-- omarchy-toggle-middle-scroll enabled it. Mouse names come from
-- `hyprctl devices` and are stored as plain data, never loaded as code.

local paths = require("default.hypr.paths")

return function()
  -- The flag is the switch. A names file left behind by a failed disable must
  -- not turn the grip back on at the next reload.
  local flag = io.open(paths.home .. "/.local/state/omarchy/toggles/middle-scroll", "r")
  if not flag then
    return
  end
  flag:close()

  local file = io.open(paths.home .. "/.local/state/omarchy/toggles/hypr/middle-scroll-mice", "r")
  if not file then
    return
  end

  for name in file:lines() do
    if name ~= "" then
      hl.device({ name = name, scroll_method = "on_button_down", scroll_button = 274 })
    end
  end
  file:close()
end
