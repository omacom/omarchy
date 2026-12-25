-- Omarchy Cloud (omarchy-cloud-headless.service): standalone headless Hyprland
-- session for cloud VMs and remote servers accessed over gliff. Hyprland stays
-- whole (hyprctl, keybindings, real windows, screenshots), without animations,
-- blur, shadows, Xwayland, or Quickshell. At start it shows its background, the
-- logo with CLOUD beneath it in the theme's colors (omarchy-theme-set-cloud,
-- from cloud.pam) and the lean status bar (omarchy-tiny-status); drive
-- automount, power-profiles monitoring, and desktop autostarts stay off.
-- Super+Space opens omarchy-tiny-launcher.

local M = {}

-- Whether this session is Omarchy Cloud: OMARCHY_CLOUD=1 exported by
-- omarchy-cloud-headless.
function o.cloud()
  return os.getenv("OMARCHY_CLOUD") == "1"
end

if o.cloud() then
  -- Cloud runs no shell to take global shortcuts, so bindings run directly.
  o.shell_shortcuts = false

  -- Cloud starts nothing at login beyond its own handler below.
  function o.exec_on_start() end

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
    hl.exec_cmd("omarchy-system-session finalize")
    hl.exec_cmd("omarchy-provision-next-boot")
    hl.exec_cmd("omarchy-theme-set-cloud")
    hl.exec_cmd(o.launch("omarchy-tiny-status"))
  end)
end

-- Lean Cloud look after looknfeel and the theme, and before ~/.config/hypr.
function M.apply()
  if o.cloud() then
    if _G.omarchy_default_bindings ~= false then
      o.rebind("SUPER + SPACE", "Apps", "omarchy-tiny-launcher")
      o.rebind("SUPER + ALT + SPACE", "Apps", "omarchy-tiny-launcher")
    end
    require("default.hypr.toggles.no-animations")
    -- Give a vkms output pinned by omarchy-cloud-headless a crisp 1080p scale-1
    -- default (~/.config/hypr/monitors.lua still wins if the user overrides it).
    local cloud_output = os.getenv("OMARCHY_CLOUD_OUTPUT")
    if cloud_output and cloud_output ~= "" then
      hl.monitor({ output = cloud_output, mode = "1920x1080@60", position = "0x0", scale = 1 })
      hl.env("GDK_SCALE", "1")
    end
    if hl.get_config("misc.startup_hold_layer") ~= nil then
      hl.config({ misc = { startup_hold_layer = "" } })
    end
  end
end

return M
