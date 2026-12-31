-- The agent's own browser (omarchy agent browser) keeps every window, popups included, on the agent's hidden
-- workspace, and none of them takes the person's focus.
o.window("^omarchy-browser$", { workspace = "special:agent silent", no_initial_focus = true, focus_on_activate = false })

-- Windows on the agent's workspace keep drawing while it is hidden, so Chromium and Electron take keys there
-- and a screenshot shows them as they are now.
o.window({ workspace = "special:agent" }, { render_unfocused = true })

-- What an agent starts opens out of the person's sight, on that agent's hidden workspace, however it was started:
-- by a launch that hands over to another program, as libreoffice does to soffice.bin, or straight from its shell. Only
-- in the program's first minute, since the person may later open a file in that same running program. For a window on
-- the person's screen an agent has launch --foreground, which starts it from here and so without the agent's mark.
if os.getenv("OMARCHY_AGENT_ID") then
  return -- this is an agent's own desktop, where all of it belongs
end

local sessions = { CLAUDE_CODE_SESSION_ID = "claude", CODEX_THREAD_ID = "codex", OPENCODE_SESSION_ID = "opencode", PI_SESSION_ID = "pi" }

local function read(path)
  local file = io.open(path, "rb")
  local text = file and file:read("*a")
  if file then
    file:close()
  end
  return text or ""
end

-- The agent a process belongs to, from its own environment or that of what started it: Chromium wipes its own.
local function agent_of(pid)
  for _ = 1, 6 do
    local env, stat = "\0" .. read("/proc/" .. pid .. "/environ"), read("/proc/" .. pid .. "/stat")
    local launched = tonumber(env:match("%zOMARCHY_AGENT_LAUNCH=(%d+)%z"))
    local agent = env:match("%zOMARCHY_AGENT_SESSION=([^%z]+)%z")
    for variable, name in pairs(sessions) do
      local id = env:match("%z" .. variable .. "=([^%z]+)%z")
      agent = agent or id and (name .. "-" .. id):sub(1, 20)
    end
    if launched or agent then
      return agent and agent:gsub("[^%w-]", ""):sub(1, 28):gsub("^-+", ""):gsub("-+$", "") or "", launched
    end
    pid = stat:match("^.*%) %S+ (%d+)")
    local name = pid and read("/proc/" .. pid .. "/comm") or ""
    if not pid or tonumber(pid) <= 1 or name:find("^Hyprland") or name:find("^systemd") then
      return
    end
  end
end

local function agent_workspace(pid)
  local agent, launched = agent_of(pid)
  if not agent then
    return
  end
  local started = tonumber(read("/proc/" .. pid .. "/stat"):match("^.*%) (.*)"):match("^" .. ("%S+ "):rep(19) .. "(%d+)"))
  local age = launched and os.time() - launched or tonumber(read("/proc/uptime"):match("^%S+")) - started / 100
  if age >= 0 and age <= 60 then
    return "special:agent" .. (agent ~= "" and "-" .. agent or "")
  end
end

-- A popup of an agent's browser, such as a sign-in, belongs with that browser and not on the workspace all agents share.
local function browser_workspace(window)
  for _, other in ipairs(hl.get_windows()) do
    if other.pid == window.pid and other.workspace and other.workspace.name:find("^special:agent%-") then
      return other.workspace.name
    end
  end
end

local focused
hl.on("window.open_early", function()
  focused = hl.get_active_window()
end)
hl.on("window.open", function(window)
  local at = window.workspace and window.workspace.name or ""
  local hidden
  if at == "special:agent" and window.class == "omarchy-browser" then
    hidden = browser_workspace(window)
  elseif not at:find("^special:agent") and window.pid and window.pid > 0 then
    hidden = agent_workspace(tostring(window.pid))
  end
  if hidden then
    hl.dispatch(hl.dsp.window.move({ workspace = hidden, follow = false, window = window }))
    if focused and focused.mapped and not focused.active then
      hl.dispatch(hl.dsp.focus({ window = focused }))
    end
  end
end)
