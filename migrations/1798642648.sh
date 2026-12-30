echo "Remove the OV08X40 camera relay on Samsung Galaxy Book6 Pro"

omarchy-hw-acpi-present SSLC2000 || exit 0
if omarchy-hw-acpi-present OVTI08F4; then
  exit 0
fi

done_marker=/var/lib/omarchy/migrations/1798642648-done
sleep_hook=/usr/lib/systemd/system-sleep/camera-sleep-hook

# pre_remove strips the invoking user's browser flags. Remember the repair
# before pacman runs so an interruption cannot strand that user's settings.
restore_flags=${OMARCHY_MIGRATION_STATE:-$HOME/.local/state/omarchy/migrations}/1798642648-camera

if [[ ! -e $done_marker ]]; then
  # post_remove unlinks this path even if an administrator replaced the hook.
  # Only the four versions shipped by intel-ipu7-camera are safe to remove.
  if [[ -e $sleep_hook || -L $sleep_hook ]]; then
    [[ -f $sleep_hook && ! -L $sleep_hook ]] || exit 0
    if pacman -Qo "$sleep_hook" &>/dev/null; then
      exit 0
    fi
    case $(sha256sum <"$sleep_hook") in
      6a99c873b1463978e12da360f8e1ef5c420a7751c72349dfb1ba471626e36dcc* | \
      d18bf0c77b9d7b16f2699d8a60ae158f740190cd1ef9c2f55f8ecb9dc95cc7b6* | \
      4983e6a5a175a91d00387463cf2fb69fd6ea7473f4bc057d442d447390250657* | \
      9a6fe073860324ee9bd810662cd1e94cbd62ad249301b19ef33ad81b7f84eb79*) ;;
      *) exit 0 ;;
    esac
  fi

  if omarchy-pkg-present intel-ipu7-camera; then
    pacman -Qttq intel-ipu7-camera &>/dev/null || exit 0
    mkdir -p "${restore_flags%/*}"
    touch "$restore_flags"
    omarchy-pkg-drop intel-ipu7-camera
    sudo install -Dm644 /dev/null "$done_marker"
  elif [[ -f $sleep_hook ]]; then
    sudo rm -f "$sleep_hook"
  fi
fi

if [[ -f $restore_flags ]]; then
  omarchy-chromium-add-feature WebRtcPipeWireCamera --include-brave
  rm -f "$restore_flags"
fi
