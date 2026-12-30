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

require("default.hypr.helpers")
local paths = require("default.hypr.paths")

local FLOATED_TAG = "omarchy-mode-floated"
local WORKSPACE_TAG = "omarchy-floating-workspace"
local OPENED_TAG = "omarchy-mode-opened"
local OPEN_RULE = "omarchy-floating-open-"
local LAST_WORKSPACE = 2147483647
local TITLEBARS = "/usr/lib/omarchy-hyprland-titlebars/titlebars.so"
local TITLEBAR_TAG = "omarchy-titlebar"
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
local fit_floating_window
local cascade = 0
local open_rules = 0
-- Super-drag updates window.monitor before the workspace-move event, so the
-- previous monitor has to be remembered from the last time we saw the window.
local last_monitor = {}

local function set_floating(window, floating)
  hl.dispatch(hl.dsp.window.float({ action = floating and "on" or "off", window = window }))
end

local function set_claimed(window, claimed)
  hl.dispatch(hl.dsp.window.tag({ tag = (claimed and "+" or "-") .. FLOATED_TAG, window = window }))
end

local function set_on_floating_workspace(window, on)
  hl.dispatch(hl.dsp.window.tag({ tag = (on and "+" or "-") .. WORKSPACE_TAG, window = window }))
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
    local titlebar = hl.get_config("plugin.hyprbars.bar_height") or 0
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

local function remember_window_monitor(window)
  if window and window.address and window.monitor then
    last_monitor[window.address] = window.monitor
  end
end

-- Chromium classes, matching o.chromium_browsers without Hyprland's regex.
local function chromium_window(window)
  if o.has_tag(window, "chromium-based-browser") then
    return true
  end

  local class = tostring(window.class or "")
  local lower = class:lower()
  return lower:find("chrome", 1, true) ~= nil
    or lower:find("chromium", 1, true) ~= nil
    or lower:match("^brave%-") ~= nil
    or lower:find("microsoft-edge", 1, true) ~= nil
    or class == "Vivaldi-stable"
    or lower == "helium"
end

-- Hyprbars draws no titlebar on pip/overlay windows, Chromium with its own
-- frame, or anything else the no_bar rules cover.
local function window_has_titlebar(window)
  if not window then
    return false
  end

  if o.has_tag(window, "pip") then
    return false
  end

  local class = tostring(window.class or "")
  if class:match("^WebcamOverlay%-") then
    return false
  end
  if (class == "Hermes" or class == "com.nousresearch.hermes") and tostring(window.title or "") == "Hermes HUD" then
    return false
  end
  if chromium_window(window) and window.csd then
    return false
  end

  return true
end

local function titlebar_height(window)
  if not (hl.plugin and hl.plugin.hyprbars) then
    return 0
  end
  if not window_has_titlebar(window) then
    return 0
  end
  return hl.get_config("plugin.hyprbars.bar_height") or 0
end

-- Windows arrive by opening and by being carried in, and a window rule only ever
-- fires for the first. One carried back out gives up the floating the mode gave
-- it rather than staying floating somewhere that tiles.
local function watch()
  if watching then
    return
  end

  watching = true

  hl.on("window.open", function(window)
    claim_opened(window)
    unmaximize_others(window)
    arrange({ window })
    remember_window_monitor(window)
  end)

  -- A move is still being committed when this fires, and changing the window's
  -- floating state underneath it loses the move. Let it land first.
  hl.on("window.move_to_workspace", function(window, workspace)
    local from_monitor = (window and last_monitor[window.address]) or (window and window.monitor)
    hl.timer(function()
      arrange({ window }, workspace)
      local to_monitor = (workspace and workspace.monitor) or (window and window.monitor)
      if workspace and (workspace.id or 0) >= 0 and from_monitor and to_monitor
          and from_monitor ~= to_monitor then
        fit_floating_window(window, to_monitor)
      end
      if window and window.address then
        last_monitor[window.address] = to_monitor or window.monitor
      end
    end, { type = "oneshot", timeout = 1 })
  end)

  -- A fullscreen window is left as it is, so it is arranged once it comes back
  -- out: a tiled one leaving fullscreen on a floating workspace floats then.
  hl.on("window.fullscreen", function(window)
    hl.timer(function()
      arrange({ window })
    end, { type = "oneshot", timeout = 1 })
  end)
end

-- A floating window keeps the size it had on the monitor it left. On a shorter
-- monitor that size can hang past the bottom, or push the titlebar above the
-- top bar. Fit it to the monitor it landed on and keep the titlebar in view.
local function coord(value, key, index)
  if type(value) ~= "table" then
    return nil
  end
  return value[key] or value[index]
end

-- The monitor is passed in when the window is on its way to one, since the
-- window's own report can still name the monitor it left.
fit_floating_window = function(window, monitor)
  if not window or not window.floating or (window.fullscreen or 0) ~= 0 then
    return
  end
  monitor = monitor or window.monitor
  if not monitor or not monitor.width or monitor.name == "FALLBACK" then
    return
  end

  local area = usable_area(monitor)
  -- Titlebar height comes from the loaded hyprbars config, the same source
  -- the in-place float resize uses. Windows with no titlebar keep the full
  -- usable height: Chromium drawing its own frame, pip/overlay windows, and
  -- the other no_bar rules below.
  local titlebar = titlebar_height(window)
  local width = coord(window.size, "x", 1) or 0
  local height = coord(window.size, "y", 2) or 0
  local x = coord(window.at, "x", 1) or area.x
  local y = coord(window.at, "y", 2) or (area.y + titlebar)
  local new_w = math.min(width, area.width)
  local new_h = math.min(height, math.max(1, area.height - titlebar))
  local new_x = math.max(area.x, math.min(x, area.x + area.width - new_w))
  local new_y = math.max(area.y + titlebar, math.min(y, area.y + area.height - new_h))

  if new_w ~= width or new_h ~= height then
    hl.dispatch(hl.dsp.window.resize({
      x = new_w,
      y = new_h,
      relative = false,
      window = window,
    }))
  end
  if new_x ~= x or new_y ~= y then
    hl.dispatch(hl.dsp.window.move({
      x = new_x,
      y = new_y,
      relative = false,
      window = window,
    }))
  end
