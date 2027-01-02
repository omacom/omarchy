echo "Give the Acer Aspire 14 AI (A14-11M) working speakers and microphones"

# See install/hardware/acer/fix-acer-aspire-14-ai-speakers.sh. The sound card
# comes with linux-omarchy-dtbs' Aspire 14 AI tree, so it comes up from the
# next boot. Migrations run once per user, so a later user finds the package
# installed and leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "Aspire A14-11M" || omarchy-pkg-present acer-aspire-14-ai-audio; then
  exit 0
fi

if ! LC_ALL=C pacman -Si acer-aspire-14-ai-audio >/dev/null 2>&1; then
  echo "Waiting for acer-aspire-14-ai-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add acer-aspire-14-ai-audio
