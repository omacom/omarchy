-- Workspace modes for omarchy-hyprland-workspace-layout-toggle.
--
-- Hyprland has dwindle and scrolling as tiled layouts, but nothing that floats a
-- whole workspace: it reports a workspace's `tiledLayout` and takes an unknown
-- layout name in silence, falling back to dwindle. So floating is applied to the
-- windows themselves.
--
-- Ending the mode has to tile the windows the mode floated and only those, so
-- each one is tagged. The tag lives on the window: it dies with it, follows it
-- between workspaces, and survives the config reload that a monitor being
-- plugged in performs, none of which a table on this side would do.
--
-- Every window on a floating workspace also carries a second tag, whether the
-- mode floated it or it was floating already. Shadows and full opacity follow
-- that tag, so a window carried out to a tiled workspace loses them.
--
-- Titlebars are not tied to the mode: every floating window gets one, on any
-- workspace, so a dialog or a window floated with Super + T can be dragged by
-- it too.
--
-- A window maximized on a floating workspace carries a third tag. Hyprland
-- gives a workspace a single maximized window, so maximizing a second one, or
-- bringing back from the dock one that was minimized maximized, quietly gives
-- the first its own size back. The tag remembers that it was maximized, so it
-- is maximized again when it is brought forward, as it would be on Windows.

require("default.hypr.helpers")
local paths = require("default.hypr.paths")

local FLOATED_TAG = "omarchy-mode-floated"
local WORKSPACE_TAG = "omarchy-floating-workspace"
local OPENED_TAG = "omarchy-mode-opened"
local MAXIMIZED_TAG = "omarchy-maximized"
local OPEN_RULE = "omarchy-floating-open-"
local LAST_WORKSPACE = 2147483647
local TITLEBARS = "/usr/lib/omarchy-hyprland-titlebars/titlebars.so"
local TITLEBAR_TAG = "omarchy-titlebar"
local TITLEBAR_HEIGHT = 30
local CASCADE_STEP = 36
local CASCADE_SLOTS = 4
local IN_PLACE_INSET = 10
local LONE_SHARE = 0.8

local M = {}

local modes = {}
local default_mode = nil
local watching = false
-- Set up once per config load, on the first floating workspace.
local floating_ready = false
local set_up_floating
local cascade = 0
local open_rules = 0

local function set_floating(window, floating)
  hl.dispatch(hl.dsp.window.float({ action = floating and "on" or "off", window = window }))
end

local function set_claimed(window, claimed)
  hl.dispatch(hl.dsp.window.tag({ tag = (claimed and "+" or "-") .. FLOATED_TAG, window = window }))
end

local function set_on_floating_workspace(window, on)
  hl.dispatch(hl.dsp.window.tag({ tag = (on and "+" or "-") .. WORKSPACE_TAG, window = window }))
end

local function set_maximized(window, maximized)
  hl.dispatch(hl.dsp.window.tag({ tag = (maximized and "+" or "-") .. MAXIMIZED_TAG, window = window }))
end

local function has_tag(window, tag)
  for _, held in ipairs(window.tags or {}) do
    if held == tag then
      return true
    end
  end

  return false
end

local function claimed()
  local addresses = {}

  for _, window in ipairs(hl.get_windows({ tag = FLOATED_TAG })) do
    addresses[window.address] = true
  end

  return addresses
end

-- Special workspaces, such as the scratchpad, and named ones, which report a
-- negative id, keep whatever state a window arrived with.
local function floating_workspace(id)
  id = tonumber(id)

  if not id or id < 1 then
    return false
  end

  local mode = modes[tostring(id)]
  if mode then
    return mode == "floating"
  end

  return default_mode == "floating"
end

local function anything_floats()
  if default_mode == "floating" then
    return true
  end

  for _, mode in pairs(modes) do
    if mode == "floating" then
      return true
    end
  end

  return false
end

-- How far a cascaded window sits from the centre of its monitor, each one a
-- step down and to the right of the last. A step clears the titlebar of the
-- window beneath. The cascade starts at the centre and only goes down: a step
-- up would lift the titlebar under the bar on a short screen.
local function cascade_offset()
  return cascade * CASCADE_STEP
end

