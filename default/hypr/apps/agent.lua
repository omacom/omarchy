-- The agent's own browser (omarchy agent browser) keeps every window, popups included, on the agent's hidden
-- workspace, and none of them takes the person's focus.
o.window("^omarchy-browser$", { workspace = "special:agent silent", no_initial_focus = true, focus_on_activate = false })

-- Windows on the agent's workspace keep drawing while it is hidden, so Chromium and Electron take keys there
-- and a screenshot shows them as they are now.
o.window({ workspace = "special:agent" }, { render_unfocused = true })

-- A program an agent's launch hands over to, as libreoffice does to soffice.bin, opens its window past the
-- launch's workspace rule, but inherits the launch's OMARCHY_AGENT_LAUNCH: it goes to the agent's workspace too.
-- Only in the launch's first minute, since the person may later open a file in that same running program.
hl.on("window.open", function(window)
  if window.workspace and window.workspace.name == "special:agent" then
    return
  end
  local file = window.pid and window.pid > 0 and io.open("/proc/" .. tostring(window.pid) .. "/environ", "rb")
  if not file then
    return
  end
  local env = "\0" .. (file:read("*a") or "")
  file:close()
  local launched = tonumber(env:match("%zOMARCHY_AGENT_LAUNCH=(%d+)%z"))
  local age = launched and os.time() - launched
  if age and age >= 0 and age <= 60 then
    hl.dispatch(hl.dsp.window.move({ workspace = "special:agent", follow = false, window = window }))
  end
end)
