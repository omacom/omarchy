echo "Disable Chromium hardware video encoding (AcceleratedVideoEncoder)"

# PR #20376 enabled AcceleratedVideoEncoder (disabled by default in Chromium on
# Linux), which crashes the GPU process with SIGTRAP on Intel VA-API
# (crbug.com/539219223) and breaks WebRTC H.264 encoding on AMD radeonsi.
# Keep hardware video decoding enabled and leave read-only dotfiles non-fatal.
"$OMARCHY_PATH/bin/omarchy-chromium-remove-feature" AcceleratedVideoEncoder || true