-- The part of a monitor windows have to themselves, in the layout's own
-- coordinates. Round like Hyprland so tiles at a fractionally scaled edge
-- still fit inside it.
local function usable_area(monitor)
  local width = math.floor(monitor.width / monitor.scale + 0.5)
  local height = math.floor(monitor.height / monitor.scale + 0.5)

  if (monitor.transform or 0) % 2 == 1 then
    width, height = height, width
  end

  local reserved = monitor.reserved or {}
  return {
    x = (monitor.x or 0) + (reserved.left or 0),
    y = (monitor.y or 0) + (reserved.top or 0),
    width = width - (reserved.left or 0) - (reserved.right or 0),
    height = height - (reserved.top or 0) - (reserved.bottom or 0),
  }
end

-- A workspace floated with windows on it keeps its arrangement: each window
-- comes loose where it was tiled, drawn in a little and lowered to make room
-- for its titlebar, so nothing lands on top of anything else.
--
-- That only holds for a window sharing the screen. One that had nearly all of
-- it -- alone, as a full column, or just carried in to a workspace where
-- nothing else is tiled -- and one not wholly in view take a comfortable size
-- in the middle instead, stepped from the last so they do not stack exactly on
-- each other.
local function place(window, spot)
  local monitor = window.monitor
  if not monitor or not monitor.width then
    return
  end

  local area = usable_area(monitor)
  local in_view = spot.x >= area.x and spot.x + spot.width <= area.x + area.width
    and spot.y >= area.y and spot.y + spot.height <= area.y + area.height
  local fills = spot.width > area.width * LONE_SHARE and spot.height > area.height * LONE_SHARE

  if in_view and not fills then
    local titlebar = hl.plugin and hl.plugin.hyprbars and TITLEBAR_HEIGHT or 0
    hl.dispatch(hl.dsp.window.resize({
      x = spot.width - IN_PLACE_INSET * 2,
      y = spot.height - IN_PLACE_INSET * 2 - titlebar,
      relative = false,
      window = window,
    }))
    hl.dispatch(hl.dsp.window.move({
      x = spot.x + IN_PLACE_INSET,
      y = spot.y + IN_PLACE_INSET + titlebar,
      relative = false,
      window = window,
    }))
    return
  end

  hl.dispatch(hl.dsp.window.resize({
    x = math.min(1100, math.floor(area.width * 0.64)),
    y = math.min(760, math.floor(area.height * 0.68)),
    relative = false,
    window = window,
  }))
  hl.dispatch(hl.dsp.window.center({ window = window }))

  local step = cascade_offset()
  hl.dispatch(hl.dsp.window.move({ x = step, y = step, relative = true, window = window }))
  cascade = (cascade + 1) % CASCADE_SLOTS
end

-- A window already floating on its own account -- an app with a float rule of
-- its own, a dialog, one popped out with SUPER + T -- is left unclaimed, so it
-- is still floating when the mode ends. A fullscreen window is left as it is.
--
-- Every tiled window is claimed before any of them is floated: floating one
-- member of a group floats the rest, and a single pass would then find those
-- already floating and leave them to be stranded when the mode ends. Each
-- one's tiled spot is read then too, as the rest of the workspace is laid out
-- again each time a window leaves it.
local function float_for_mode(windows)
  local claiming = {}

  for _, window in ipairs(windows) do
    set_on_floating_workspace(window, true)

    if (window.fullscreen or 0) == 1 and not has_tag(window, MAXIMIZED_TAG) then
      set_maximized(window, true)
    end

    if not window.floating and (window.fullscreen or 0) == 0 then
      set_claimed(window, true)
      table.insert(claiming, {
        window = window,
        spot = { x = window.at.x, y = window.at.y, width = window.size.x, height = window.size.y },
      })
    end
  end

  for _, claim in ipairs(claiming) do
    set_floating(claim.window, true)
    place(claim.window, claim.spot)
  end
end

-- A pinned window is one the user asked to keep above everything, and tiling it
-- would unpin it as well, so the mode leaves it be.
local function tile_for_mode(window, mine)
  set_on_floating_workspace(window, false)

  if has_tag(window, MAXIMIZED_TAG) then
    set_maximized(window, false)
  end

  if not mine[window.address] or window.pinned then
    return
  end

  set_claimed(window, false)
  set_floating(window, false)
end

