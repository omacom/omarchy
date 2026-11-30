local paths = require("default.hypr.paths")

local nvidia = paths.omarchy_path .. "/bin/omarchy-hw-nvidia"
local nvidia_display = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-display"
local nvidia_output = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-output"
local nvidia_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-gsp"
local nvidia_without_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-without-gsp"

local nvidia_drives_display = false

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

  -- On hybrid laptops the display is wired to the iGPU, so forcing NVIDIA's
  -- VA-API/GLX drivers globally breaks Chromium-based browsers (black video).
  -- Only apply those when NVIDIA actually drives the display.
  local nvidia_is_display = o.shell_succeeds(o.shell_quote(nvidia_display))
  -- Fullscreen scanout also cares about a monitor wired to NVIDIA on a laptop
  -- that boots on its iGPU, such as an external monitor on the HDMI port. The
  -- check runs at config load, so plugging a monitor in later needs a reload.
  nvidia_drives_display = nvidia_is_display or o.shell_succeeds(o.shell_quote(nvidia_output))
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

-- Read by looknfeel.lua, which loads after this and picks the scanout mode.
return { drives_display = nvidia_drives_display }
