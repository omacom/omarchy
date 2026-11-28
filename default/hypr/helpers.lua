-- Shared helpers for Hyprland Lua configuration.

local paths = require("default.hypr.paths")

o = o or {}

local function shell_quote(value)
  return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

o.shell_quote = shell_quote

-- Chromium-based browsers. Rule classes match the whole name, so their web apps
-- (chrome-<host>_<path>-<profile>) aren't included.
o.chromium_browsers = "((google-)?[cC]hrom(e|ium)|[bB]rave-(browser|origin)|[mM]icrosoft-edge|Vivaldi-stable|helium)"

-- Apps that draw their own header with a close button: those browsers.
-- Floating workspaces give them no titlebar, except a browser set to use the
-- system title bar, which then has no frame of its own. Web apps keep theirs,
-- having no tab strip to drag the window by. GTK apps with a header bar are not
-- here: Omarchy's empty GTK button layout leaves them no close button, so they
-- take the titlebar like any other window.
--
-- Their maximize requests stay suppressed: Hyprland reports every app as
-- maximized and takes any maximize request as a toggle, so Chrome's request to
-- return to "maximized" after leaving fullscreen would maximize a normal window.
o.self_framed_apps = o.chromium_browsers

local function file_exists(path)
  local file = io.open(path, "r")
  if file then
    file:close()
    return true
  end

  return false
end

-- Hyprland reaps its own children, so os.execute() can't retrieve an exit status
-- from inside the compositor. Read a marker off stdout instead.
function o.shell_succeeds(command)
  -- Subshell, so the redirection covers every command rather than binding to
  -- the last one and letting an earlier one write its own OK into the pipe.
  local pipe = io.popen("( " .. command .. " ) >/dev/null 2>&1 && echo OK")
  if not pipe then
    return false
  end

  local output = pipe:read("*a") or ""
  pipe:close()

  return output:find("OK", 1, true) ~= nil
end

function o.cmd_present(command)
  if command:find("/", 1, true) then
    return file_exists(command)
  end

  local path = os.getenv("PATH") or "/usr/local/bin:/usr/bin"
  for directory in (path .. ":"):gmatch("([^:]*):") do
    if file_exists((directory ~= "" and directory or ".") .. "/" .. command) then
      return true
    end
  end

  return false
end

function o.cmd_missing(command)
  return not o.cmd_present(command)
end

-- The global shortcuts the shell registers, read from the same list it reads.
local shell_shortcuts = nil

local function shell_shortcut_registered(name)
  if not shell_shortcuts then
    shell_shortcuts = {}
    local file = io.open(paths.omarchy_path .. "/default/omarchy/shortcuts", "r")
    if file then
      for line in file:lines() do
        local kind, target = line:match("^(%a+)%s+(%S+)%s*$")
        if kind then
          shell_shortcuts[kind .. "." .. target] = true
        end
      end
      file:close()
    end
  end

  return shell_shortcuts[name] == true
end

-- Reach the shell through its global shortcut when it registers one, so the
-- keypress spawns nothing. Anything else runs the command as before.
local function shell_dispatcher(kind, target, command)
  local name = kind .. "." .. target
  if shell_shortcut_registered(name) then
    return hl.dsp.global("omarchy:" .. name)
  end

  return command
end

local function command_from(value, description)
  if type(value) ~= "table" then
    return value
  end

  if value.omarchy then
    return "omarchy-launch-" .. value.omarchy
  elseif value.menu then
    return shell_dispatcher("menu", value.menu, "omarchy-menu toggle " .. shell_quote(value.menu))
  elseif value.panel then
    return shell_dispatcher("panel", value.panel, "omarchy-shell shell toggle " .. shell_quote(value.panel))
  elseif value.audio then
    return shell_dispatcher("audio", value.audio, "omarchy-audio-output-volume " .. shell_quote(value.audio))
  elseif value.brightness then
    local step = value.brightness == "raise" and "+5%" or "5%-"
    return shell_dispatcher("brightness", value.brightness, "omarchy-brightness-display " .. step)
  elseif value.ipc then
    local target, method = value.ipc:match("^(.+)%.([^.]+)$")
    return shell_dispatcher("ipc", value.ipc, "omarchy-shell " .. shell_quote(target) .. " " .. shell_quote(method))
  elseif value.panel_at then
    local section, index = value.panel_at:match("^([^:]+):(.+)$")
    return shell_dispatcher("panelAt", value.panel_at, "omarchy-shell -q shell togglePanelAt " .. shell_quote(section or "right") .. " " .. shell_quote(index or value.panel_at))
  elseif value.focus and value.launch then
    return o.launch_sole(value.focus, value.launch)
  elseif value.launch then
    return o.launch(value.launch)
  elseif value.webapp then
    if value.focus then
      return o.launch_webapp_sole(description, value.webapp)
    else
      return o.launch_webapp(value.webapp)
    end
  elseif value.tui then
    if value.focus then
      return "omarchy-launch-or-focus-tui " .. shell_quote(value.tui)
    else
      return "omarchy-launch-tui " .. shell_quote(value.tui)
    end
  end

  return value
