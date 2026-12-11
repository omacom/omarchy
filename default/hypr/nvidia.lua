local paths = require("default.hypr.paths")

local nvidia = paths.omarchy_path .. "/bin/omarchy-hw-nvidia"
local nvidia_display = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-display"
local nvidia_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-gsp"
local nvidia_without_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-without-gsp"

-- The detectors read cached sysfs IDs and connector state, so they do not wake
-- an offload GPU.
if o.shell_succeeds(o.shell_quote(nvidia)) then
  -- GTK 4.16+ defaults to the Vulkan renderer, which leaves GTK4 apps
  -- (Nautilus, Loupe) as blank windows or crashing on NVIDIA machines, most
  -- reliably when GTK's Vulkan device isn't the GPU Hyprland composites on.
  -- The OpenGL renderer avoids that. To choose another renderer, set
  -- GSK_RENDERER with hl.env in your Hyprland config, which loads after this.
  hl.env("GSK_RENDERER", "gl")

  -- All NVIDIA driver hints are session-wide and must follow the display
  -- decision, including NVD_BACKEND.
  if o.shell_succeeds(o.shell_quote(nvidia_display)) then
    if o.shell_succeeds(o.shell_quote(nvidia_gsp)) then
      hl.env("NVD_BACKEND", "direct")
      hl.env("LIBVA_DRIVER_NAME", "nvidia")
      hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    elseif o.shell_succeeds(o.shell_quote(nvidia_without_gsp)) then
      hl.env("NVD_BACKEND", "egl")
      hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    end
  end
end
