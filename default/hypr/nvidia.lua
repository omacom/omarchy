local paths = require("default.hypr.paths")

local nvidia = paths.omarchy_path .. "/bin/omarchy-hw-nvidia"
local nvidia_display = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-display"
local nvidia_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-gsp"
local nvidia_without_gsp = paths.omarchy_path .. "/bin/omarchy-hw-nvidia-without-gsp"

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

  local has_gsp = o.shell_succeeds(o.shell_quote(nvidia_gsp))
  if has_gsp or o.shell_succeeds(o.shell_quote(nvidia_without_gsp)) then
    -- libva-nvidia-driver's egl backend is broken on driver 525+ (including the
    -- 580xx branch for Maxwell/Pascal/Volta), and its direct backend does not
    -- require GSP firmware.
    hl.env("NVD_BACKEND", "direct")

    -- On hybrid laptops the display is wired to the iGPU, so forcing NVIDIA's
    -- VA-API/GLX drivers globally breaks Chromium-based browsers (black video).
    -- Only apply those when NVIDIA actually drives the display; non-GSP cards
    -- do not install libva-nvidia-driver by default, so leave LIBVA_DRIVER_NAME
    -- unset there and let libva auto-detect if installed.
    if o.shell_succeeds(o.shell_quote(nvidia_display)) then
      if has_gsp then
        hl.env("LIBVA_DRIVER_NAME", "nvidia")
      end
      hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    end
  end
end
