echo "Stop enabling Chromium hardware video encoding by default"

# Read-only or malformed user overrides must not hold up later migrations.
"$OMARCHY_PATH/bin/omarchy-chromium-remove-feature" AcceleratedVideoEncoder || (( $? == 3 ))
