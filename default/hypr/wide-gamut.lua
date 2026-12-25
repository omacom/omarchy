-- On Apple Silicon, Apple's wide-gamut displays show sRGB oversaturated: the
-- built-in panel, the Pro Display XDR, the Studio Display and the Studio XDR.
-- macOS matches colors to them itself, so the Mac's display controller sends
-- their native gamut unless told otherwise. Have Hyprland map sRGB into the
-- gamut their EDID reports, and on kernels whose display driver exposes
-- Colorspace keep it from signalling a wide gamut (supports_wide_color = -1):
-- Hyprland labels the edid preset BT.2020, but the picture is already in the
-- display's own gamut, and asking for BT.2020 can be rejected by a display or
-- the kernel, leaving the screen black. That also turns off Hyprland's HDR
-- detection on those displays, which Asahi can't drive yet. Other monitors get
-- sRGB, Hyprland's default: they map the signal themselves, and mapping it
-- twice washes the colors out. A desc: rule of the user's that matches an
-- Apple display and another monitor is one rule with one cm, so that monitor
-- gets EDID color too, until a rule for its port or a narrower description
-- says otherwise.
--
-- Display firmware 27 maps sRGB into the built-in panel's gamut itself, as it
-- does under macOS, so there the panel is left on sRGB like any other monitor.
--
-- A workaround for the Asahi display driver: remove it once that handles color.
--
-- Every monitor rule goes through hl.monitor, from the config and from the
-- bin/ commands' hyprctl eval alike, so wrap it. The rule for every monitor
-- ("") can't pick a cm per display, so it's copied for the built-in panel's
-- description and the Apple displays' descriptions, which covers ones plugged
-- in later. Hyprland uses the last matching rule, so rules naming a monitor
-- are replayed after the copies and still win, and they're checked again when
-- a monitor they match is plugged in. A cm chosen in hypr/monitors.lua wins too:
-- the panel's rules name the port and carry no cm, so they take the choice
-- made for that port, for the monitor's description, or for every monitor.

local paths = require("default.hypr.paths")

-- libdisplay-info names Apple's EDID vendor "Apple Computer Inc"; "Apple Inc"
-- covers a display that reports the newer name.
local apple_displays = {
  "Apple Computer Inc ProDisplayXDR",
  "Apple Computer Inc Studio XDR",
  "Apple Computer Inc StudioDisplay",
  "Apple Inc ProDisplayXDR",
  "Apple Inc Studio XDR",
  "Apple Inc StudioDisplay",
}