-- The floating workspaces as ranges of ids, for window rules to match.
local function floating_ranges()
  local ranges = {}

  if default_mode == "floating" then
    local tiled = {}
    for id, mode in pairs(modes) do
      local n = tonumber(id)
      if n and n >= 1 and mode ~= "floating" then
        table.insert(tiled, n)
      end
    end
    table.sort(tiled)

    local from = 1
    for _, n in ipairs(tiled) do
      if n > from then
        table.insert(ranges, { from, n - 1 })
      end
      from = n + 1
    end
    table.insert(ranges, { from, LAST_WORKSPACE })
  else
    for id, mode in pairs(modes) do
      local n = tonumber(id)
      if n and n >= 1 and mode == "floating" then
        table.insert(ranges, { n, n })
      end
    end
    table.sort(ranges, function(a, b) return a[1] < b[1] end)
  end

  return ranges
end

-- The size the mode gives a window, and where it opens: centered, and stepped
-- from the last one so windows opened one after another do not stack exactly
-- on each other. The window's own size is not settled when the rule places it,
-- so the position is worked out from the size the rule gives it.
local OPEN_WIDTH = "min(1100,monitor_w*0.64)"
local OPEN_HEIGHT = "min(760,monitor_h*0.68)"

local function open_position()
  local step = cascade_offset()
  return string.format("(monitor_w-%s)/2+(%d) (monitor_h-%s)/2+(%d)", OPEN_WIDTH, step, OPEN_HEIGHT, step)
end

-- Matches every window but those of apps with float rules of their own,
-- directly or through a tag a float rule matches.
local function not_floating_on_their_own(match)
  local floating = o.floating_apps or { class = {}, title = {}, tags = {}, tagged = {} }
  local excluded = { class = {}, title = {} }
  for _, key in ipairs({ "class", "title" }) do
    for _, pattern in ipairs(floating[key]) do
      table.insert(excluded[key], pattern)
    end
  end
  for tag in pairs(floating.tags) do
    for _, tagged in ipairs(floating.tagged[tag] or {}) do
      table.insert(excluded[tagged.key], tagged.pattern)
    end
  end

  for _, key in ipairs({ "class", "title" }) do
    local patterns = excluded[key]
    if #patterns > 0 then
      local alternatives = {}
      for _, pattern in ipairs(patterns) do
        table.insert(alternatives, "(?:" .. pattern .. ")")
      end
      match[key] = "negative:" .. table.concat(alternatives, "|")
    end
  end
  return match
end

