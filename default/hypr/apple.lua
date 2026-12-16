if o.aarch64_apple() then
  -- GTK 4.24 defaults to the Vulkan renderer, which segfaults inside
  -- vkAcquireNextImageKHR(VK_NULL_HANDLE) after vkCreateSwapchainKHR fails
  -- with VK_ERROR_OUT_OF_DEVICE_MEMORY under Mesa's Honeykrisp memory reserve
  -- (omacom/omarchy#17932; upstream GTK still acquires after failed swapchain
  -- recreation in gdk/gdkvulkancontext.c:1189-1224, and the M1/M2 kernel
  -- backend lacks the reclaim flag from aurora-silicon/linux#3685 /
  -- aurora-silicon/mesa#1416). Default to GL on Apple Silicon until upstream
  -- GTK handles swapchain recreation failure cleanly. To choose another
  -- renderer, set GSK_RENDERER with hl.env in your Hyprland config, which
  -- loads after this.
  hl.env("GSK_RENDERER", "gl")
end
