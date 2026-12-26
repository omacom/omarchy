# Install MIPI camera support for Intel IPU3 Surfaces

# Older Intel Surfaces, including the Surface Pro 5 and Surface Pro 6, use
# IPU3. The CIO2 and ImgU drivers expose raw Bayer nodes that apps cannot use
# as a webcam. libcamera composes them into a camera, and pipewire-libcamera
# puts that in front of applications.
#
# Limit this to Microsoft Surfaces. Other machines can have an IPU3 controller
# without being part of the Surface camera setup this change is for.
#
# Do not enable Chromium's WebRtcPipeWireCamera flag here. That flag is a
# separate decision, and on IPU3 only one of the two cameras can stream at a
# time.
if omarchy-hw-surface && omarchy-hw-intel-ipu3; then
  # The plugins require specific library versions. Mixing them with providers like libcamera-git can block every later migration.
  for pkg in libcamera pipewire-libcamera gst-plugin-libcamera pipewire; do
    if provider=$(pacman -Qq -- "$pkg" 2>/dev/null) && [[ $provider != $pkg ]]; then
      echo "Keeping the existing camera stack because $provider provides $pkg"
      return 0
    fi
  done

  omarchy-pkg-add libcamera pipewire-libcamera gst-plugin-libcamera
fi
