-- Names of the input devices that report a tablet-mode switch, for binding it.
--
-- A convertible folded into tablet mode, or a detachable with its keyboard off,
-- reports it through SW_TABLET_MODE: bit 1 of the device's switch bitmap, whose
-- last word holds the low bits. The device is called something different by
-- every driver ("AMD SFH tablet mode switch", "Intel HID switches", ...), so it
-- is found by that bit, never by name.
--
-- The config loads on Hyprland's main thread, so this reads the kernel's device
-- list as a plain file rather than asking omarchy-hw-tablet-mode, which answers
-- the same question for scripts: a child process here could stall the desktop.

return function(path)
  local file = io.open(path or "/proc/bus/input/devices", "r")
  if not file then
    return {}
  end

  local names, seen, name = {}, {}, nil
  for line in file:lines() do
    if line == "" then
      name = nil
    else
      name = line:match('^N: Name="(.*)"$') or name

      local switches = line:match("^B: SW=([%x ]+)$")
      local low = switches and switches:match("(%x)%s*$")
      -- A name ends up inside a Hyprland bind, so it must be one printable line.
      if low and tonumber(low, 16) & 2 ~= 0 and name and name ~= "" and not name:find("%c") and not seen[name] then
        seen[name] = true
        names[#names + 1] = name
      end
    end
  end
  file:close()

  return names
end