end

-- Hyprland has no window.move_to_monitor event. A workspace landing on another
-- monitor is the compositor signal that its floating windows may now be too
-- tall for the destination.
hl.on("workspace.move_to_monitor", function(workspace, monitor)
  hl.timer(function()
    local id = workspace and workspace.id
    if not id then
      return
    end
    -- The windows come back as read-only HL.Window userdata, so the monitor
    -- they landed on is handed to the fit rather than written onto them.
    for _, window in ipairs(hl.get_workspace_windows(tostring(id))) do
      fit_floating_window(window, monitor)
      remember_window_monitor(window)
      if window and window.address and monitor then
        last_monitor[window.address] = monitor
      end
    end
  end, { type = "oneshot", timeout = 1 })
end)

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

function M.titlebars()
  if not titlebars_installed() then
    return
  end

  hl.plugin.load(TITLEBARS)

  if not hl.plugin.hyprbars then
    return
  end

  local colors = theme_colors()
  local window = [[window = "address:%WINDOW%"]]

  hl.config({
    plugin = {
      hyprbars = {
        enabled = true,
        workspace_tag = TITLEBAR_TAG,
        bar_height = 30,
        bar_color = colors.titlebar,
        col = { text = colors.foreground },
        bar_text_font = "monospace",
        bar_text_size = 12,
        bar_text_weight = "normal",
        bar_text_align = "left",
        bar_title_enabled = false,
        bar_app_icon = true,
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

  hl.config({ plugin = { hyprbars = o.titlebar } })
  hl.config({ plugin = { hyprbars = o.frame } })

  hl.window_rule({ match = { class = ".*" }, tag = "+" .. TITLEBAR_TAG })

  -- A titlebar over an app's own frame would be a second header, and overlays
  -- meant to sit on top of everything else stay bare. A Chromium browser drops
  -- its frame when set to use the system title bar, and asks the compositor
  -- for one instead, so its titlebar follows what it asks for: the tab strip
  -- alone gives only its empty end to drag the window by.
  hl.window_rule({ match = { class = o.self_framed_apps }, ["hyprbars:no_bar"] = true })
  hl.window_rule({ match = { class = o.chromium_browsers }, ["hyprbars:no_bar"] = "csd" })
  for _, overlay in ipairs({
    { tag = "pip" },
    { class = "^WebcamOverlay-(small|medium|large)$" },
    { class = "^(Hermes|com\\.nousresearch\\.hermes)$", title = "^Hermes HUD$" },
  }) do
    hl.window_rule({ match = overlay, ["hyprbars:no_bar"] = true, ["hyprbars:no_frame"] = true })
  end

  -- The titlebars draw each shape themselves, in one frame with one stroke. The
  -- icon shows where there is no such shape, for front and back. A button has
  -- no face of its own: one in the bar's color is a second layer of it, which
  -- shows as a box wherever the window isn't fully opaque.
  local actions = {
    close = { icon = "×", action = "hyprctl dispatch 'hl.dsp.window.close({ " .. window .. " })'" },
    -- Tiling takes the titlebar away, so Super + T is the way back.
    tile = { icon = "◫", action = "omarchy-hyprland-window-tile %WINDOW%" },
    maximize = { icon = "□", action = "hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = \"maximized\", action = \"toggle\", " .. window .. " })'" },
    front = { icon = "▲", action = "hyprctl dispatch 'hl.dsp.window.alter_zorder({ mode = \"top\", " .. window .. " })'" },
    back = { icon = "▼", action = "hyprctl dispatch 'hl.dsp.window.alter_zorder({ mode = \"bottom\", " .. window .. " })'" },
  }
  -- Minimized windows wait for the dock, or a list of windows on the bar. Tiny
  -- has neither.
  if not o.tiny() then
    actions.minimize = { icon = "−", action = "omarchy-hyprland-window-minimize %WINDOW%" }
  end
  local shown = o.titlebar_buttons or { { action = "close" }, { action = "tile" }, { action = "maximize" }, { action = "minimize" } }
  local text = o.titlebar.col and o.titlebar.col.text or colors.foreground
  for _, button in ipairs(shown) do
    local does = actions[button.action]
    if does then
      hl.plugin.hyprbars.add_button({
        bg_color = "rgba(00000000)",
        fg_color = text,
        size = button.size or 20,
        icon = does.icon,
        shape = button.action,
        action = does.action,
        align = button.side,
        image = button.image,
        image_inactive = button.image_inactive,
        image_hover = button.image_hover,
      })
    end
  end
end

-- Runs once every saved mode has loaded. A reload is a fresh start on this side
-- but not for the windows, so each one is brought in line with the modes as they
-- now stand: moving the default away from floating has to give back what it
-- floated, even though nothing names those workspaces any more.
function M.apply()
  -- The watchers run even when nothing floats: a window floated on its own
  -- account and carried to a shorter monitor still has to be fitted, and a
  -- default that no longer floats can leave no saved mode at all while the
  -- windows it floated still carry its tags.
  watch()

  local windows = hl.get_windows()
  for _, window in ipairs(windows) do
    remember_window_monitor(window)
  end
  arrange(windows)

  if anything_floats() then
    set_up_floating()
  end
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
