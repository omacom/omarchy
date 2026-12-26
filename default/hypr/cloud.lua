-- Omarchy Cloud (omarchy-cloud-headless.service): headless VM overrides for
-- Hyprland on vkms/gliff. Orthogonal to Tiny vs. Full (Quickshell): Cloud
-- defaults to Tiny and switches to Full with `omarchy system tiny off`.

local M = {}

-- Whether this session is Omarchy Cloud: OMARCHY_CLOUD=1 exported by
-- omarchy-cloud-headless.
function o.cloud()
  return os.getenv("OMARCHY_CLOUD") == "1"
end

-- Headless display defaults after looknfeel and the theme, and before ~/.config/hypr.
function M.apply()
  if o.cloud() then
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
