# The MacBookPro11,4 takes seconds per CPU to bring its non-boot CPUs
# back when resuming from deep sleep, so the screen stays black long after the
# lid opens. A sleep hook takes those CPUs offline before sleep and brings them
# back once the system is running again.
if omarchy-hw-match "MacBookPro11,4"; then
  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/apple-fast-resume" \
    /usr/lib/systemd/system-sleep/apple-fast-resume
fi
