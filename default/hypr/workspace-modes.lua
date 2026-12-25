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
local CHOOSER_TAG = "omarchy-chooser-of-"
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

-- A window opening over a maximized one floats over it at its own size, and the
-- maximized window stays maximized behind it, as it does on Windows: Hyprland
-- lets every new floating window over a maximized one and raises it.
--
-- Hyprland draws a maximized window under every floating window it lets over
-- it, whatever their order, but hands a click to whichever is highest in that
-- order. Anything that raises the maximized window, a click on it or an app
-- asking for focus, leaves it above windows still drawn over it, and they pass
-- every click through to it. So the order is kept to what is on screen. A true
-- fullscreen window keeps the screen to itself and is left alone. A window
-- maximized before its workspace turned floating is still tiled, and is covered
-- the same way.
local function maximized_on_floating_workspace(window)
  return window ~= nil and (window.fullscreen or 0) == 1 and window.workspace ~= nil
    and floating_workspace(window.workspace.id)
end

-- The windows drawn over a maximized one, bottom to top, and how many of them
-- are under it in the order clicks follow.
local function drawn_over(window)
  local over, under, passed = {}, 0, false

  for _, other in ipairs(hl.get_workspace_windows(tostring(window.workspace.id))) do
    if other.address == window.address then
      passed = true
    elseif other.floating and other.allowed_over_fullscreen and not other.pinned then
      table.insert(over, other)
      if not passed then
        under = under + 1
      end
    end
  end

  return over, under
end

local function restack(window, mode)
  hl.dispatch(hl.dsp.window.alter_zorder({ mode = mode, window = "address:" .. window.address }))
end

-- Puts the windows drawn over a maximized one back above it, in their own order.
local function keep_over(window)
  local over, under = drawn_over(window)
  if under == 0 then
    return
  end

  for _, other in ipairs(over) do
    restack(other, "top")
  end
end

local chooser_owner = {}

local function is_chooser(window)
  local class = window and window.class or ""
  return class:find("^xdg%-desktop%-portal") ~= nil or class == "folio-chooser"
end

-- A dialog belongs over the maximized window it was opened from, which its app
-- may block until it closes. Hyprland tells nothing of which window owns which,
-- so a dialog is a window floating on its own account that is of the same
-- process, or a portal or Omarchy file chooser opened while that window had
-- focus. A window the mode floated opened as a window of its own, such as a
-- second browser window, whatever process it is of. Floating on its own account
-- is no sign of a dialog either: Steam, a calculator and a password manager
-- float by rule and are apps of their own.
local function dialog_of(window, other, mine)
  if mine[other.address] then
    return false
  end

  if is_chooser(other) then
    return window.address ~= nil and chooser_owner[other.address] == window.address
  end

  local pid = window.pid or 0
  return pid > 0 and other.pid == pid
end

-- Brings a maximized window to the front, as a click on it does on Windows:
-- every other window waits behind it until it is brought forward. Its dialogs
-- stay over it, and are put back above it for the clicks on them.
local function bring_forward(window)
  local over, mine = drawn_over(window), claimed()
  for index = #over, 1, -1 do
    if not dialog_of(window, over[index], mine) then
      restack(over[index], "bottom")
    end
  end

  for _, other in ipairs(over) do
    if dialog_of(window, other, mine) then
      restack(other, "top")
    end
  end
end

-- A click goes to what is on screen, so the order is put right before Hyprland
-- picks the window under the pointer. If the click then raised the maximized
-- window above them all, it landed on the maximized window, which comes forward.
local function before_click()
  for _, window in ipairs(hl.get_windows()) do
    if maximized_on_floating_workspace(window) then
      keep_over(window)
    end
  end

  hl.timer(function()
    local window = hl.get_active_window()
    if maximized_on_floating_workspace(window) then
      local over, under = drawn_over(window)
      if #over > 0 and under == #over then
        bring_forward(window)
      end
    end
  end, { type = "oneshot", timeout = 1 })
end

-- A maximized window the user brings forward, with a click, the dock or Alt +
-- Tab, comes to the front. One that its app asked focus for, as an app does
-- right after opening a link in the browser, leaves the windows over it there.
--
-- Hyprland marks a window urgent as it grants it focus on request, and does the
-- same when another app sends for it, as the browser is when a link is opened
-- from a chat, and that one the user did ask for. So only a window that has the
-- focus, or had it moments ago, is taking it back.
local asked_for_focus = nil
local focused, previous_focused, lost_focus = nil, nil, {}
local TAKING_BACK = 3

local function track_focus(window)
  local address, now = window and window.address, os.time()
  if focused ~= address then
    previous_focused = focused
    if focused then
      lost_focus[focused] = now
    end
  end
  focused = address

  for other, at in pairs(lost_focus) do
    if now - at > TAKING_BACK then
      lost_focus[other] = nil
    end
  end
