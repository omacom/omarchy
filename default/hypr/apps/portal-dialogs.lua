local dialogs = {}

local function visible_dialogs_on(workspace)
  local found = {}
  for i = 1, #dialogs do
    local dialog = dialogs[i]
    if dialog.mapped and not dialog.hidden and dialog.workspace == workspace then
      found[#found + 1] = dialog
    end
  end
  return found
end

-- Lua cannot read the Wayland xdg_foreign parent, so do not guess which window
-- requested the chooser or redirect keyboard focus. Instead, keep open GTK
-- portal dialogs above unpinned floating windows on the same workspace so
-- clicking the requester cannot bury the dialog while other windows still keep
-- focus normally.
hl.on("window.open_early", function(dialog)
  if dialog.class ~= "xdg-desktop-portal-gtk" then return end

  for i = 1, #dialogs do
    if dialogs[i] == dialog then return end
  end
  dialogs[#dialogs + 1] = dialog
end)

hl.on("window.close", function(window)
  for i = #dialogs, 1, -1 do
    if window == dialogs[i] then
      table.remove(dialogs, i)
    end
  end
end)

hl.on("window.active", function(window)
  if not window or window.class == "xdg-desktop-portal-gtk" then return end
  if not window.floating or window.pinned then return end
  if #visible_dialogs_on(window.workspace) == 0 then return end

  -- Hyprland raises a clicked floating window after the focus event.
  hl.timer(function()
    if hl.get_active_window() ~= window or not window.floating or window.pinned then return end
    if not window.workspace or not window.workspace.visible then return end

    local open = visible_dialogs_on(window.workspace)
    for i = 1, #open do
      hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = open[i] }))
    end
  end, { type = "oneshot", timeout = 1 })
end)
