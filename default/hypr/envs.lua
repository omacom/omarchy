local paths = require("default.hypr.paths")

-- Gum styling in ANSI palette colors, so it follows the terminal's theme.
require("default.hypr.gum")

-- Cursor size.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Restore the chosen cursor theme before clients inherit the session environment.
local cursor_file = io.open(paths.home .. "/.local/state/omarchy/current/cursors.theme", "r")
if cursor_file then
  local theme = cursor_file:read("*l") or ""
  cursor_file:close()
  if #theme <= 100 and theme:match("^%w[%w%._%+%-]*$") then
    hl.env("XCURSOR_THEME", theme)
    hl.env("HYPRCURSOR_THEME", theme)
  end
end

-- Force all apps to use Wayland.
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qtengine")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Allow better support for screen sharing (Google Meet, Discord, etc).
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Use XCompose file.
hl.env("XCOMPOSEFILE", paths.home .. "/.XCompose")

-- hyprctl setenv doesn't reach keybind dispatcher env; use hl.env.
hl.env("OMARCHY_PATH", paths.omarchy_path)

local bin_dir = paths.omarchy_path .. "/bin"
local kept = {}
for entry in (os.getenv("PATH") or "/usr/local/bin:/usr/bin"):gmatch("[^:]+") do
  if entry ~= bin_dir then table.insert(kept, entry) end
end
table.insert(kept, 1, bin_dir)
hl.env("PATH", table.concat(kept, ":"))

-- Let RADV expose Vulkan video decode on AMD GPUs where Mesa marks it
-- experimental: UVD (GFX6-9) and VCN with older firmware. Mesa enables decode
-- by default only where the decode queue can write memory, which relies on
-- PCIe atomics and is needed to pass conformance for events set on the video
-- queue. Playback doesn't use those. Without decode, mpv's Vulkan output falls
-- back to vaapi-copy. Only RADV reads this, and it changes nothing where
-- decode is already on.
hl.env("RADV_EXPERIMENTAL", "video_decode")

-- Hardware-specific environment.
require("default.hypr.nvidia")

hl.config({
  xwayland = {
    force_zero_scaling = true,
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})

-- Start XWayland on demand when the first X11 client connects, and attach a
-- running fcitx5 once it comes up. Guarded because a running Hyprland reloaded
-- during an update can predate xwayland:lazy.
if hl.get_config("xwayland.lazy") ~= nil then
  hl.config({ xwayland = { lazy = true } })
  hl.on("xwayland.ready", function(display)
    if type(display) == "string" and display:match("^:%d+$") then
      hl.exec_cmd(
        "busctl --user --auto-start=no call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 OpenX11Connection s "
          .. display
      )
    end
  end)
end
