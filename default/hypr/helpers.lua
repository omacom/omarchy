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

local function read_file(path)
  local file = io.open(path, "rb")
  if not file then
    return nil
  end
  local content = file:read("*a")
  file:close()
  return content
end

-- Where nested() reads this process's launch environment, status and cgroup.
o.proc = o.proc or "/proc"

local nested

-- The variables this process was started with, from <proc>/self/environ:
-- os.getenv already sees the WAYLAND_DISPLAY Hyprland set for its own socket.
local function launch_environment()
  local environ = read_file(o.proc .. "/self/environ") or ""
  local env = {}
  local start = 1
  while start <= #environ do
    local stop = environ:find("\0", start, true) or (#environ + 1)
    local entry = environ:sub(start, stop - 1)
    local equals = entry:find("=", 1, true)
    if equals then
      env[entry:sub(1, equals - 1)] = entry:sub(equals + 1)
    end
    start = stop + 1
  end
  return env
end

-- This process's pid and its parent's, from <proc>/self/stat. The command name
-- in parentheses may hold spaces or parentheses, so fields count from the last
-- ")".
local function pids()
  local stat = read_file(o.proc .. "/self/stat") or ""
  local pid = stat:match("^(%d+)")
  local ppid = stat:match("^.*%)%s+%S+%s+(%d+)")
  return pid, ppid
end

-- Whether this Hyprland runs inside another compositor rather than as the
-- session's own. A nested instance must not start session services or export
-- its WAYLAND_DISPLAY and DISPLAY to systemd and D-Bus, where they would
-- replace the parent session's and go stale when it exits.
--
-- It is nested when it was started with a WAYLAND_DISPLAY already set, unless
-- it is the session's compositor: the process systemd started for uwsm's
-- wayland-wm@ unit (SYSTEMD_EXEC_PID), or the child of a start-hyprland watchdog
-- that is. Both checks are needed. Every child of the session's compositor
-- shares that unit's cgroup and inherits its SYSTEMD_EXEC_PID, so a Hyprland
-- launched by hl.exec_cmd or a binding is told apart by its pid. A Hyprland
-- started as a service of its own (systemd-run) is that service's main process,
-- so it is told apart by its unit.
function o.nested()
  if nested == nil then
    local env = launch_environment()
    if (env.WAYLAND_DISPLAY or "") == "" then
      nested = false
    else
      local pid, ppid = pids()
      local exec_pid = env.SYSTEMD_EXEC_PID
      local cgroup = read_file(o.proc .. "/self/cgroup") or ""
      local compositor_unit = cgroup:find("/wayland%-wm@[^/\n]*%.service\n") ~= nil
        or cgroup:find("/wayland%-wm@[^/\n]*%.service$") ~= nil
      local main_process = exec_pid ~= nil and pid ~= nil and exec_pid == pid
      local watchdog_child = exec_pid ~= nil and ppid ~= nil and exec_pid == ppid
        and (read_file(o.proc .. "/" .. ppid .. "/comm") or "") == "start-hyprland\n"
      nested = not (compositor_unit and (main_process or watchdog_child))
    end
  end
  return nested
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

function o.bind(keys, description, dispatcher, options)
  local opts = options or {}

  if description then
    opts.description = description
  end

  dispatcher = command_from(dispatcher, description)

  if type(dispatcher) == "string" then
    dispatcher = hl.dsp.exec_cmd(dispatcher)
  end

  hl.bind(keys, dispatcher, opts)
end

function o.rebind(keys, description, dispatcher, options)
  hl.unbind(keys)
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
  -- User start-ups belong to the session, not to a nested Hyprland in it.
  if o.nested() then
    return
  end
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