-- A window opening on a floating workspace floats from its first frame, at the
-- size the mode gives it, so it pops in from its own middle the way a tiled
-- window does, instead of opening tiled and shrinking into place. Modal
-- dialogs, and apps with float rules of their own, float on their own account
-- and are left to it, at their own size and outside the mode's claim.
local function sync_open_rules()
  local ranges = floating_ranges()

  for i, range in ipairs(ranges) do
    hl.window_rule({
      name = OPEN_RULE .. i,
      enabled = true,
      match = not_floating_on_their_own({ workspace = string.format("r[%d-%d]", range[1], range[2]), modal = false }),
      float = true,
      size = OPEN_WIDTH .. " " .. OPEN_HEIGHT,
      move = open_position(),
      tag = "+" .. OPENED_TAG,
    })
  end

  for i = #ranges + 1, open_rules do
    hl.window_rule({ name = OPEN_RULE .. i, enabled = false })
  end

  open_rules = math.max(open_rules, #ranges)
end

-- Personal rules can follow saved workspace modes in hyprland.lua. Keep the
-- exclusions current before their first window opens, including tag rules.
o.floating_apps_changed = sync_open_rules

-- A rule's tag leaves with the rule, so a window the open rule floated is
-- claimed for good as it opens, and the mode tiles it again when it ends. A
-- rule's tags are listed with a trailing "*", and a strict tag query passes
-- them over, so the window's own list is read.
local function claim_opened(window)
  if o.has_tag(window, OPENED_TAG) then
    set_claimed(window, true)
    -- The next window the rule opens steps on from this one.
    cascade = (cascade + 1) % CASCADE_SLOTS
    sync_open_rules()
  end
end

-- A maximized window has a floating workspace to itself until another one
-- opens there, which brings it back to its own size so the two can share it.
local function unmaximize_others(window)
  local id = window.workspace and window.workspace.id
  if not floating_workspace(id) then
    return
  end

  for _, other in ipairs(hl.get_workspace_windows(tostring(id))) do
    if other.address ~= window.address and (other.fullscreen or 0) == 1 then
      hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset", window = other }))
    end
  end
end

-- A window that lost its maximize to another one waits behind it, and keeps the
-- tag. One that left it with nothing else there taking its place is at its own
-- size in plain view, and so is every window that was waiting behind it, so they
-- all give the tag up. Hyprland takes the maximize from one window before it
-- gives it to the next, so this is asked once both have happened.
--
-- The workspace is the one the window was on when it left its maximize: one
-- minimized while maximized is on its way to the store, maximized again there,
-- by the time this is asked.
local function forget_maximized(id)
  if not floating_workspace(id) then
    return
  end

  local windows = hl.get_workspace_windows(tostring(id))
  for _, other in ipairs(windows) do
    if (other.fullscreen or 0) ~= 0 then
      return
    end
  end

  for _, other in ipairs(windows) do
    if has_tag(other, MAXIMIZED_TAG) then
      set_maximized(other, false)
    end
  end
end

-- A window waiting behind a maximized one is maximized again when the user
-- brings it forward, from the dock or any other way, and the other one waits in
-- its turn. A fullscreen window keeps the screen.
local function restore_maximized(window)
  local id = window.workspace and window.workspace.id
  if (window.fullscreen or 0) ~= 0 or not has_tag(window, MAXIMIZED_TAG) or not floating_workspace(id) then
    return
  end

  for _, other in ipairs(hl.get_workspace_windows(tostring(id))) do
    if (other.fullscreen or 0) >= 2 then
      return
    end
  end

  hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set", window = window }))
end

-- An app asking for focus is not the user bringing its window forward. Electron
-- apps take focus back right after the browser opens a link from them, and
-- maximizing them again would hide the browser behind them. Hyprland marks a
-- window urgent just before it gives it the focus its app asked for, and never
-- for focus the user moves.
--
-- Hyprland marks a window urgent as it grants it focus on request, and does the
-- same when another app sends for it, as the browser is when a link is opened
-- from a chat, and that one the user did ask for. So only a window that has the
-- focus, or had it moments ago, is taking it back.
local asked_for_focus = nil
local focused, lost_focus = nil, {}
local TAKING_BACK = 3

local function track_focus(window)
  local address, now = window and window.address, os.time()
  if focused and focused ~= address then
    lost_focus[focused] = now
  end
  focused = address

  for other, at in pairs(lost_focus) do
    if now - at > TAKING_BACK then
      lost_focus[other] = nil
    end
  end
end

local function on_urgent(window)
  local lost = lost_focus[window.address]
  if window.address ~= focused and not (lost and os.time() - lost <= TAKING_BACK) then
    return
  end

  asked_for_focus = window.address
  hl.timer(function()
    asked_for_focus = nil
  end, { type = "oneshot", timeout = 1 })
end

-- The workspace is passed in when a window is still on its way to it.
local function arrange(windows, workspace)
  local floating = {}
  local mine = claimed()

  for _, window in ipairs(windows) do
    local id = tonumber(workspace and workspace.id or (window.workspace and window.workspace.id))

    if id and id >= 1 then
      if floating_workspace(id) then
        table.insert(floating, window)
      else
        tile_for_mode(window, mine)
      end
    end
  end

  float_for_mode(floating)
end

-- Windows arrive by opening and by being carried in, and a window rule only ever
-- fires for the first. One carried back out gives up the floating the mode gave
-- it rather than staying floating somewhere that tiles.
local function watch()
  if watching then
    return
  end

  watching = true

  local active = hl.get_active_window()
  focused = active and active.address

  hl.on("window.open", function(window)
    claim_opened(window)
    unmaximize_others(window)
    arrange({ window })
  end)

  -- A move is still being committed when this fires, and changing the window's
  -- floating state underneath it loses the move. Let it land first.
  hl.on("window.move_to_workspace", function(window, workspace)
    hl.timer(function()
      arrange({ window }, workspace)
    end, { type = "oneshot", timeout = 1 })
  end)

  -- A fullscreen window is left as it is, so it is arranged once it comes back
  -- out: a tiled one leaving fullscreen on a floating workspace floats then.
  hl.on("window.fullscreen", function(window)
    local left = (window.fullscreen or 0) == 0 and window.workspace and window.workspace.id
    hl.timer(function()
      arrange({ window })
      if left and window.mapped then
        forget_maximized(left)
      end
    end, { type = "oneshot", timeout = 1 })
  end)
  hl.on("window.urgent", on_urgent)

  -- Focus is still moving when this fires. Let it land first: a window leaving
  -- the minimized ones passes focus to the one beneath it on its way back.
  hl.on("window.active", function(window)
    if window and has_tag(window, MAXIMIZED_TAG) and asked_for_focus ~= window.address then
      hl.timer(function()
        local active = hl.get_active_window()
        if active and active.address == window.address then
          restore_maximized(window)
        end
      end, { type = "oneshot", timeout = 1 })
    end
  end)

  hl.on("window.active", track_focus)
end

function o.workspace_mode(spec)
  watch()

  -- The default for every workspace that has no mode of its own, chosen under
  -- Appearance > Workspace Layout. A tiled default is Hyprland's own
  -- layout; a floating one is arranged once the saved modes have all loaded.
  if spec.default then
    default_mode = spec.default
    if spec.default ~= "floating" then
      hl.config({ general = { layout = spec.default } })
    end
    sync_open_rules()
    if anything_floats() then
      set_up_floating()
    end
    return
  end

  local workspace = tostring(spec.workspace)

  -- Floating keeps whatever tiled layout the workspace had, so nothing has to be
  -- chosen for it on the way back out.
  if spec.mode ~= "floating" then
    hl.workspace_rule({ workspace = workspace, layout = spec.mode })
  end

  modes[workspace] = spec.mode

  if anything_floats() then
    set_up_floating()
  end

  arrange(hl.get_workspace_windows(workspace))
  sync_open_rules()
end

local function theme_colors()
  local colors = {}
  -- omarchy-theme-set writes the current theme under ~/.local/state whatever
  -- XDG_STATE_HOME says, and Hyprland loads the theme's own config from there.
  local file = io.open(paths.home .. "/.local/state/omarchy/current/theme/colors.toml", "r")

  if file then
    for line in file:lines() do
      local key, value = line:match('^%s*([%w_]+)%s*=%s*"#(%x%x%x%x%x%x)"')
      if key then
        colors[key] = "rgb(" .. value .. ")"
      end
    end

    file:close()
  end

  local background = colors.background or "rgb(1a1b26)"
  -- A titlebar in the window's own background color runs into the window, so it
  -- takes the theme's raised surface. Themes that make that the background too
  -- fall back to their selection color.
  local titlebar = colors.lighter_background
  if not titlebar or titlebar == background then
    titlebar = colors.selection or background
  end

  return {
    background = background,
    foreground = colors.foreground or "rgb(c0caf5)",
    titlebar = titlebar,
  }
end

-- Titlebars come from omarchy-hyprland-titlebars, loaded on every config load.
-- The plugin reloads the config once it is in, which is the pass that finds its
-- options here. Its options reset on every load, so it draws nothing until enabled.
--
-- The plugin draws a bar only on a floating window with its tag, and every
-- window carries the tag, so tiling a window takes its titlebar away and
-- floating it brings it back.
local function titlebars_installed()
  local file = io.open(TITLEBARS, "r")
  if not file then
    return false
  end
  file:close()
  return true
end

local function titlebars()
  if not titlebars_installed() then
    return
  end

  hl.plugin.load(TITLEBARS)

  if not hl.plugin.hyprbars then
    return
  end

  local colors = theme_colors()
  local window = [[window = "address:%WINDOW%"]]
  local has_app_icon = hl.get_config("plugin.hyprbars.bar_app_icon") ~= nil

  hl.config({
    plugin = {
      hyprbars = {
        enabled = true,
        workspace_tag = TITLEBAR_TAG,
        bar_height = TITLEBAR_HEIGHT,
        bar_color = colors.titlebar,
        col = { text = colors.foreground },
        bar_text_font = "monospace",
        bar_text_size = 12,
        bar_text_weight = "normal",
        bar_text_align = "left",
        bar_title_enabled = not has_app_icon,
        -- During an upgrade the loaded plugin can predate this option.
        bar_app_icon = has_app_icon or nil,
        bar_buttons_alignment = "right",
        bar_part_of_window = true,
        bar_precedence_over_border = true,
        bar_padding = 10,
        bar_button_padding = 8,
        button_rounding = 0,
        icon_on_hover = false,
        on_double_click = "hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = \"maximized\", action = \"toggle\", " .. window .. " })'",
      },
    },
  })

  hl.window_rule({ match = { class = ".*" }, tag = "+" .. TITLEBAR_TAG })

  -- A titlebar over an app's own frame would be a second header, and overlays
  -- meant to sit on top of everything else stay bare. A Chromium browser drops
  -- its frame when set to use the system title bar, and asks the compositor
  -- for one instead, so its titlebar follows what it asks for: the tab strip
  -- alone gives only its empty end to drag the window by.
  hl.window_rule({ match = { class = o.self_framed_apps }, ["hyprbars:no_bar"] = true })
  hl.window_rule({ match = { class = o.chromium_browsers }, ["hyprbars:no_bar"] = "csd" })
  hl.window_rule({ match = { tag = "pip" }, ["hyprbars:no_bar"] = true })
  hl.window_rule({ match = { class = "^WebcamOverlay-(small|medium|large)$" }, ["hyprbars:no_bar"] = true })
  hl.window_rule({ match = { class = "^Hermes$", title = "^Hermes HUD$" }, ["hyprbars:no_bar"] = true })

  -- The titlebars draw each shape themselves, in one frame with one stroke. The
  -- icon is the text a plugin from before the shapes shows in its place. A
  -- button has no face of its own: one in the bar's color is a second layer of
  -- it, which shows as a box wherever the window isn't fully opaque.
  for _, button in ipairs({
    { icon = "×", shape = "close", action = "hyprctl dispatch 'hl.dsp.window.close({ " .. window .. " })'" },
    -- Tiling takes the titlebar away, so Super + T is the way back.
    { icon = "◫", shape = "tile", action = "omarchy-hyprland-window-tile %WINDOW%" },
    { icon = "□", shape = "maximize", action = "hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = \"maximized\", action = \"toggle\", " .. window .. " })'" },
    -- Minimized windows wait in the dock, which brings them back.
    { icon = "−", shape = "minimize", action = "omarchy-hyprland-window-minimize %WINDOW%" },
  }) do
    hl.plugin.hyprbars.add_button({
      bg_color = "rgba(00000000)",
      fg_color = colors.foreground,
      size = 20,
      icon = button.icon,
      shape = button.shape,
      action = button.action,
    })
  end
end

-- Runs once every saved mode has loaded. A reload is a fresh start on this side
-- but not for the windows, so each one is brought in line with the modes as they
-- now stand: moving the default away from floating has to give back what it
-- floated, even though nothing names those workspaces any more.
function M.apply()
  -- A default that no longer floats can leave no saved mode at all to start the
  -- watchers, while the windows it floated still carry its tags.
  local leftovers = #hl.get_windows({ tag = FLOATED_TAG }) > 0 or #hl.get_windows({ tag = WORKSPACE_TAG }) > 0

  if anything_floats() or leftovers then
    watch()
  end

  if watching then
    arrange(hl.get_windows())
  end

  if anything_floats() then
    set_up_floating()
  end

  titlebars()
end

-- What floating workspaces need on top of the rest of the config: shadows and
-- opaque windows. Run while the config loads when something floats already,
-- and otherwise the moment a workspace starts floating, so Super + L brings
-- them without reloading Hyprland.
set_up_floating = function()
  if floating_ready then
    return
  end
  floating_ready = true

  -- Overlapping windows need depth to tell apart, and a translucent window over
  -- another is hard to read.
  if not hl.get_config("decoration.shadow.enabled") then
    hl.config({ decoration = { shadow = { enabled = true, range = 16, render_power = 3, color = "rgba(00000035)" } } })
    o.window(".*", { no_shadow = true })
    o.window({ tag = WORKSPACE_TAG }, { no_shadow = false })
  end

  -- Glassy windows are see-through everywhere, floating workspaces included.
  local glassy = io.open(paths.state_home .. "/omarchy/toggles/hypr/window-glassy.lua", "r")
  if glassy then
    glassy:close()
  else
    o.window({ tag = WORKSPACE_TAG }, { opacity = "1.0 override 1.0 override" })
  end
end

return M
