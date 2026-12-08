-- Recheck and apply the disable in one compositor call. The default monitor
-- list omits mirror targets, so include all connected outputs.
return function(output)
  local target, usable_peer
  for _, monitor in ipairs(hl.get_monitors({ all = true })) do
    if monitor.name == output then
      target = monitor
    elseif monitor.enabled and monitor.hardware_details.backend == "drm" and monitor.width > 0 and monitor.height > 0 then
      usable_peer = true
    end
  end
  if not usable_peer or not target or target.hardware_details.backend ~= "drm" then return false end
  for _, mirror in ipairs(target.mirrors) do
    if mirror.enabled then return false end
  end
  hl.monitor({ output = output, disabled = true })
  return true
end
