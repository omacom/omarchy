echo "Keep Chromium's hardware video encoder on, except on AMD GPUs where it breaks WebRTC key frames"

# The shipped flags now leave the encoder off so a flags file copied on any GPU
# starts safe. Turn it back on where Chromium's VA-API H.264 encoder writes
# valid key frames, and strip it from AMD installs that got it while it was on.
omarchy-install-video-encode