end

function o.preinstalled_bindings_enabled()
  if _G.omarchy_preinstalled_bindings ~= nil then
    return _G.omarchy_preinstalled_bindings == true
  end

  return not file_exists((os.getenv("HOME") or "") .. "/.local/state/omarchy/preinstalls-removed")
end

-- The region this machine was installed for (docs/regions.md).
function o.region()
  local path = os.getenv("OMARCHY_REGION_FILE")
  if not path or path == "" then
    path = "/etc/omarchy/region"
  end

  local file = io.open(path, "r")
  if not file then
    return "global"
  end

  local region = file:read("*l")
  file:close()

  if not region or region == "" then
    return "global"
  end

  return region
end

-- X11 keycodes are evdev codes plus 8. Only the rows Omarchy binds by code
-- need naming so a personal keysym bind on a plain US layout replaces the
-- matching default keycode. Non-US layouts put different symbols on those
-- physical keys (e.g. German puts minus on code:61, not code:20), so keycode
-- aliases only apply when plain US leads.
local keycode_keysyms = {
  [10] = "1", [11] = "2", [12] = "3", [13] = "4", [14] = "5",
  [15] = "6", [16] = "7", [17] = "8", [18] = "9", [19] = "0",
  [20] = "MINUS", [21] = "EQUAL",
  [34] = "BRACKETLEFT", [35] = "BRACKETRIGHT",
  [47] = "SEMICOLON", [48] = "APOSTROPHE", [49] = "GRAVE", [51] = "BACKSLASH",
  [59] = "COMMA", [60] = "PERIOD", [61] = "SLASH",
}

local function binding_signature(keys, resolve_us_keycodes)
  local parts = {}
  for raw in (keys .. "+"):gmatch("([^+]*)%+") do
    local part = raw:match("^%s*(.-)%s*$")
    if part ~= "" then
      table.insert(parts, part)
    end
  end

  local key = table.remove(parts) or ""
  if resolve_us_keycodes then
    local code = tonumber(key:match("^[Cc][Oo][Dd][Ee]:(%d+)$") or "")
    if code and keycode_keysyms[code] then
      key = keycode_keysyms[code]
    end
  end

  for index, modifier in ipairs(parts) do
    parts[index] = modifier:upper()
  end
  table.sort(parts)
  table.insert(parts, key:upper())

  return table.concat(parts, "+")
end

local function is_plain_us_layout()
  local layout = hl.get_config and hl.get_config("input.kb_layout")
  local variant = hl.get_config and hl.get_config("input.kb_variant")

  if type(layout) ~= "string" or layout == "" then
    local selected = require("default.hypr.keyboard").selected()
    layout = selected.XKBLAYOUT or "us"
    variant = selected.XKBVARIANT or ""
  end

  local first_layout = layout:match("^%s*([^,%s]*)") or "us"
  local first_variant = (type(variant) == "string" and variant or ""):match("^%s*([^,%s]*)") or ""
  return (first_layout == "" or first_layout == "us") and first_variant == ""
end

-- Chords bound while loading Omarchy's defaults. The first personal o.bind on
-- the same chord unbinds the default so a new Omarchy default never stacks
-- under a user's existing binding, while personal binds can still stack.
local default_bindings = {}
local default_keycode_bindings = {}
local recording_defaults = false

function o.with_default_bindings(fn)
  local previous = recording_defaults
  recording_defaults = true
  local ok, err = pcall(fn)
  recording_defaults = previous
  if not ok then
    error(err, 0)
  end
end

local function remove_default_key(table_by_sig, signature, default_keys)
  local entries = table_by_sig[signature]
  if not entries then
    return
  end

  entries[default_keys] = nil
  if next(entries) == nil then
    table_by_sig[signature] = nil
  end
end

