-- WirePlumber global Camera & Microphone privacy kill policy.
--
-- Mirrors org.freedesktop.impl.portal.PermissionStore entries under table
-- "omarchy-privacy", ids "microphone" and "camera", app "all" ("blocked" or
-- "allowed"), written by omarchy-privacy (and bar privacy indicators).
--
-- While a sensor is blocked:
--   1. Matching hardware source nodes (Audio/Source*, Audio/Duplex* for mic;
--      Video/Source camera nodes for camera), their ports, and their links are
--      hidden (Perm.NONE) from every PipeWire client except PipeWire and
--      WirePlumber themselves.
--   2. Capture stream linking (Stream/Input/Audio, Stream/Input/Video) refuses
--      any target matching a blocked sensor.
--   3. Existing links from blocked source nodes to non-exempt clients are torn
--      down immediately via link:request_destroy() on toggle or link creation.

local cutils = require ("common-utils")
local log = Log.open_topic ("s-client")

local pps = Plugin.find ("portal-permissionstore")
local PRIVACY_TABLE = "omarchy-privacy"
local cache = {}

local function lookup (tbl, id)
  local key = tbl .. "/" .. id
  if cache[key] == nil then
    local perms = nil
    if pps ~= nil then
      local ok, value = pcall (function () return pps:call ("lookup", tbl, id) end)
      if ok then
        perms = value
      end
    end
    cache[key] = perms or {}
  end
  return cache[key]
end

local function blocked (id)
  local values = lookup (PRIVACY_TABLE, id)["all"]
  if values == nil then
    return false
  end
  for _, v in pairs (values) do
    if v == "blocked" then
      return true
    end
  end
  return false
end

local function prop (object, key)
  local ok, value = pcall (function () return object.properties[key] end)
  if ok and value ~= nil then
    return value
  end
  ok, value = pcall (function () return object["global-properties"][key] end)
  if ok then
    return value
  end
  return nil
end

local function is_mic (class)
  return class ~= nil and (class:find ("^Audio/Source") ~= nil or class:find ("^Audio/Duplex") ~= nil)
end

local function is_camera (class, role, api)
  if class ~= "Video/Source" then
    return false
  end
  if role == "Camera" then
    return true
  end
  -- Treat V4L2 and libcamera Video/Source nodes as cameras even if media.role is unset.
  return api == "v4l2" or api == "libcamera"
end

local function device_blocked (class, role, api)
  return (is_mic (class) and blocked ("microphone")) or (is_camera (class, role, api) and blocked ("camera"))
end

-- PipeWire's and WirePlumber's own daemon connections stay exempt so device
-- lifecycle and internal audio routing are never disrupted.
local function exempt (client)
  if client == nil then
    return false
  end
  local props = client.properties
  local binary = props ~= nil and props["application.process.binary"] or nil
  return binary == "pipewire" or binary == "wireplumber"
end

local clients_om = ObjectManager { Interest { type = "client" } }
clients_om:activate ()

local nodes = {}

local function own (client, n)
  if n.client_id ~= nil and n.client_id == tostring (client["bound-id"]) then
    return true
  end
  return n.client_serial ~= nil and n.client_serial == tostring (prop (client, "object.serial"))
end

local function node_info (node)
  local id = tonumber (node["bound-id"])
  local n = id ~= nil and nodes[id] or nil
  if n == nil or n.maker_pending or n.client_id ~= prop (node, "client.id") or
     n.class ~= prop (node, "media.class") then
    local client_id = prop (node, "client.id")
    local maker = tonumber (client_id) ~= nil and
                  clients_om:lookup { Constraint { "bound-id", "=", tonumber (client_id), type = "gobject" } } or nil
    local serial = maker ~= nil and prop (maker, "object.serial") or nil
    n = {
      client_id = client_id ~= nil and tostring (client_id) or nil,
      client_serial = serial ~= nil and tostring (serial) or nil,
      class = prop (node, "media.class"),
      role = prop (node, "media.role"),
      api = prop (node, "device.api"),
    }
    n.maker_pending = client_id ~= nil and maker == nil
    if id ~= nil then
      nodes[id] = n
    end
  end
  return n
end

local function owner (node_props)
  local client_id = tonumber (node_props["client.id"])
  if client_id == nil then
    return nil
  end
  return clients_om:lookup { Constraint { "bound-id", "=", client_id, type = "gobject" } }
end

local function privacy_node_perm (client, n, full)
  if own (client, n) then
    return full
  end
  if device_blocked (n.class, n.role, n.api) then
    return Perm.NONE
  end
  return full
end

local function make_privacy_pm (full)
  local pm = PermissionManager ()
  pm:set_default_permissions (full)
  pm:add_interest_match (
    function (_, client, node)
      return privacy_node_perm (client, node_info (node), full)
    end,
    Interest { type = "node" }
  )
  local function known (client, node_id)
    local n = nodes[tonumber (node_id) or -1]
    if n == nil then
      return full
    end
    return privacy_node_perm (client, n, full)
  end
  pm:add_interest_match (
    function (_, client, port)
      return known (client, prop (port, "node.id"))
    end,
    Interest { type = "port" }
  )
  pm:add_interest_match (
    function (_, client, link)
      if known (client, prop (link, "link.output.node")) == Perm.NONE or
         known (client, prop (link, "link.input.node")) == Perm.NONE then
        return Perm.NONE
      end
      return full
    end,
    Interest { type = "link" }
  )
  return pm
