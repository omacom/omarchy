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
-- start-ups stay off. Super+Space opens
-- omarchy-tiny-launcher, a bar typed into over the status bar that starts
-- apps, runs omarchy commands, reboots, shuts down, logs out and leaves Tiny.

local M = {}

-- Whether this session is Tiny: OMARCHY_TINY, which omarchy-system-tiny
-- exports at login (default/uwsm/default) while Tiny is on.
function o.tiny()
  return os.getenv("OMARCHY_TINY") == "1"
end

if o.tiny() then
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
