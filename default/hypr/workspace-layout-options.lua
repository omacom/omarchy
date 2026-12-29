-- Workspace layouts enabled by the session's OMARCHY_WORKSPACE_LAYOUTS.

local M = { enabled = {} }
local all = { "dwindle", "floating", "scrolling" }
local allowed = {}
local configured = os.getenv("OMARCHY_WORKSPACE_LAYOUTS")

if not configured or configured == "" then
  configured = table.concat(all, ",")
end

for raw in configured:gmatch("[^,]+") do
  local layout = raw:match("^%s*(.-)%s*$"):lower()
  if (layout == "dwindle" or layout == "floating" or layout == "scrolling") and not allowed[layout] then
    allowed[layout] = true
    table.insert(M.enabled, layout)
  end
end

if #M.enabled == 0 then
  for _, layout in ipairs(all) do
    allowed[layout] = true
    table.insert(M.enabled, layout)
  end
end

M.restricted = #M.enabled < #all

function M.includes(layout)
  return allowed[layout] == true
end

function M.first()
  return M.enabled[1] or "dwindle"
end

return M