local function clear_default_binding(keys)
  local exact_sig = binding_signature(keys, false)
  local matched = {}

  local function collect(entries)
    if not entries then
      return
    end
    for default_keys in pairs(entries) do
      matched[default_keys] = true
    end
  end

  collect(default_bindings[exact_sig])
  if is_plain_us_layout() then
    local us_sig = binding_signature(keys, true)
    collect(default_bindings[us_sig])
    collect(default_keycode_bindings[us_sig])
  end

  if next(matched) == nil then
    return nil
  end

  for default_keys in pairs(matched) do
    remove_default_key(default_bindings, binding_signature(default_keys, false), default_keys)
    remove_default_key(default_keycode_bindings, binding_signature(default_keys, true), default_keys)
    if hl.unbind then
      hl.unbind(default_keys)
    end
  end

  return matched
end

function o.bind(keys, description, dispatcher, options)
  local opts = options or {}

  if description then
    opts.description = description
  end

  dispatcher = command_from(dispatcher, description)

  if type(dispatcher) == "string" then
    dispatcher = hl.dsp.exec_cmd(dispatcher)
  end

  if recording_defaults then
    local exact_sig = binding_signature(keys, false)
    default_bindings[exact_sig] = default_bindings[exact_sig] or {}
    default_bindings[exact_sig][keys] = true

    local us_sig = binding_signature(keys, true)
    if us_sig ~= exact_sig then
      default_keycode_bindings[us_sig] = default_keycode_bindings[us_sig] or {}
      default_keycode_bindings[us_sig][keys] = true
    end
  else
    clear_default_binding(keys)
  end

  hl.bind(keys, dispatcher, opts)
end

function o.rebind(keys, description, dispatcher, options)
  local unbound = clear_default_binding(keys)
  if not unbound or not unbound[keys] then
    hl.unbind(keys)
  end
  o.bind(keys, description, dispatcher, options)
end

function o.launch(command)
  return "uwsm-app -- " .. command
end

-- The command each function bind stands for, so the keybindings menu can still
-- run a bind that Hyprland only reports as Lua.
o.bind_commands = {}

-- The Lua expression each function bind stands for, for binds with no command
-- to run instead. The menu dispatches it as `hyprctl dispatch <expression>`.
o.bind_expressions = {}

-- Hand the launcher the focused window's pid, which it would otherwise ask
-- Hyprland for, to open the new terminal in that terminal's directory.
function o.launch_terminal()
  local function launch()
    local window = hl.get_active_window()
    if window and window.pid then
      hl.exec_cmd("omarchy-launch-terminal --pid=" .. window.pid)
    else
      hl.exec_cmd("omarchy-launch-terminal")
    end
  end

  o.bind_commands[launch] = "omarchy-launch-terminal"
  return launch
end

function o.exec_on_start(command)
  hl.on("hyprland.start", function()
    hl.exec_cmd(command)
  end)
end

function o.launch_on_start(command)
  o.exec_on_start(o.launch(command))
end

function o.launch_webapp(url)
  return "omarchy-launch-webapp " .. shell_quote(url)
end

function o.launch_webapp_sole(name, url)
  return "omarchy-launch-or-focus-webapp " .. shell_quote(name) .. " " .. shell_quote(url)
end

function o.launch_sole(match, command)
  return "omarchy-launch-or-focus " .. shell_quote(match) .. " " .. shell_quote(o.launch(command))
end

function o.bind_toggle(keys, description, toggle, options)
  o.bind(keys, description, "omarchy-toggle-" .. toggle, options)
end

-- Hyprland starts a fresh Lua state on every reload, so a hold binding would
-- forget a press made before the reload and skip its release: a chord with the
-- hold key that reloads the config, like Super + Ctrl + Right Alt + Delete for
-- mirroring, left dictation recording until its time limit. A file in this
-- Hyprland instance's runtime directory marks the hold, and the reload ends it.
local function hold_marker(keys)
  local runtime = os.getenv("XDG_RUNTIME_DIR")
  local signature = os.getenv("HYPRLAND_INSTANCE_SIGNATURE")
  if not runtime or runtime == "" or not signature or signature == "" then
    return nil
  end

  return runtime .. "/hypr/" .. signature .. "/omarchy-held-" .. keys:gsub("[^%w]", "_")
end

