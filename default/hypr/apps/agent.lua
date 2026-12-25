-- The agent's own browser (omarchy agent browser) keeps every window, popups included, on the agent's hidden
-- workspace, and none of them takes the person's focus.
o.window("^omarchy-browser$", { workspace = "special:agent silent", no_initial_focus = true, focus_on_activate = false })

-- Windows on the agent's workspace keep drawing while it is hidden, so Chromium and Electron take keys there
-- and a screenshot shows them as they are now.
o.window({ workspace = "special:agent" }, { render_unfocused = true })

local function proc_read(pid, name)
  local file = io.open("/proc/" .. tostring(pid) .. "/" .. name, "rb")
  if not file then
    return ""
  end
  local content = file:read("*a") or ""
  file:close()
  return content
end

local function agent_launch_time(pid)
  return tonumber(("\0" .. proc_read(pid, "environ")):match("%zOMARCHY_AGENT_LAUNCH=(%d+)%z"))
end

-- Brave Origin's browser process can drop the launch tag while its wrapper still carries it.
-- Only follow the tag for the first minute, since the person may later open a file in the same app.
hl.on("window.open", function(window)
  if (window.workspace and window.workspace.name == "special:agent") or not window.pid or window.pid <= 0 then
    return
  end

  local launched = agent_launch_time(window.pid)
  if not launched and proc_read(window.pid, "cmdline"):match("^[^%z ]+") == "/opt/brave-origin-bin/brave" then
    local parent = tonumber(proc_read(window.pid, "status"):match("\nPPid:%s+(%d+)"))
    if parent and parent > 1 then
      launched = agent_launch_time(parent)
    end
  end
  local age = launched and os.time() - launched
  if age and age >= 0 and age <= 60 then
    hl.dispatch(hl.dsp.window.move({ workspace = "special:agent", follow = false, window = window }))
  end
end)
