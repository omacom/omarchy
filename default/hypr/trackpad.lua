-- macOS's default pointer acceleration for the built-in Apple Silicon trackpad
-- (apple-mtp-multi-touch, M2 and later). Applied from default/hypr/toggles.lua
-- after hypr/input.lua, and only while input:sensitivity, input:accel_profile,
-- and any acceleration fields on this device are untouched.

local M = {}

local DEVICE_NAME = "apple-mtp-multi-touch"

-- macOS's default pointer curve (tracking speed 0.6875, 400 dpi, 120 Hz) for
-- the built-in trackpad (M2 and later): 64 evenly spaced points at 11 mm/s
-- (1.078 units/ms at 98 units/mm).
local macos_trackpad_points = {
  0, 0.04425, 0.10053, 0.19062, 0.28687, 0.39515, 0.51815, 0.65609,
  0.80915, 0.97743, 1.161, 1.3598, 1.574, 1.8035, 2.0482, 2.3082,
  2.5833, 2.8736, 3.179, 3.4993, 3.8344, 4.1838, 4.547, 4.9234,
  5.3124, 5.7132, 6.1251, 6.5475, 6.9798, 7.4211, 7.8708, 8.3283,
  8.7928, 9.2636, 9.7401, 10.222, 10.707, 11.197, 11.689, 12.183,
  12.679, 13.176, 13.673, 14.169, 14.664, 15.157, 15.648, 16.135,
  16.618, 17.096, 17.569, 18.036, 18.495, 18.948, 19.392, 19.827,
  20.252, 20.668, 21.072, 21.464, 21.844, 22.211, 22.564, 22.903,
}

local user_device_override = false
local watching = false

local function normalize_device_name(name)
  return name:gsub(" ", "-")
end

function M.watch()
  if watching or type(hl) ~= "table" or type(hl.device) ~= "function" then
    return
  end

  watching = true
  local raw_device = hl.device
  hl.device = function(opts)
    if
      type(opts) == "table"
      and type(opts.name) == "string"
      and normalize_device_name(opts.name) == DEVICE_NAME
      and (opts.accel_profile ~= nil or opts.sensitivity ~= nil or opts.scroll_points ~= nil)
    then
      user_device_override = true
    end
    return raw_device(opts)
  end
end

function M.apply()
  if
    user_device_override
    or type(hl) ~= "table"
    or type(hl.device) ~= "function"
    or type(hl.get_config) ~= "function"
  then
    return
  end

  if hl.get_config("input.sensitivity") ~= 0 or hl.get_config("input.accel_profile") ~= "" then
    return
  end

  -- A custom profile also takes over scrolling: scroll_points keeps the adaptive
  -- profile's scroll speed (0.9 x 0.2968 x 1000 / 25.4 / 98 px per unit).
  hl.device({
    name = DEVICE_NAME,
    accel_profile = "custom 1.078 " .. table.concat(macos_trackpad_points, " "),
    scroll_points = "1 0 0.1073",
  })
end

return M
