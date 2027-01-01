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
-- Hyprland keeps one maximized window per workspace, draws it under the
-- floating windows let over it whatever their order, and gives it up as soon as
-- another window wants the place. So on a floating workspace a maximized window
-- is an ordinary floating window given all the space windows have. Anything that
-- asks Hyprland to maximize one still works: the mode takes it over from there.
-- A third tag on the window marks it and holds what it takes to bring it back.

require("default.hypr.helpers")
local paths = require("default.hypr.paths")

local FLOATED_TAG = "omarchy-mode-floated"
local WORKSPACE_TAG = "omarchy-floating-workspace"
local OPENED_TAG = "omarchy-mode-opened"
-- Followed by the window's own box, counted from its monitor's corner, how far
-- its frame keeps it from each side, the usable area's size and the monitor:
-- x_y_width_height_left_top_right_bottom_areaWidth_areaHeight_monitor.
local MAXIMIZED_TAG = "omarchy-maximized-"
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
local cascade = 0
-- The box each maximized window was last given, counted from its monitor's
-- corner. One found out of it was moved or resized by hand.
local filled = {}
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

local function box_of(window)
  return { x = window.at.x, y = window.at.y, width = window.size.x, height = window.size.y }
end

-- Hyprland can land a pixel off when the scale rounds a size.
local function same_box(a, b)
  for _, key in ipairs({ "x", "y", "width", "height" }) do
    if math.abs(a[key] - b[key]) > 2 then
      return false
    end
  end

  return true
end

-- Hyprland resizes a window about its center and rounds the halves, which can
-- leave it a pixel large. Resized again from where it belongs, it comes out
-- right.
local function set_box(window, box)
  for _ = 1, 2 do
    hl.dispatch(hl.dsp.window.resize({ x = box.width, y = box.height, relative = false, window = window }))
    hl.dispatch(hl.dsp.window.move({ x = box.x, y = box.y, relative = false, window = window }))
    if window.size.x == box.width and window.size.y == box.height then
      break
    end
  end
end

local function set_hyprland_maximized(window, on)
  hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = on and "set" or "unset", window = window }))
end

-- A large window can hang over a second monitor. The one its workspace is on is
-- the one it fills.
local function monitor_of(window)
  return window.workspace and window.workspace.monitor or window.monitor
end

-- Hyprland keeps a window it carries to another monitor as far from that one's
-- corner as it was.
local function box_on_monitor(window)
  local box, monitor = box_of(window), monitor_of(window) or {}
  box.x, box.y = box.x - (monitor.x or 0), box.y - (monitor.y or 0)
  return box
end

-- What a maximized window's tag holds, or nil for any other window.
local function maximized(window)
  for _, tag in ipairs(window.tags or {}) do
    if tag:sub(1, #MAXIMIZED_TAG) == MAXIMIZED_TAG then
      local values, monitor = tag:sub(#MAXIMIZED_TAG + 1):match("^([%-%d_]+)_(.*)$")
      local numbers = {}
      for number in (values or ""):gmatch("%-?%d+") do
        table.insert(numbers, tonumber(number))
      end

      return {
        tag = tag,
        own = { x = numbers[1], y = numbers[2], width = numbers[3], height = numbers[4] },
        frame = { left = numbers[5], top = numbers[6], right = numbers[7], bottom = numbers[8] },
        width = numbers[9], height = numbers[10],
        monitor = monitor,
      }
    end
  end
end

-- The dock keeps out of a maximized window's way, and Hyprland tells it nothing
-- of a window's tags.
local function forget_maximized(window, held)
  filled[window.address] = nil
  hl.dispatch(hl.dsp.window.tag({ tag = "-" .. held.tag, window = window }))
  hl.dispatch(hl.dsp.event("omarchy-maximized"))
end

-- Fits a maximized window to its screen, as the bar, the monitor or its
-- workspace may have changed since. A fullscreen one is fitted once it is back,
-- and one moved by hand or popped out stays where it is.
local function refit(window)
  local held = maximized(window)
  local monitor = monitor_of(window)
  if not held or not window.floating or (window.fullscreen or 0) ~= 0 or not monitor or not monitor.width then
    return
  end

  local given = filled[window.address]
  if given and not same_box(box_on_monitor(window), given) then
    return
  end

  local area, frame = usable_area(monitor), held.frame
  local box = {
    x = area.x + frame.left,
    y = area.y + frame.top,
    width = area.width - frame.left - frame.right,
    height = area.height - frame.top - frame.bottom,
  }

  if not same_box(box_of(window), box) then
    set_box(window, box)
  end
  filled[window.address] = box_on_monitor(window)
end

-- A maximized window comes back where it was, or to the middle of the screen
-- when that is another one by now.
local function unmaximize(window, held)
  if (window.fullscreen or 0) == 1 then
    set_hyprland_maximized(window, false)
  end
  forget_maximized(window, held)

  local monitor = monitor_of(window)
  if not window.floating or not monitor or not monitor.width then
    return
  end

  local own = held.own
  local area, frame = usable_area(monitor), held.frame
  local same = monitor.name == held.monitor
  if same then
    own.x, own.y = own.x + (monitor.x or 0), own.y + (monitor.y or 0)
  end

  -- Leave a window straddling two screens alone unless its screen shrank.
  if not same or area.width < (held.width or 0) or area.height < (held.height or 0) then
    own.width = math.min(own.width, area.width - frame.left - frame.right)
    own.height = math.min(own.height, area.height - frame.top - frame.bottom)
    if same then
      own.x = math.max(area.x + frame.left, math.min(own.x, area.x + area.width - frame.right - own.width))
      own.y = math.max(area.y + frame.top, math.min(own.y, area.y + area.height - frame.bottom - own.height))
    else
      own.x = area.x + math.floor((area.width - own.width) / 2)
      own.y = area.y + math.floor((area.height - own.height + frame.top) / 2)
    end
  end
  set_box(window, own)
end

-- Only Hyprland knows a window's border and whether it has a titlebar, so the
-- box to fill is the one its own maximize gives.
local function maximize(window)
  local monitor = monitor_of(window)
  if not monitor or not monitor.width then
    return
  end

  if (window.fullscreen or 0) ~= 1 then
    set_hyprland_maximized(window, true)
  end
  local full = box_of(window)
  set_hyprland_maximized(window, false)

  local own, area = box_on_monitor(window), usable_area(monitor)
  hl.dispatch(hl.dsp.window.tag({
    tag = string.format("+%s%.0f_%.0f_%.0f_%.0f_%.0f_%.0f_%.0f_%.0f_%.0f_%.0f_%s", MAXIMIZED_TAG,
      own.x, own.y, own.width, own.height,
      full.x - area.x, full.y - area.y,
      area.x + area.width - full.x - full.width, area.y + area.height - full.y - full.height,
      area.width, area.height, monitor.name or ""),
    window = window,
  }))
  -- A new window can have the address of one that closed.
  filled[window.address] = nil
  refit(window)
  hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))
