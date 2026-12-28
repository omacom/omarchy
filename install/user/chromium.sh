# Chrome ships in the base packages, so it never goes through
# omarchy-install-browser, and fresh installs mark every migration as already
# applied. /etc/skel gives it its flags, but the native messaging hosts the
# bundled extensions talk to have to be registered here.
omarchy-install-chromium-copy-url
omarchy-install-chromium-ytdlp

# /etc/skel copies the shipped flags, which leave the hardware video encoder
# off; turn it on unless the GPU driver makes it break WebRTC key frames.
omarchy-install-video-encode

# Its first profile starts on the system title bar, for Omarchy's titlebar when
# it floats. A lock left in the profile directory by the image build reads as a
# running browser, so the next login gets the retry.
omarchy-install-chromium-system-title-bar >/dev/null ||
  omarchy-provision-next-boot add omarchy-install-chromium-system-title-bar
