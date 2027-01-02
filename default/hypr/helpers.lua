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

-- What a theme.toml sets of titlebars and frames, read by default.hypr.workspace-modes.
o.titlebar = {}
o.titlebar_buttons = nil
o.frame = {}

-- Whether a theme's frame shows: with the plugin that draws it, which reloads the
-- config once it is in, and not with gaps turned off, which takes every border away.
function o.frames()
  return hl.plugin.hyprbars and not file_exists(paths.state_home .. "/omarchy/toggles/hypr/window-no-gaps.lua")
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

o.shell_shortcuts = true

-- Reach the shell through its global shortcut when it registers one, so the
-- keypress spawns nothing. Anything else runs the command as before.
local function shell_dispatcher(kind, target, command)
  local name = kind .. "." .. target
  if o.shell_shortcuts and shell_shortcut_registered(name) then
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

-- Hyprland compares modifiers without regard to order or case, so
-- "SUPER + SHIFT + F" and "SHIFT + SUPER + F" are the same chord. It also
-- matches a keysym bind against the symbol a key types without Shift, while the
-- workspace defaults bind the digits by keycode: on French-derived layouts the
-- top row types & é " ' ( at those positions and needs Shift for the digits, so
-- a single spelling of the same key has to be chosen. The keycode is the one
-- that works on every layout Omarchy ships, and the one the defaults already
-- use, so a digit is bound as its keycode and both spellings compare equal.
local function key_keycode(key)
  local code = key:match("^[Cc][Oo][Dd][Ee]:(%d+)$")
  if code then
    return code
  end

  local digit = tonumber(key:match("^([0-9])$") or "")
  if digit then
    -- The digits share the top row, so 1-9 sit on keycodes 10-18 and 0 on 19.
    return tostring(digit == 0 and 19 or 9 + digit)
  end
end

local function canonical_keys(keys)
  local parts = {}
  for raw in (keys .. "+"):gmatch("([^+]*)%+") do
    local part = raw:match("^%s*(.-)%s*$")
    if part ~= "" then
      parts[#parts + 1] = part
    end
  end

  local key = table.remove(parts) or ""
  local code = key_keycode(key)
  for index, modifier in ipairs(parts) do
    parts[index] = modifier:upper()
  end
  table.sort(parts)
  parts[#parts + 1] = code and ("code:" .. code) or key:upper()

  return table.concat(parts, "+")
end

-- The chord as Hyprland should be given it: a digit by the keycode it sits on,
-- so the binding fires on the key printed with that digit whatever the layout
-- types without Shift.
local function bindable_keys(keys)
  local prefix, space, key = keys:match("^(.-)(%s*)([^+]*)$")
  local code = key_keycode(key:match("^%s*(.-)%s*$"))
  if code then
    return prefix .. space .. "code:" .. code
  end

  return keys
end

local function bind_dedup_key(canonical, options)
  -- Internal dedup key: the same keys with a different event type.
  if options and options.release then
    return canonical .. "|r"
  elseif options and options.long_press then
    return canonical .. "|l"
  end

  return canonical
end

-- Keep every action on a chord, including deliberate stacks. Hyprland 0.56.2
-- removes the whole chord even through Keybind:unbind(), so rebuild its other
-- events after an override. tostring is safe for expired handles on that version;
-- is_enabled and unbind are not. Never restore a binding removed by hl.unbind.
local registered = {}

function o.bind(keys, description, dispatcher, options)
  local opts = {}
  for key, value in pairs(options or {}) do
    if key ~= "append" then
      opts[key] = value
    end
  end

  if description then
    opts.description = description
  end

  dispatcher = command_from(dispatcher, description)
  local canonical = canonical_keys(keys)
  local dedup = bind_dedup_key(canonical, options)
  local entries = {}
  local replacing = false
  for _, entry in ipairs(registered[canonical] or {}) do
    if tostring(entry.handle) ~= "HL.Keybind(expired)" then
      entries[#entries + 1] = entry
      if entry.dedup == dedup then
        replacing = true
      end
    end
  end

  if replacing and not (options and options.append) then
    -- Read every handle before the first unbind expires the whole chord.
    for _, entry in ipairs(entries) do
      entry.enabled = entry.handle:is_enabled()
    end
    for _, entry in ipairs(entries) do
      hl.unbind(entry.keys)
    end

    local survivors = {}
    for _, entry in ipairs(entries) do
      if entry.dedup ~= dedup then
        entry.handle = hl.bind(entry.keys, entry.dispatcher, entry.opts)
        if entry.enabled == false then
          entry.handle:set_enabled(false)
        end
        survivors[#survivors + 1] = entry
      end
    end
    entries = survivors
  end

  if type(dispatcher) == "string" then
    dispatcher = hl.dsp.exec_cmd(dispatcher)
  end

  local handle = hl.bind(bindable_keys(keys), dispatcher, opts)
  if handle then
    entries[#entries + 1] = {
      dedup = dedup, keys = bindable_keys(keys), dispatcher = dispatcher, opts = opts, handle = handle,
    }
  end
  registered[canonical] = entries
end

function o.rebind(keys, description, dispatcher, options)
  local canonical = canonical_keys(keys)

  -- Also remove direct hl.bind calls, and every spelling recorded by o.bind.
  hl.unbind(keys)
  hl.unbind(bindable_keys(keys))
  for _, entry in ipairs(registered[canonical] or {}) do
    hl.unbind(entry.keys)
  end
  registered[canonical] = nil

  o.bind(keys, description, dispatcher, options)
end

function o.launch(command)
  return "omarchy-launch-app -- " .. command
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

-- Opt a window in to Omarchy's standard active/inactive transparency. The tag
-- lets Appearance > Windows > Window Opacity turn these windows opaque or glassy.
function o.transparent_window(match, opacity)
  o.window(match, { opacity = opacity or "0.985 0.96", tag = "+transparent-window" })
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
