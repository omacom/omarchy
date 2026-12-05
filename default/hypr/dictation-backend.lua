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
  local popen, pipes = io.popen, {}
  io.popen = function(command, mode)
    local pidfile = os.tmpname()
    local pipe, error = popen("echo $$ > " .. pidfile .. "; exec sh -c '" .. command:gsub("'", [['\'']]) .. "'", mode)
    if pipe then
      table.insert(pipes, { pipe = pipe, pidfile = pidfile })
    else
      os.remove(pidfile)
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
        os.execute(string.format([[{ for fd in /proc/self/fd/*; do fd=${fd##*/}; [ "$fd" -gt 2 ] && eval "exec $fd>&-"; done; sleep 3; pid=$(cat %s); rm -f %s; [ "$(ps -o ppid= -p "$pid")" -eq "$PPID" ] && kill -KILL "$pid"; } </dev/null >/dev/null 2>&1 &]], entry.pidfile, entry.pidfile))
      else
        os.remove(entry.pidfile)
      end
    end
  end })
  if not ok then
    print("Could not load dictation backend " .. backend .. ": " .. tostring(error))
  end
end
