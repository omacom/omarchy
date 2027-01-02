# Internal microphone gain boost for the MacBookAir9,1 (Apple T2 Audio).
#
# On T2 Macs, t2bce_audio + apple-t2-audio-config expose the raw 3-channel
# 24-bit digital microphone array with no ALSA hardware capture-gain control.
# Measured on MacBookAir9,1, normal speech sits around -50 dBFS RMS / -35 dBFS
# peak (~25-30 dB below normal), which causes voice-activity detection (such as
# Superwhisper) to drop speech and leaves conferencing calls barely audible.
#
# Install a WirePlumber smart filter that transparently applies an 80 Hz
# high-pass filter, +24 dB clean gain, and a -1.5 dBFS lookahead limiter only
# when capturing from the built-in Apple T2 microphone, leaving headsets, USB,
# and Bluetooth microphones untouched.

pipewire_dir=${OMARCHY_MBA9_1_PIPEWIRE_DIR:-/etc/pipewire/pipewire.conf.d}

if omarchy-hw-pci 106b:1801 106b:1802 && omarchy-hw-match "^MacBookAir9,1$"; then
  echo "Detected MacBookAir9,1; configuring PipeWire microphone gain filter..."

  mkdir -p "$pipewire_dir"
  tmp_conf=$(mktemp "$pipewire_dir/.90-apple-t2-mic-boost.conf.XXXXXX")
  cat >"$tmp_conf" <<'CONF'
# Apple T2 (MacBookAir9,1) internal microphone software gain & limiter.
#
# Transparently inserts an 80 Hz high-pass filter, +24 dB gain, and a -1.5 dBFS
# lookahead brickwall limiter whenever an app captures from the built-in Apple
# T2 digital microphone.

context.modules = [
  { name = libpipewire-module-filter-chain
    flags = [ nofail ]
    args = {
      node.description = "Apple Internal Microphone (T2 Boosted)"
      media.name       = "Apple Internal Microphone (T2 Boosted)"
      filter.graph = {
        nodes = [
          {
            type    = builtin
            name    = hp
            label   = bq_highpass
            control = {
              "Freq" = 80.0
              "Q"    = 0.7071
            }
          }
          {
            type    = lv2
            name    = lim
            plugin  = "http://lsp-plug.in/plugins/lv2/limiter_mono"
            control = {
              "alr"   = 0
              "boost" = 0
              "g_in"  = 15.8489
              "th"    = 0.8414
            }
          }
        ]
        links = [
          { output = "hp:Out" input = "lim:in" }
        ]
        inputs  = [ "hp:In" ]
        outputs = [ "lim:out" ]
      }
      capture.props = {
        node.name           = "effect_input.apple_t2_mic_boost"
        node.description    = "Apple Internal Microphone (T2 Boost Input)"
        audio.channels      = 1
        audio.position      = [ MONO ]
        node.passive        = true
        node.pause-on-idle  = false
        node.dont-fallback  = true
        node.linger         = true
        state.restore-props = false
      }
      playback.props = {
        node.name           = "effect_output.apple_t2_mic_boost"
        node.description    = "Apple Internal Microphone (T2 Boosted)"
        media.class         = "Audio/Source"
        audio.channels      = 1
        audio.position      = [ MONO ]
        node.pause-on-idle  = false
        filter.smart        = true
        filter.smart.name   = "apple-t2-mic-boost"
        filter.smart.target = {
          alsa.card_name      = "Apple T2 Audio"
          device.profile.name = "HiFi: Mic: source"
        }
      }
    }
  }
]
CONF
  chmod 0644 "$tmp_conf"
  mv -f "$tmp_conf" "$pipewire_dir/90-apple-t2-mic-boost.conf"

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    omarchy-pkg-add lsp-plugins-lv2
  else
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add lsp-plugins-lv2
  fi
fi