end

-- Hyprland hands the focus over again as a drag ends and tells of no other
-- change of place. A maximized window dragged away takes its own size under the
-- pointer, and one resized by hand stays as it was left.
local function let_go_if_moved(window)
  local held = window and maximized(window)
  local given = held and filled[window.address]
  if not given or not window.floating or (window.fullscreen or 0) ~= 0
    or not floating_workspace(window.workspace and window.workspace.id) then
    return
  end

  if same_box(box_on_monitor(window), given) then
    return
  end

  forget_maximized(window, held)

  local now, pointer = box_of(window), hl.get_cursor_pos()
  if pointer and math.abs(now.width - given.width) <= 2 and math.abs(now.height - given.height) <= 2 then
    local own = held.own
    own.x = math.floor(pointer.x - own.width * (pointer.x - now.x) / now.width)
    -- A titlebar is above the window's own box, and stays under the pointer.
    own.y = pointer.y <= now.y and now.y
      or math.floor(pointer.y - own.height * (pointer.y - now.y) / now.height)
    hl.timer(function() set_box(window, own) end, { type = "oneshot", timeout = 1 })
  end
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
--
-- A window Hyprland has maximized is maximized the mode's way instead, and one
-- that already was has been asked to come back.
local function float_for_mode(windows)
  local claiming, maximizing = {}, {}

  for _, window in ipairs(windows) do
    set_on_floating_workspace(window, true)

    local held = maximized(window)
    if (window.fullscreen or 0) == 1 then
      if held and not window.floating then
        -- Back from a tiled workspace with its original floating box still saved.
        set_hyprland_maximized(window, false)
        set_claimed(window, true)
        set_floating(window, true)
        refit(window)
      elseif held then
        unmaximize(window, held)
      else
        table.insert(maximizing, window)
        if not window.floating then
          set_hyprland_maximized(window, false)
        end
      end
    elseif held then
      refit(window)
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

  for _, window in ipairs(maximizing) do
    maximize(window)
  end
end

-- A pinned window is one the user asked to keep above everything, and tiling it
-- would unpin it as well, so the mode leaves it be. A maximized window goes
-- back to Hyprland's own maximize, which is what tiled workspaces use.
local function tile_for_mode(window, mine, moving)
  set_on_floating_workspace(window, false)

  local held = (window.fullscreen or 0) == 0 and maximized(window)
  local was_maximized = held and window.floating
  local tile = mine[window.address] and not window.pinned
  if was_maximized and moving and tile then
    filled[window.address] = nil
  elseif held then
    unmaximize(window, held)
  end

  if tile then
    set_claimed(window, false)
    set_floating(window, false)
  end

  if was_maximized then
    set_hyprland_maximized(window, true)
  end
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
        tile_for_mode(window, mine, workspace)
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

  hl.on("window.open", function(window)
    claim_opened(window)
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
    hl.timer(function()
      arrange({ window })
    end, { type = "oneshot", timeout = 1 })
  end)

  hl.on("window.active", let_go_if_moved)
  hl.on("window.destroy", function(window)
    if window and window.address then
      filled[window.address] = nil
    end
  end)

  -- A maximized window tiled by hand has its own size back when it floats
  -- again. This comes late enough to find a window maximized since it floated.
  hl.on("window.update_state", function(window, changes)
    local held = window and changes and changes.float ~= nil and maximized(window)
    if held and not window.floating then
      filled[window.address] = nil
      hl.dispatch(hl.dsp.event("omarchy-maximized"))
    elseif held and not filled[window.address] then
      unmaximize(window, held)
    end
  end)

  for _, event in ipairs({ "workspace.move_to_monitor", "monitor.layout_changed", "layer.opened", "layer.closed" }) do
    hl.on(event, function() o.refit_maximized(1) end)
  end
end

-- The shell asks for this when the bar hides or comes back, as Hyprland takes up
-- the space a moment later and tells its config nothing of it.
function o.refit_maximized(delay)
  hl.timer(function()
    for _, window in ipairs(hl.get_windows()) do
      if floating_workspace(window.workspace and window.workspace.id) then
        refit(window)
      end
    end
  end, { type = "oneshot", timeout = delay or 100 })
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
