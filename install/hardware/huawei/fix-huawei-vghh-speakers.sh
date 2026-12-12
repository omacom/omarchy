# Speakers for the Huawei VGHH-XX (Core Ultra 7 155H, Conexant CX11970 with
# three FS2119 amplifiers).
#
# Stock Linux plays all four speakers as one quiet, thin stereo pair. The
# package sets the amplifiers up as Windows does, splits woofers and tweeters
# onto their own channels, and runs the card in Pro Audio mode. It runs before
# speaker-tuning.sh, whose tuning for this laptop needs the four-channel sink.

if omarchy-hw-x86 && omarchy-hw-match "VGHH-XX"; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add huawei-vghh-audio
fi
