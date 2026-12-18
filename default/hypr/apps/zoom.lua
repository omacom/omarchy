-- Float Zoom's secondary windows (share toolbar, annotation bar, floating video,
-- dialogs, settings) by default, while keeping the main client and meeting
-- windows tiled.
o.window("^[zZ]oom$", { float = true })
o.window({ class = "^[zZ]oom$", title = "^(Zoom Workplace.*|Zoom Meeting|Meeting)$" }, { tile = true })
o.window({ class = "^[zZ]oom$", initial_title = "^(Zoom Workplace|Zoom Meeting|Meeting)$" }, { tile = true })

-- Under native Wayland, Zoom opens a full-monitor screen-share border overlay
-- (class "Zoom", title "zoom") without a click-through input region, which
-- blocks pointer input across the desktop. Move it silently to a hidden
-- special workspace so the screen share stays active and clicks reach windows.
local function covers_monitor(window)
  local size = window.size
  local monitor = window.monitor
  if not (size and monitor and monitor.width and monitor.height) then
    return false
  end

  local scale = monitor.scale or 1
  local width = math.floor(monitor.width / scale)
  local height = math.floor(monitor.height / scale)
  if (monitor.transform or 0) % 2 == 1 then
    width, height = height, width
  end

  return size.x >= width - 2 and size.y >= height - 2
end

hl.on("window.open", function(window)
  local class = window.class or ""
  if not (class == "Zoom" or class == "zoom") then
    return
  end
  if window.xwayland or window.title ~= "zoom" or not covers_monitor(window) then
    return
  end

  hl.dispatch(hl.dsp.window.move({
    workspace = "special:zoom-mask",
    follow = false,
    window = window,
  }))
end)