end

local privacy_pm = make_privacy_pm (Perm.ALL)
local privacy_restricted_pm = make_privacy_pm (Perm.RX)

SimpleEventHook {
  name = "client/find-omarchy-privacy-access",
  after = { "client/find-config-access", "client/find-flatpak-access",
            "client/find-portal-access", "client/find-snap-access" },
  before = { "client/find-default-access", "client/apply-access" },
  interests = {
    EventInterest {
      Constraint { "event.type", "=", "select-access" },
    },
  },
  execute = function (event)
    local client = event:get_subject ()
    if event:get_data ("permission-manager") ~= nil or event:get_data ("default-permissions") ~= nil then
      return
    end
    if exempt (client) then
      return
    end
    local access = cutils.get_client_access (client.properties)
    if event:get_data ("effective-access") == nil and access ~= nil then
      event:set_data ("effective-access", access)
    end
    event:set_data ("permission-manager", access == "restricted" and privacy_restricted_pm or privacy_pm)
  end
}:register ()

local function privacy_target_refused (si, target)
  local class = si.properties["media.class"]
  if class == nil or (class:find ("^Stream/Input/Audio") == nil and class:find ("^Stream/Input/Video") == nil) then
    return false
  end
  local tprops = target.properties
  if not device_blocked (tprops["media.class"], tprops["media.role"], tprops["device.api"]) then
    return false
  end
  local client = owner (si.properties)
  return client == nil or not exempt (client)
end

SimpleEventHook {
  name = "linking/omarchy-privacy-target",
  after = { "linking/find-defined-target", "linking/find-filter-target", "linking/find-audio-group-target",
            "linking/find-media-role-target", "linking/find-media-role-sink-target",
            "linking/find-default-target", "linking/find-best-target", "linking/get-filter-from-target" },
  before = { "linking/prepare-link", "linking/link-target" },
  interests = {
    EventInterest {
      Constraint { "event.type", "=", "select-target" },
    },
  },
  execute = function (event)
    local target = event:get_data ("target")
    if target == nil then
      return
    end
    local ok, refused = pcall (privacy_target_refused, event:get_subject (), target)
    if ok and refused then
      log:info (event:get_subject (), "omarchy-privacy: sensor is blocked, capture stream not linked")
      event:set_data ("target", nil)
    end
  end
}:register ()

local nodes_om = ObjectManager { Interest { type = "node" } }
nodes_om:connect ("object-removed", function (_, node)
  local id = tonumber (node["bound-id"])
  if id ~= nil then
    nodes[id] = nil
  end
end)
nodes_om:activate ()
local links_om = ObjectManager { Interest { type = "link" } }

local function unlink_if_blocked (link)
  local ok, err = pcall (function ()
    local from = nodes_om:lookup {
      Constraint { "bound-id", "=", tonumber (prop (link, "link.output.node")) or -1, type = "gobject" }
    }
    local to = nodes_om:lookup {
      Constraint { "bound-id", "=", tonumber (prop (link, "link.input.node")) or -1, type = "gobject" }
    }
    if from == nil or to == nil then
      return
    end
    if not device_blocked (prop (from, "media.class"), prop (from, "media.role"), prop (from, "device.api")) then
      return
    end
    local client = owner (to.properties)
    if client ~= nil and exempt (client) then
      return
    end
    log:notice (link, "omarchy-privacy: " .. tostring (prop (from, "node.name")) ..
                " is blocked, unlinked from " .. tostring (prop (to, "node.name")))
    link:request_destroy ()
  end)
  if not ok then
    log:warning ("omarchy-privacy: " .. tostring (err))
  end
end

local function unlink_blocked ()
  for link in links_om:iterate () do
    unlink_if_blocked (link)
  end
end

links_om:connect ("object-added", function (_, link)
  if blocked ("microphone") or blocked ("camera") then
    unlink_if_blocked (link)
  end
end)
links_om:activate ()

if pps ~= nil then
  pps:connect ("changed", function (_, tbl, id, deleted, permissions)
    if tbl == PRIVACY_TABLE and (id == "microphone" or id == "camera") then
      cache[tbl .. "/" .. id] = (not deleted and permissions) or {}
      log:notice ("omarchy-privacy: " .. id .. (blocked (id) and " blocked" or " allowed"))
      privacy_pm:update_permissions ()
      privacy_restricted_pm:update_permissions ()
      unlink_blocked ()
      local source = Plugin.find ("standard-event-source")
      if source ~= nil then
        source:call ("schedule-rescan", "linking")
      end
    end
  end)
else
  log:warning ("omarchy-privacy: portal-permissionstore plugin unavailable; privacy kill switches inactive in WirePlumber")
end

return {
  PRIVACY_TABLE = PRIVACY_TABLE,
  blocked = blocked,
  is_mic = is_mic,
  is_camera = is_camera,
  device_blocked = device_blocked,
  exempt = exempt,
  privacy_node_perm = privacy_node_perm,
  privacy_target_refused = privacy_target_refused,
  unlink_blocked = unlink_blocked,
  privacy_pm = privacy_pm,
  privacy_restricted_pm = privacy_restricted_pm,
}
