local paths = require("default.hypr.paths")

local nvidia = paths.omarchy_path .. "/bin/omarchy-hw-nvidia"
local nvidia_display = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-display"
local nvidia_egpu_drm_devices = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-egpu-drm-devices"
local nvidia_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-gsp"
local nvidia_without_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-without-gsp"

-- The detector prints nothing when it fails, and Hyprland reaps its own
-- children, so read its output rather than its exit status.
local function shell_output(command)
  local pipe = io.popen("( " .. command .. " ) 2>/dev/null")
  if not pipe then
    return nil
  end

  local output = (pipe:read("*a") or ""):gsub("%s+$", "")
  pipe:close()

  return output ~= "" and output or nil
end

-- These detectors read cached sysfs IDs rather than shelling out to lspci.
-- lspci reads PCI config space, which resumes a runtime-suspended GPU, and on a
-- hybrid laptop that wake alone outlasts Hyprland's 1.5s config reload budget.
if o.shell_succeeds(o.shell_quote(nvidia)) then
  -- GTK 4.16+ defaults to the Vulkan renderer, which leaves GTK4 apps
  -- (Nautilus, Loupe) as blank windows or crashing on NVIDIA machines, most
  -- reliably when GTK's Vulkan device isn't the GPU Hyprland composites on.
  -- The OpenGL renderer avoids that. To choose another renderer, set
  -- GSK_RENDERER with hl.env in your Hyprland config, which loads after this.
  hl.env("GSK_RENDERER", "gl")

  -- Monitors on an eGPU are otherwise rendered on the iGPU and copied over
  -- Thunderbolt every frame. Render on the eGPU instead, unless the user has
  -- already chosen their own devices. Aquamarine reads this when it opens the
  -- GPUs, which is after the config has loaded.
  local egpu_drm_devices = nil
  if not os.getenv("AQ_DRM_DEVICES") then
    egpu_drm_devices = shell_output(o.shell_quote(nvidia_egpu_drm_devices))
  end
  if egpu_drm_devices then
    hl.env("AQ_DRM_DEVICES", egpu_drm_devices)
  end

  -- On hybrid laptops the display is wired to the iGPU, so forcing NVIDIA's
  -- VA-API/GLX drivers globally breaks Chromium-based browsers (black video).
  -- Only apply those when NVIDIA actually drives the display, which an eGPU
  -- rendering the desktop does even though the iGPU was the boot display.
  local nvidia_is_display = egpu_drm_devices ~= nil or o.shell_succeeds(o.shell_quote(nvidia_display))
  if o.shell_succeeds(o.shell_quote(nvidia_gsp)) then
    hl.env("NVD_BACKEND", "direct")
    if nvidia_is_display then
      hl.env("LIBVA_DRIVER_NAME", "nvidia")
      hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    end
  elseif o.shell_succeeds(o.shell_quote(nvidia_without_gsp)) then
    hl.env("NVD_BACKEND", "egl")
    if nvidia_is_display then
      hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    end
  end
end
