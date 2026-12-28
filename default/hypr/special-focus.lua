-- Closing the scratchpad, the Quake console or another special workspace over an
-- empty workspace leaves the keyboard with its hidden window, which then takes
-- everything typed. Measured on Hyprland 0.57.2, focusing the workspace that is
-- already active does nothing, so go to another one and back in the same step.
-- By way of the previous one, "Former workspace" still leads where it did.
hl.on("workspace.special_active", function(ws, mon)
  if ws or not mon or not mon.focused then return end

  local window = hl.get_active_window()
  local held_by = window and window.workspace
  if not held_by or not held_by.special or held_by.visible then return end

  -- An empty workspace is gone once left, so its id is read first.
  local id = mon.active_workspace.id
  hl.dispatch(hl.dsp.focus({ workspace = "previous_per_monitor" }))
  if mon.active_workspace.id == id then
    hl.dispatch(hl.dsp.focus({ workspace = "emptynm" }))
  end
  hl.dispatch(hl.dsp.focus({ workspace = id }))
end)
