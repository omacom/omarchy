-- Tiny (omarchy-system-tiny): Hyprland alone, for a machine with little
-- memory or one that gives its memory to one job, such as a local model.
-- Hyprland stays whole (hyprctl, keybindings, real windows, screenshots), but
-- without animations, blur or shadows, and without Xwayland: browsers,
-- Omarchy's apps and agents' tools are all Wayland. At start it shows its
-- background, the logo with TINY beneath it in the theme's colors
-- (omarchy-theme-set-tiny, from tiny.pam, made with ImageMagick from the
-- Omarchy font's logo glyph) and a status bar (omarchy-tiny-status: workspaces,
-- clock and battery), plus queued next-boot work and the power profile for AC
-- or battery (omarchy-powerprofiles-monitor); drive automount and user
-- start-ups stay off. On a laptop the display turns off after ten idle minutes.
-- Super+Space opens omarchy-tiny-launcher, a bar typed into over the status bar
-- that starts apps, runs omarchy commands, reboots, shuts down, logs out and
-- leaves Tiny.

local paths = require("default.hypr.paths")

local M = {}

local screen_off_minutes = 10

-- Whether this session is Tiny: OMARCHY_TINY, which omarchy-system-tiny
-- exports at login (default/uwsm/default) while Tiny is on.
function o.tiny()
  return os.getenv("OMARCHY_TINY") == "1"
end

-- Without the shell nothing turns a laptop's display off, so a minute's tick here
-- does, with no idle daemon. Lua sees no scroll events, so only typing or moving
-- the pointer counts; input.lua's *_enables_dpms turn it back on.
local function screen_off_when_idle()
  local stay_awake = paths.home .. "/.local/state/omarchy/indicators/stay-awake"
  local idle_minutes, typed, last_cursor = 0, false, hl.get_cursor_pos()

  local function displays_lit()
    for _, monitor in ipairs(hl.get_monitors()) do
      if monitor.dpms_status then
        return true
      end
    end
    return false
  end

  local function held_awake()
    local file = io.open(stay_awake, "r")
    if file then
      file:close()
      return true
    end
    for _, window in ipairs(hl.get_windows()) do
      if window.inhibiting_idle then
        return true
      end
    end
    return false
  end

  -- The key that wakes the display only wakes it: this submap's catchall keeps it
  -- from the focused window (Enter would reach a terminal), then resets.
  hl.define_submap("screen-off", "reset", function()
    hl.bind("catchall", hl.dsp.no_op(), { ignore_mods = true, locked = true, dont_inhibit = true })
  end)

  -- Before keybinds and the wake: lit already means the pointer woke it, so the
  -- key is the app's. A click after a pointer wake is still swallowed, once.
  local function give_keys_back()
    if hl.get_current_submap() == "screen-off" and displays_lit() then
      hl.dispatch(hl.dsp.submap("reset"))
    end
  end

  hl.on("input.keyboard.key", function()
    typed = true
    give_keys_back()
  end)

  hl.timer(function()
    give_keys_back()

    local cursor = hl.get_cursor_pos()
    local moved = cursor and last_cursor and (cursor.x ~= last_cursor.x or cursor.y ~= last_cursor.y)
    last_cursor = cursor
    if typed or moved or held_awake() then
      typed, idle_minutes = false, 0
      return
    end

    idle_minutes = idle_minutes + 1
    if idle_minutes == screen_off_minutes then
      hl.dispatch(hl.dsp.dpms({ action = "disable" }))
      hl.dispatch(hl.dsp.submap("screen-off"))
    elseif idle_minutes > screen_off_minutes and displays_lit() then
      -- Lit again without input, such as by a monitor plugged in: start over.
      idle_minutes = 0
    end
  end, { timeout = 60 * 1000, type = "repeat" })
end

if o.tiny() then
  -- default/uwsm/default sets it at login when the machine has a battery.
  if os.getenv("OMARCHY_TINY_BATTERY") == "1" then
    screen_off_when_idle()
  end

  -- Tiny has no shell to take global shortcuts, so bindings run their commands
  -- directly (volume and brightness keys still work, without the OSD).
  o.shell_shortcuts = false

  -- Tiny starts nothing at login beyond its own handler below, user start-ups
  -- included.
  function o.exec_on_start() end

  -- Launch directly into a systemd scope instead of uwsm-app, which starts
  -- wayland-wm-app-daemon (~17 MiB of Python) and leaves it resident.
  function o.launch(command)
    return "systemd-run --user --scope --slice=app-graphical.slice --collect --quiet --same-dir -- " .. command
  end

  hl.config({
    xwayland = {
      enabled = false,
    },
    -- Skip syncing the xcursor theme with GSettings, which otherwise
    -- D-Bus-activates gvfsd, gvfsd-fuse and dconf-service at Hyprland startup.
    cursor = {
      sync_gsettings_theme = false,
    },
  })

  hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("omarchy-provision-next-boot")
    hl.exec_cmd("omarchy-theme-set-tiny")
    hl.exec_cmd(o.launch("omarchy-tiny-status"))
    -- The shell switches the power profile between AC and battery; Tiny has
    -- no shell, so a small UPower watcher does it.
    hl.exec_cmd(o.launch("omarchy-powerprofiles-monitor"))
  end)
end

-- Lighter look after looknfeel and the theme, and before ~/.config/hypr.
function M.apply()
  if o.tiny() then
    -- The menu and the app launcher are the shell's; Tiny's launcher takes
    -- their keys. Run again while open, it closes.
    if _G.omarchy_default_bindings ~= false then
      o.rebind("SUPER + SPACE", "Apps", "omarchy-tiny-launcher")
      o.rebind("SUPER + ALT + SPACE", "Apps", "omarchy-tiny-launcher")
    end
    require("default.hypr.toggles.no-animations")
    -- Tiny starts no shell, so its startup cover never appears; don't hold the
    -- boot splash's last frame waiting for it.
    if hl.get_config("misc.startup_hold_layer") ~= nil then
      hl.config({ misc = { startup_hold_layer = "" } })
    end
  end
end

return M
