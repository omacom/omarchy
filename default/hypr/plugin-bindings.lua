-- Keybindings declared by enabled shell plugins in their manifest.json.
--
-- PluginRegistry.qml writes enabled plugins' validated bindings to a state file
-- (one tab-separated record per line). Loaded from default/hypr/toggles.lua
-- after both shipped defaults and the user's hypr/bindings.lua, so existing
-- bindings always win on conflict.

local paths = require("default.hypr.paths")

local STATE_FILE = paths.state_home .. "/omarchy/plugin-keybindings.tsv"

local function valid_plugin_id(id)
  return type(id) == "string"
    and id:match("^[A-Za-z0-9][A-Za-z0-9._-]*$") ~= nil
    and not id:find("..", 1, true)
end

local function valid_function_name(name)
  return type(name) == "string" and name:match("^[A-Za-z_][A-Za-z0-9_]*$") ~= nil
end

local function build_command(plugin_id, action, func_name, args_json)
  if action == "toggle" or action == "summon" then
    local cmd = "omarchy-shell -q shell " .. action .. " " .. o.shell_quote(plugin_id)
    if args_json and args_json ~= "" then
      cmd = cmd .. " " .. o.shell_quote(args_json)
    end
    return cmd
  elseif action == "call" then
    if not valid_function_name(func_name) then
      return nil
    end
    local payload = (args_json and args_json ~= "") and args_json or "{}"
    return "omarchy-shell -q shell call "
      .. o.shell_quote(plugin_id) .. " "
      .. o.shell_quote(func_name) .. " "
      .. o.shell_quote(payload)
  end

  return nil
end

local function apply()
  local file = io.open(STATE_FILE, "r")
  if not file then
    return
  end

  for line in file:lines() do
    local plugin_id, keys, label, action, func_name, args_json =
      line:match("^([^\t]+)\t([^\t]+)\t([^\t]+)\t([^\t]+)\t([^\t]*)\t([^\t]*)$")
    if plugin_id and valid_plugin_id(plugin_id) then
      local command = build_command(plugin_id, action, func_name, args_json)
      if command then
        local sig = o.binding_signature(keys, false)
        if o.bound_signatures[sig] then
          io.stderr:write(
            "omarchy-plugin-bindings: skipping conflicting binding "
              .. keys .. " (" .. label .. ") from plugin " .. plugin_id .. "\n"
          )
        else
          o.bind(keys, label, command)
        end
      end
    end
  end

  file:close()
end

apply()