-- Bind one action to a key's press and another to its release, as for
-- push-to-talk. Hyprland skips a plain release bind once another key or mouse
-- button is released during the hold, or once the modifiers have changed, so
-- typing while holding the key would never run the release. The release half
-- here is transparent and ignores modifiers, and runs only after its own press
-- did, so letting go of the key without the rest of the chord does nothing. It
-- is also non-consuming: a release bind that ignores modifiers would otherwise
-- take the key from apps whenever it is pressed with other modifiers, such as
-- Shift+F9, or without them, such as a plain x for SUPER + X.
function o.bind_hold(keys, press_description, press, release_description, release, options)
  local held = false
  local marker = hold_marker(keys)
  press, release = command_from(press, press_description), command_from(release, release_description)

  local function run(dispatcher)
    if type(dispatcher) == "string" then
      hl.exec_cmd(dispatcher)
    elseif type(dispatcher) == "function" then
      dispatcher()
    else
      hl.dispatch(dispatcher)
    end
  end

  if marker and os.remove(marker) then
    run(release)
  end

  local function on_press()
    held = true
    if marker then
      local file = io.open(marker, "w")
      if file then
        file:close()
      end
    end
    run(press)
  end

  local function on_release()
    if held then
      held = false
      if marker then
        os.remove(marker)
      end
      run(release)
    end
  end

  if type(press) == "string" then
    o.bind_commands[on_press] = press
  end
  if type(release) == "string" then
    o.bind_commands[on_release] = release
  end

  local press_options, release_options = {}, {}
  for key, value in pairs(options or {}) do
    press_options[key], release_options[key] = value, value
  end
  -- Options that change when the press half fires would break the release half.
  for _, key in ipairs({ "repeating", "long_press", "click", "drag" }) do
    release_options[key] = nil
  end
  release_options.release, release_options.transparent = true, true
  release_options.ignore_mods, release_options.non_consuming = true, true

  o.bind(keys, press_description, on_press, press_options)
  o.bind(keys, release_description, on_release, release_options)
end

function o.notify(message)
  return "omarchy-notification-send -u low " .. shell_quote(message)
end

-- Whether this session gets default/hypr/software-rendering.lua's lighter look:
-- it renders on the CPU (llvmpipe or softpipe), as
-- omarchy-hyprland-software-rendering marks it once Hyprland is up, and the user
-- hasn't turned animations back on there with omarchy-toggle-animations.
function o.software_rendering_defaults()
  local runtime = os.getenv("XDG_RUNTIME_DIR")
  local signature = os.getenv("HYPRLAND_INSTANCE_SIGNATURE")
  if not runtime or runtime == "" or not signature or signature == "" then
    return false
  end

  return file_exists(runtime .. "/hypr/" .. signature .. "/omarchy-software-rendering")
    and not file_exists(paths.home .. "/.local/state/omarchy/toggles/animations-without-gpu")
end

-- What makes apps float on their own account, so a floating workspace can
-- leave their floating to them: the class and title patterns of rules that
-- float them, the tags rules float, and the patterns of rules that tag them.
o.floating_apps = { class = {}, title = {}, tags = {}, tagged = {} }
-- Helpers reload before workspace modes, so discard the previous config's hook.
o.floating_apps_changed = nil

function o.window(match, rules)
  local floating_changed = false
  rules.match = rules.match or {}

  if type(match) == "string" then
    rules.match.class = match
  else
    for key, value in pairs(match) do
      rules.match[key] = value
    end
  end

  if rules.float == true then
    -- Only a rule floating a tag alone floats everything with that tag; one
    -- that also names a class or title floats just those, recorded below.
    if type(rules.match.tag) == "string" and rules.match.class == nil and rules.match.title == nil then
      o.floating_apps.tags[rules.match.tag] = true
      floating_changed = true
    end
    for _, key in ipairs({ "class", "title" }) do
      if type(rules.match[key]) == "string" then
        table.insert(o.floating_apps[key], rules.match[key])
        floating_changed = true
      end
    end
  end

  if type(rules.tag) == "string" and rules.tag:sub(1, 1) == "+" then
    local tag = rules.tag:sub(2)
    o.floating_apps.tagged[tag] = o.floating_apps.tagged[tag] or {}
    for _, key in ipairs({ "class", "title" }) do
      if type(rules.match[key]) == "string" then
        table.insert(o.floating_apps.tagged[tag], { key = key, pattern = rules.match[key] })
        floating_changed = true
      end
    end
  end

  hl.window_rule(rules)
  if floating_changed and o.floating_apps_changed then
    o.floating_apps_changed()
  end
end

o.transparent_opacity = "0.985 0.96"

-- Opt a window in to Omarchy's standard active/inactive transparency. The tag
-- lets Appearance > Windows > Window Opacity turn these windows opaque or glassy.
function o.transparent_window(match, opacity)
  o.window(match, { opacity = opacity or o.transparent_opacity, tag = "+transparent-window" })
end

-- Dynamic tags carry their name; rule-applied tags carry a trailing "*".
function o.has_tag(window, name)
  for _, tag in ipairs(window.tags or {}) do
    if tag == name or tag == name .. "*" then
      return true
    end
  end
  return false
end
