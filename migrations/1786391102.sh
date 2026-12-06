echo "Restore the internal speakers on pre-T2 MacBooks with the Cirrus CS8409 bridge"

# The install-time leaf only reaches machines set up after it shipped. Existing
# installs keep the stock codec bound, which stays silent, and from 7.3 the
# packaged driver no longer builds at all. The leaf is idempotent (leaves a
# patched source alone) and exits non-zero while the driver is still missing, so
# this migration stays pending and is retried instead of recorded as done.
sudo bash "$OMARCHY_PATH/install/hardware/apple/fix-snd-hda-macbookpro.sh"
