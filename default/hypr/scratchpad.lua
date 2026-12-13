local SCRATCHPAD = "special:scratchpad"

-- Hyprland carries floats to the new output without fitting them to it.
hl.on("workspace.special_active", function(workspace, monitor)
  if not workspace or workspace.name ~= SCRATCHPAD or not monitor or not monitor.scale then return end

  local width, height = monitor.width, monitor.height
  if monitor.transform % 2 == 1 then
    width, height = height, width
  end

  local reserved = monitor.reserved
  local left = monitor.x + reserved.left
  local top = monitor.y + reserved.top
  local usable_width = math.floor(width / monitor.scale - reserved.left - reserved.right)
  local usable_height = math.floor(height / monitor.scale - reserved.top - reserved.bottom)
  if usable_width <= 0 or usable_height <= 0 then return end

  for _, window in ipairs(hl.get_workspace_windows(SCRATCHPAD)) do
    if window.mapped and window.floating and not window.hidden and not window.pinned and window.fullscreen == 0 then
      local at, size = window.at, window.size
      local w, h = math.min(size.x, usable_width), math.min(size.y, usable_height)
      local x = math.max(left, math.min(at.x, left + usable_width - w))
      local y = math.max(top, math.min(at.y, top + usable_height - h))
      local target = "address:" .. window.address

      if w ~= size.x or h ~= size.y then
        hl.dispatch(hl.dsp.window.resize({ window = target, x = w, y = h, relative = false }))
      end
      if x ~= at.x or y ~= at.y then
        hl.dispatch(hl.dsp.window.move({ window = target, x = x, y = y, relative = false }))
      end
    end
  end
end)
