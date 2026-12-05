-- Backends may supply their own desktop integration without editing the
-- user's Hyprland config. Recording bindings remain owned by Omarchy.
-- Not in Tiny: the integration may start a process of its own (Superwhisper's
-- shortcut bridge) for a daemon that Tiny keeps off.
if o.tiny() then
  return
end

local paths = require("default.hypr.paths")
local file = io.open(paths.config_home .. "/omarchy/defaults/dictation", "r")
if not file then
  return
end

local backend = file:read("*l")
file:close()

if not backend or not backend:match("^[a-z0-9][a-z0-9-]*$") or o.cmd_missing("omarchy-dictation-" .. backend) then
  return
end

local integration = paths.config_home .. "/" .. backend .. "/shortcuts.lua"
local file = io.open(integration, "r")
if file then
  file:close()
  -- Closing a popen pipe waits for its process, which Superwhisper's bridge needs to be Hyprland's own child. Pipes stay
  -- open until a reload closes this state, and a process still running 3s later is killed, so it can't freeze Hyprland.
  local popen, pipes, compositor = io.popen, {}, nil
  local function children()
    local file, found = io.open("/proc/thread-self/children", "r"), {}
    if not file then
      print("Can't list Hyprland's children, so a dictation backend's process can freeze it on reload")
      return nil
    end
    for pid in file:read("a"):gmatch("%d+") do
      found[pid] = true
    end
    file:close()
    return found
  end
  -- popen forks on this thread, so its process is the one child that wasn't there before.
  io.popen = function(command, mode)
    if not compositor then
      local stat = io.open("/proc/self/stat", "r")
      compositor = stat:read("n")
      stat:close()
    end
    local before = children()
    local pipe, error = popen(command, mode)
    if pipe and before then
      for pid in pairs(children()) do
        if not before[pid] then
          table.insert(pipes, { pipe = pipe, pid = pid })
        end
      end
    end
    return pipe, error
  end
  local ok, error = pcall(dofile, integration)
  io.popen = popen
  -- Finalizers run newest first, so this arms the killers before anything the integration made can close its pipe.
  package.loaded["default.hypr.dictation-backend.reaper"] = setmetatable({ pipes = pipes }, { __gc = function(reaper)
    for _, entry in ipairs(reaper.pipes) do
      if io.type(entry.pipe) == "file" then
        -- The killer would otherwise inherit Hyprland's end of every pipe, and no process could see its pipe close.
        hl.exec_cmd(string.format([[exec </dev/null >/dev/null 2>&1; for fd in /proc/self/fd/*; do fd=${fd##*/}; [ "$fd" -gt 2 ] && eval "exec $fd>&-"; done; sleep 3; [ "$(ps -o ppid= -p %s)" -eq %d ] && kill -KILL %s]], entry.pid, compositor, entry.pid))
      end
    end
  end })
  if not ok then
    print("Could not load dictation backend " .. backend .. ": " .. tostring(error))
  end
end