local function starts_with(text, prefix)
  return text:sub(1, #prefix) == prefix
end

-- The description a desc: rule matches, read as Hyprland reads it: it trims
-- the space after "desc:".
local function desc_prefix(output)
  local prefix = output:match("^desc:%s*(.-)%s*$")
  if prefix ~= nil and prefix ~= "" then
    return prefix
  end
end

-- Whether the display firmware maps sRGB into the built-in panel's gamut. The
-- device tree's dcp alias names the panel's display controller, whose
-- firmware-compat starts with the major version as a big-endian 32-bit number.
-- The driver's fw27_panel_p3_passthrough option turns the mapping off. Only
-- plain file reads: this runs on Hyprland's main thread.
local function read_file(path)
  local file = io.open(path, "rb")
  if not file then
    return ""
  end
  local content = file:read("a") or ""
  file:close()
  return content
end

local function firmware_maps_srgb()
  if read_file("/sys/module/appledrm/parameters/fw27_panel_p3_passthrough"):match("^Y") then
    return false
  end

  local controller = read_file("/proc/device-tree/aliases/dcp"):match("^[^\0]+")
  local version = controller and read_file("/proc/device-tree" .. controller .. "/apple,firmware-compat") or ""
  return #version >= 4 and string.unpack(">I4", version) >= 27
end

local panel_maps_srgb = false

local function wide_gamut(output, description)
  if output:match("^eDP%-") then
    return not panel_maps_srgb
  end

  local desc = desc_prefix(output)
  for _, prefix in ipairs(apple_displays) do
    if starts_with(description, prefix) or (desc and starts_with(desc, prefix)) then
      return true
    end
  end

  return false
end

-- The output a copy goes to, and the one a rule of the user's goes to.
-- Hyprland merges calls for the same output into one rule, so a copy sent to
-- a name a rule of the user's also has, like eDP-1 or a desc: rule for an
-- Apple display, would become part of that rule: a disabled or transform for
-- every monitor would stay on that display after its own rule. So a copy goes
-- to "desc:" and the description, and every desc: rule of the user's goes out
-- with one more space after "desc:": no rule of the user's can then have a
-- copy's name, and each still matches the same displays. This rests on three
-- things Hyprland 0.57.2 does: it trims whitespace around the description it
-- matches (CMonitor::matchesStaticSelector, src/output/Monitor.cpp:1149);
-- hl.monitor merges a call into the rule with exactly its name (hlMonitor in
-- src/config/lua/bindings/LuaBindingsConfigRules.cpp:1098); and
-- CMonitorRuleManager::add erases that rule and appends the new one, so a
-- re-sent rule moves to the end (std::erase_if + emplace_back in
-- src/config/shared/monitor/MonitorRuleManager.cpp:36-38). If it stops
-- trimming, the user's desc: rules stop matching; if it matches names loosely,
-- the merged fields leak again; if it updates a rule in place, the replays
-- below no longer decide which rule wins.
local function copy_output(description)
  return "desc:" .. description
end

local function user_output(output)
  if output:match("^desc:") then
    return "desc: " .. output:sub(6)
  end
  return output
end

-- The built-in panel is copied to by its description, known once it's
-- connected; a panel that arrives later gets its copy then. At startup that's
-- every panel: Hyprland 0.57.2 loads the config before it adds any output
-- (Config::mgr()->init() in CCompositor::initManagers(STAGE_PRIORITY), while
-- outputs wait in pendingOutputs until the end of CCompositor::initServer,
-- src/Compositor.cpp), then CMonitor::onConnect fires monitor.added for each
-- (src/output/Monitor.cpp). On a reload, the panel is already listed.
local function panel_outputs()
  local outputs = {}
  if panel_maps_srgb then
    return outputs
  end
  for _, monitor in ipairs(hl.get_monitors()) do
    if (monitor.name or ""):match("^eDP%-") and (monitor.description or "") ~= "" then
      outputs[#outputs + 1] = copy_output(monitor.description)
    end
  end
  return outputs
end

-- The rule sent for an output. Wide-gamut signalling is turned off only for
-- EDID color the wrapper chose itself, and otherwise put back to Hyprland's
-- default, auto, so it doesn't stay on a merged rule; one chosen in
-- hypr/monitors.lua stays. In Hyprland 0.57.2, -1 forces it off and 0 is auto,
-- the default (CMonitorRule::m_supportsWideColor,
-- src/config/shared/monitor/MonitorRule.hpp).
local function copy(rule, output, cm, edid_default)
  local sent = {}
  for key, value in pairs(rule) do
    sent[key] = value
  end
  sent.output, sent.cm = output, cm
  if rule.supports_wide_color == nil then
    sent.supports_wide_color = edid_default and -1 or 0
  end
  return sent
end

local chosen, named, given, copied = {}, {}, {}, {}
local shared

-- The connected monitors a rule is for: the one on its port, or every one
-- whose description starts with the rule's.
local function monitors_for(output)
  local prefix = desc_prefix(output)
  local found = {}
  for _, monitor in ipairs(hl.get_monitors()) do
    local description = monitor.description or ""
    if monitor.name == output or (prefix and starts_with(description, prefix)) then
      found[#found + 1] = { name = monitor.name or "", description = description }
    end
  end
  return found
end

-- Returns "srgb" rather than nothing for other displays: hl.monitor updates
-- the port's existing rule, so leaving cm out would keep an edid given to the
-- display that was there before. Also returns whether the cm is the Apple
-- displays' default rather than one chosen in hypr/monitors.lua.
--
-- A description rule is one rule in Hyprland, sent with one cm, so one that
-- matches a wide-gamut display and another monitor gives both EDID color. A
-- rule for the other monitor's port or a longer description, loaded after it,
-- wins for that monitor (Hyprland takes the last matching rule,
-- CMonitorRuleManager in src/config/shared/monitor/MonitorRuleManager.cpp),
-- and gets sRGB.
local function cm_for(output)
  if chosen[output] then
    return chosen[output]
  end

  -- A port rule takes the cm chosen for its monitor's description, in
  -- Hyprland's last-rule-wins order. A description rule doesn't borrow one: it
  -- can cover other displays too.
  local matched = monitors_for(output)
  local by_port = not output:match("^desc:")
  for _, monitor in ipairs(by_port and matched or {}) do
    for i = #named, 1, -1 do
      local key = named[i].output
      local cm = chosen[key]
      local prefix = cm and desc_prefix(key)
      if prefix and starts_with(monitor.description, prefix) then
        return cm
      end
    end
  end

  if chosen[""] then
    return chosen[""]
  end

  if wide_gamut(output, "") then
    return "edid", true
  end
  for _, monitor in ipairs(matched) do
    if wide_gamut(monitor.name, monitor.description) then
      return "edid", true
    end
  end
  return "srgb"
end

-- What the wrapper gives a rule without a cm, to tell when that changes.
local function decided(output)
  local cm, edid_default = cm_for(output)
  return edid_default and "default" or cm
end

if o.shell_succeeds(o.shell_quote(paths.omarchy_path .. "/bin/omarchy-hw-aarch64-apple")) then
  local monitor = hl.monitor

  panel_maps_srgb = firmware_maps_srgb()

  local function apply(rule)
    local output = rule.output
    if rule.cm ~= nil then
      chosen[output] = rule.cm
      return monitor(copy(rule, user_output(output), rule.cm, false))
    end
    local cm, edid_default = cm_for(output)
    given[output] = edid_default and "default" or cm
    return monitor(copy(rule, user_output(output), cm, edid_default))
  end

  -- Copies the rules for every monitor, merged as Hyprland merges them.
  local function send_copy(output)
    copied[output] = true
    return monitor(copy(shared, output, shared.cm or "edid", shared.cm == nil))
  end

  hl.monitor = function(rule)
    if type(rule) ~= "table" or type(rule.output) ~= "string" then
      return monitor(rule)
    end

    local output = rule.output
    if output ~= "" then
      -- hl.monitor merges into the output's existing rule, so the replay does
      -- too: an earlier mode survives a later call that sets only the scale.
      local entry = {}
      for i, earlier in ipairs(named) do
        if earlier.output == output then
          entry = table.remove(named, i)
          break
        end
      end
      for key, value in pairs(rule) do
        entry[key] = value
      end
      named[#named + 1] = entry
      return apply(entry)
    end

    shared = shared or {}
    for key, value in pairs(rule) do
      shared[key] = value
    end
    local result = apply(shared)
    for _, output in ipairs(panel_outputs()) do
      send_copy(output)
    end
    for _, prefix in ipairs(apple_displays) do
      send_copy(copy_output(prefix))
    end
    for _, earlier in ipairs(named) do
      apply(earlier)
    end
    return result
  end

  -- A rule loaded before its monitor was plugged in couldn't see which
  -- display it was for, so check again when one arrives. Hyprland moves a
  -- re-sent rule to the end (CMonitorRuleManager::add,
  -- MonitorRuleManager.cpp:36-38), so once one changes, every rule after it is
  -- re-sent too and the order that decides which wins stays the same. A
  -- built-in panel connected after the rules loaded gets its copy first.
  -- Unplugging isn't checked: a port rule is rechecked when the next monitor
  -- arrives on that port, and a desc: rule matching an Apple display and
  -- another monitor keeps EDID color for the other one until a reload or until
  -- a monitor it matches is plugged in.
  hl.on("monitor.added", function(added)
    local name = added and added.name
    local description = added and added.description or ""
    local changed = false
    for _, output in ipairs(shared and panel_outputs() or {}) do
      if not copied[output] then
        send_copy(output)
        changed = true
      end
    end
    for _, rule in ipairs(named) do
      local prefix = desc_prefix(rule.output)
      local matches = rule.output == name or (prefix and starts_with(description, prefix))
      if changed or (matches and rule.cm == nil and decided(rule.output) ~= given[rule.output]) then
        changed = true
        apply(rule)
      end
    end
  end)
end
