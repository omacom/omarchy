-- Minimal Hyprland config for the login screen (default/splash/greeter):
-- it runs the Quickshell greeter and exits once the greeter has handed greetd
-- the session to start, or has died, so greetd can start the session or a new
-- greeter.

-- Hyprland applies neither the connector's DRM panel orientation nor, for a
-- turned output, the matching touch transform. default/splash/greeter asks the
-- boot splash's daemon for the panel orientation, one NAME<TAB>TRANSFORM line
-- per connected output that needs one, so a portrait panel's login screen is
-- upright and its targets are hit where they are shown.
local rotations = {}
local touch_transform
for line in (os.getenv("OMARCHY_PANEL_ROTATION") or ""):gmatch("[^\n]+") do
  local output, transform = line:match("^(%S+)%s+(%d)$")
  transform = tonumber(transform)
  if output and transform then
    rotations[#rotations + 1] = { output = output, transform = transform }
    -- One touch transform serves every touch device, so only set it when the
    -- turned outputs agree; with two panels turned differently there is no
    -- single right answer to guess.
    if touch_transform == nil then
      touch_transform = transform
    elseif touch_transform ~= transform then
      touch_transform = false
    end
  end
end

-- The layouts default/splash/layouts orders for the password (the greeter
-- exports them), the one it starts in first, and no compose, Caps Lock or
-- layout shortcut options: Splash.qml's keyboard button and Shift+Tab switch.
local input = {
  kb_layout = os.getenv("OMARCHY_SPLASH_XKBLAYOUT") or "us",
  kb_variant = os.getenv("OMARCHY_SPLASH_XKBVARIANT") or "",
  kb_options = "",
}

if touch_transform and touch_transform ~= 0 then
  input.touchdevice = { transform = touch_transform }
end

hl.config({
  input = input,

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(000000)",
    force_default_wallpaper = 0,
    -- default/splash/greeter runs Hyprland without start-hyprland on purpose.
    disable_watchdog_warning = true,
    -- ui/greeter.qml turns the displays off when nobody is typing.
    key_press_enables_dpms = true,
    mouse_move_enables_dpms = true,
  },

  animations = {
    enabled = false,
  },

  -- The login screen only runs native Wayland Quickshell.
  xwayland = {
    enabled = false,
  },

  -- No pointer, as at the boot splash, until it moves with the password field
  -- up, for the field's eye (ui/greeter.qml turns it on); it hides again once
  -- it rests or a key is typed.
  cursor = {
    invisible = true,
    inactive_timeout = 3,
    hide_on_key_press = true,
  },

  -- Hyprland's own update and donation screens would open over the login
  -- screen. The session turns them off in default/hypr/envs.lua, which this
  -- config never loads.
  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})

-- Hyprland does not apply the connector's DRM panel orientation. default/splash/
-- greeter asks the boot splash's daemon for it, so a portrait panel's login
-- screen is upright like the splash before it.
for _, rotation in ipairs(rotations) do
  hl.monitor({ output = rotation.output, transform = rotation.transform })
end

-- A monitor that took over the boot splash's last frame keeps it on screen
-- until the greeter's window (ui/Splash.qml) is opaque, as the desktop session
-- does for its startup cover (default/hypr/looknfeel.lua). A Hyprland without
-- the option, until Omarchy's lands, would show an error for it.
if hl.get_config("misc.startup_hold_layer") ~= nil then
  hl.config({ misc = { startup_hold_layer = "overlay:omarchy-splash" } })
end

hl.on("hyprland.start", function()
  hl.exec_cmd("QT_QPA_PLATFORM=wayland quickshell --path /usr/share/omarchy/default/splash/ui/greeter.qml; hyprctl dispatch 'hl.dsp.exit()'")
end)
