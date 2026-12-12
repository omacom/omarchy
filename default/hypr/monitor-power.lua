-- Recheck and apply the power change in one compositor call. The default monitor
-- list omits mirror targets, so include all connected outputs.
return function(output, disabled, description)
  -- Saved laptop toggles omit the second argument.
  disabled = disabled ~= false
  local target, usable_peer
  for _, monitor in ipairs(hl.get_monitors({ all = true })) do
    if monitor.name == output then
      target = monitor
    elseif monitor.enabled and monitor.hardware_details.backend == "drm" and monitor.width > 0 and monitor.height > 0 then
      usable_peer = true
    end
  end
  if not target or target.hardware_details.backend ~= "drm" then return false end
  if description and description ~= "" and target.description ~= description then return false end
  if disabled then
    if not usable_peer then return false end
    for _, mirror in ipairs(target.mirrors) do
      if mirror.enabled then return false end
    end
  end
  hl.monitor({ output = output, disabled = disabled })
  return true
end