end

-- A portal or Omarchy's file chooser runs in a process of its own, so its
-- owner is whatever window had focus when it opened (or just lost focus to it
-- if Hyprland activated the chooser before reporting it opened).
local function record_chooser(window)
  if not window or not window.address or not is_chooser(window) or chooser_owner[window.address] ~= nil then
    return
  end

  local owner = focused == window.address and previous_focused or focused
  local seen = { [window.address] = true }
  while owner and chooser_owner[owner] and not seen[owner] do
    seen[owner] = true
    owner = chooser_owner[owner]
  end
  chooser_owner[window.address] = owner ~= window.address and owner or nil

  -- A reload forgets the table; the tag lives on the chooser.
  if chooser_owner[window.address] then
    hl.dispatch(hl.dsp.window.tag({ tag = "+" .. CHOOSER_TAG .. owner, window = "address:" .. window.address }))
  end
end

local function recall_choosers()
  for _, window in ipairs(hl.get_windows()) do
    for _, tag in ipairs(window.tags or {}) do
      if tag:sub(1, #CHOOSER_TAG) == CHOOSER_TAG then
        chooser_owner[window.address] = tag:sub(#CHOOSER_TAG + 1)
      end
    end
  end
end

local function forget_window(window)
  local address = window and window.address
  if not address then
    return
  end

  if focused == address then
    focused = nil
  end
  if previous_focused == address then
    previous_focused = nil
  end
  lost_focus[address] = nil

  chooser_owner[address] = nil
  for chooser, owner in pairs(chooser_owner) do
    if owner == address then
      chooser_owner[chooser] = nil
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

-- Focus also lands on windows nobody picked: the one left when another closes
-- or is minimized, and the one last focused on a workspace switched to. Such a
-- window stays where it is among the others, as it does on Windows, where a
-- maximized window left with the focus hides nothing that was over it. These
-- are Hyprland's reasons for a workspace change, a special workspace toggled,
-- and a tiled, floating or grouped window gone.
local FELL = { [2048] = true, [4096] = true, [8192] = true, [16384] = true, [32768] = true }

-- The pointer passing over it with focus following the mouse is no pick either;
-- a click on it is, and before_click handles that.
local FOLLOWED_MOUSE = 1

-- A window minimized is moved to the store, and Hyprland then focuses the one
-- under where it was, giving a keybind as the reason.
local minimizing = false

local function on_moved(_, workspace)
  if workspace and workspace.name == "special:minimized" then
    minimizing = true
    hl.timer(function()
      minimizing = false
    end, { type = "oneshot", timeout = 1 })
  end
end

local function on_active(window, reason)
  if not maximized_on_floating_workspace(window) then
    return
  end

  -- Focus can pass through on its way to another window, as it does when one
  -- comes back from the dock, and only where it lands counts.
  local asked = asked_for_focus == window.address or FELL[reason] or reason == FOLLOWED_MOUSE or minimizing
  hl.timer(function()
    local active = hl.get_active_window()
    if not active or active.address ~= window.address or not maximized_on_floating_workspace(window) then
      return
    end

    if asked then
      keep_over(window)
    else
      bring_forward(window)
    end
  end, { type = "oneshot", timeout = 1 })
end

-- The dock brings a window forward by focusing it, and focusing the window
-- that has the focus already changes nothing Hyprland reports, so the dock
-- asks here too: `hyprctl eval 'o.bring_forward("0x…")'`. That call comes from
-- a process of its own and can arrive after the user has picked another window,
-- which then stays in front.
function o.bring_forward(address)
  local window, active = hl.get_window("address:" .. address), hl.get_active_window()
  if active and window and active.address == window.address and maximized_on_floating_workspace(window) then
    bring_forward(window)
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
  recall_choosers()

  hl.on("window.open", function(window)
    record_chooser(window)
    claim_opened(window)
    arrange({ window })
  end)

  hl.on("window.close", forget_window)

  -- A move is still being committed when this fires, and changing the window's
  -- floating state underneath it loses the move. Let it land first.
  hl.on("window.move_to_workspace", function(window, workspace)
    on_moved(window, workspace)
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
  hl.on("window.urgent", on_urgent)
  hl.on("window.active", on_active)
  hl.on("window.active", track_focus)
  for button = 272, 276 do
    hl.bind("mouse:" .. button, before_click, { non_consuming = true, ignore_mods = true })
  end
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
  hl.window_rule({ match = { class = "^(Hermes|com\\.nousresearch\\.hermes)$", title = "^Hermes HUD$" }, ["hyprbars:no_bar"] = true })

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
