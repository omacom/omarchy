-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/

local active_border_color = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 }
local inactive_border_color = "rgba(595959aa)"

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,

    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },

    resize_on_border = true,
    extend_border_grab_area = 8,
    hover_icon_on_border = true,
    -- Keep tearing off: async page flips fail with EINVAL on Intel i915 with
    -- fullscreen VRR, freezing fullscreen games until you switch workspaces.
    allow_tearing = false,
    layout = "dwindle",
  },

  decoration = {
    rounding = 0,

    shadow = {
      enabled = false,
    },

    blur = {
      enabled = false,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
      border_locked_active = active_border_color,
      border_locked_inactive = inactive_border_color,
    },

    groupbar = {
      font_size = 12,
      font_family = "monospace",
      font_weight_active = "ultraheavy",
      font_weight_inactive = "normal",
      indicator_height = 1,
      indicator_gap = 5,
      height = 22,
      gaps_in = 5,
      gaps_out = 0,
      text_color = "rgb(ffffff)",
      text_color_inactive = "rgba(ffffff90)",
      col = {
        active = "rgba(00000040)",
        inactive = "rgba(00000020)",
        locked_active = "rgba(00000040)",
        locked_inactive = "rgba(00000020)",
      },
      gradients = true,
      gradient_rounding = 0,
      gradient_round_only_edges = false,
    },
  },

  animations = {
    enabled = true,
  },
})

-- Default animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Speed is in tenths of a second. These are the animations from before #16889 with every
-- duration cut by a fifth: the 250ms motion-rules timings felt rushed, the originals a touch slow.
hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 4.31, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 3.03, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.28, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.19, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.38, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.17, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 2.42, bezier = "quick" })
hl.animation({ leaf = "fadeSwitch", enabled = false })
hl.animation({ leaf = "layers", enabled = true, speed = 3.05, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3.2, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.2, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.43, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.11, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = false })
-- Off so a monitor's first frames aren't zoomed in over the boot splash's last
-- one, which startup can hold on screen (below), and so off on hotplug too.
hl.animation({ leaf = "monitorAdded", enabled = false })

-- A monitor that took over the boot splash's last frame keeps it on screen
-- until the startup cover (shell/startup-cover.qml) is opaque, for 5 seconds
-- at most, instead of Hyprland's first frames ("The handoff to the desktop" in
-- docs/boot-splash.md). A running Hyprland an update reloads can predate the
-- option.
if hl.get_config("misc.startup_hold_layer") ~= nil then
  local hold_layer = (o and o.boot_locked and o.boot_locked())
    and "overlay:omarchy-splash"
    or "overlay:omarchy-background"
  hl.config({ misc = { startup_hold_layer = hold_layer } })
end

-- Nor does Hyprland's own cursor show over that frame or the cover: none until
-- the client under the pointer sets one or the pointer moves.
if hl.get_config("cursor.hide_at_startup") ~= nil then
  hl.config({ cursor = { hide_at_startup = true } })
end

hl.config({
  dwindle = {
    preserve_split = true,
    force_split = 2,
  },

  scrolling = {
    column_width = 0.49,
  },

  master = {
    new_status = "master",
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(000000)",
    disable_scale_notification = true,
    focus_on_activate = true,
    anr_missed_pings = 3,
    on_focus_under_fullscreen = 1,
    initial_workspace_tracking = 0,
    -- Keep VRR off: fullscreen VRR blanked some Intel and AMD displays on every
    -- fullscreen toggle and bounced fullscreen video back out.
    vrr = 0,
    -- Let a fresh shell re-acquire the session lock after the lock client
    -- died, so omarchy-restart-shell can recover the LOCK failsafe.
    allow_session_lock_restore = true,
    -- Don't chime on every terminal BEL (tab-completion misses, TUI alerts).
    -- During an upgrade the running compositor can predate this option.
    bell_sound = hl.get_config("misc.bell_sound") ~= nil and "none" or nil,
    -- Omarchy's session manager supervises Hyprland directly under systemd
    -- instead of wrapping it with start-hyprland.
    disable_watchdog_warning = hl.get_config("misc.disable_watchdog_warning") ~= nil and true or nil,
  },

  cursor = {
    hide_on_key_press = true,
    warp_on_change_workspace = 1,
    -- Omarchy configures cursor sizes via XCURSOR_SIZE/HYPRCURSOR_SIZE; syncing
    -- with GSettings synchronously D-Bus-activates gvfsd, gvfsd-fuse and
    -- dconf-service during Hyprland startup.
    sync_gsettings_theme = false,
  },

  render = {
    -- Keep HDR displays in SDR when a window goes fullscreen. Auto-switching
    -- left SDR content looking washed out on the Pro Display XDR.
    cm_auto_hdr = 0,
  },

  binds = {
    hide_special_on_workspace_change = true,
  },
})
