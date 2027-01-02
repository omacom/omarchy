#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

# nmcli translates its state words, so it answers in German unless asked for C.
cat >"$stub_bin/nmcli" <<'SH'
#!/bin/bash
[[ -z ${NM_STATUS:-} ]] || exit "$NM_STATUS"
if [[ ${LC_ALL:-} != "C" ]]; then
  printf 'aktiviert:aktiviert\nwifi:verbunden\n'
elif [[ $* == *general ]]; then
  echo "${NM_RADIOS:-enabled:enabled}"
else
  printf 'ethernet:connected\n%b' "${NM_WIFI:-wifi:connected\n}"
fi
SH

# Units named in SHIPPED come from a package; anything else was made here. An
# instance's file is its template's, as systemd reports it.
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
case "$*" in
  "is-active --quiet bluetooth.service") exit 0 ;;
  list-units*) printf '%b' "${FAILED_UNITS:-}" ;;
  "show -p FragmentPath --value "*)
    unit=${!#}
    [[ $unit == *@* ]] && unit="${unit%%@*}@.${unit##*.}"
    if [[ " ${SHIPPED:-} " == *" $unit "* ]]; then
      echo "/usr/lib/systemd/system/$unit"
    else
      echo "/etc/systemd/system/$unit"
    fi
    ;;
esac
SH

cat >"$stub_bin/bluetoothctl" <<'SH'
#!/bin/bash
case $1 in
  list) printf 'Waiting to connect to bluetoothd...\nController AA:BB:CC:DD:EE:FF machine [default]\n' ;;
  show) echo "Powered: ${BT_POWERED:-yes}" ;;
esac
SH

# The host's own names must not decide what the report says.
cat >"$stub_bin/uname" <<'SH'
#!/bin/bash
if [[ $1 == "-n" ]]; then
  echo testhost.example.com
else
  echo 7.2.15-5-omarchy
fi
SH
cat >"$stub_bin/id" <<'SH'
#!/bin/bash
echo "${ID_USER:-tester}"
SH

cat >"$stub_bin/pactl" <<'SH'
#!/bin/bash
case "$*" in
  info) exit 0 ;;
  "list short sinks") printf '%b' "${PA_SINKS:-}" ;;
  "list short sources") printf '%b' "${PA_SOURCES:-}" ;;
  # The same nodes as JSON; a third column is the node's ALSA card.
  "-f json list sinks" | "-f json list sources")
    [[ -z ${PA_JSON_STATUS:-} ]] || exit "$PA_JSON_STATUS"
    if [[ -n ${PA_JSON_RAW:-} ]]; then
      printf '%s' "$PA_JSON_RAW"
      exit 0
    fi
    nodes=${PA_SINKS:-}
    [[ $* == *sources ]] && nodes=${PA_SOURCES:-}
    printf '%b' "$nodes" | jq -R 'split("\t") | {name: .[1], properties: {"alsa.card": (.[2] // "")}}' | jq -s .
    ;;
  "-f json list cards") printf '%s' "${PA_CARDS:-[]}" ;;
esac
SH

# PipeWire's object graph, including ports of nodes WirePlumber hid from pactl.
# PW_DUMP_STATUS is its exit when it cannot answer.
cat >"$stub_bin/pw-dump" <<'SH'
#!/bin/bash
[[ -z ${PW_DUMP_STATUS:-} ]] || exit "$PW_DUMP_STATUS"
printf '%s' "${PW_DUMP:-[]}"
SH

cat >"$stub_bin/omarchy-hw-software-rendering" <<'SH'
#!/bin/bash
echo "${RENDERER:-Mesa Intel(R) Graphics}"
exit "${RENDERING:-1}"
SH

cat >"$stub_bin/omarchy-hw-vm" <<'SH'
#!/bin/bash
[[ -n ${VM:-} ]]
SH

for name in omarchy-version omarchy-version-channel omarchy-hw-platform lscpu; do
  printf '#!/bin/bash\necho stub\n' >"$stub_bin/$name"
done
chmod +x "$stub_bin"/*

new_root() {
  fake=$(mktemp -d "$test_tmp/root.XXXXXX")
  mkdir -p "$fake/sys/class/net" "$fake/sys/class/rfkill" "$fake/sys/class/bluetooth" "$fake/sys/class/drm" \
    "$fake/sys/class/input" "$fake/sys/class/power_supply" "$fake/sys/class/dmi/id" "$fake/sys/bus/pci/devices" \
    "$fake/sys/bus/usb/devices" "$fake/proc/asound" "$fake/run/udev/data" "$fake/dev/dri"
  printf '3\n' >"$fake/sys/class/dmi/id/chassis_type"
  touch "$fake/dev/dri/card0"
}

# A PCI device: path, class, vendor:device, and the driver bound to it, if any.
pci() {
  local dir=$fake/sys/bus/pci/devices/$1
  mkdir -p "$dir"
  printf '%s\n' "$2" >"$dir/class"
  printf '0x%s\n' "${3%%:*}" >"$dir/vendor"
  printf '0x%s\n' "${3##*:}" >"$dir/device"
  [[ -z ${4:-} ]] || ln -s "/sys/bus/pci/drivers/$4" "$dir/driver"
}

# Sound card N registered under a PCI controller, as snd_hda_intel does.
sound_card() {
  mkdir -p "$fake/sys/bus/pci/devices/$1/sound/card$2" "$fake/sys/class/sound/card$2"
  ln -s "$fake/sys/bus/pci/devices/$1" "$fake/sys/class/sound/card$2/device"
}

make_laptop() {
  mkdir -p "$fake/proc/acpi/button/lid/LID0"
  printf 'state:      %s\n' "${1:-open}" >"$fake/proc/acpi/button/lid/LID0/state"
  printf '10\n' >"$fake/sys/class/dmi/id/chassis_type"
}

# A German session, so a dropped LC_ALL=C shows.
rollcall() {
  LC_ALL=de_DE.UTF-8 OMARCHY_ROLLCALL_ROOT=$fake PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-rollcall" --json "$@" 2>/dev/null
}

# Prints "<result>: <detail>" for one check.
outcome() {
  rollcall "$@" | jq -r '.checks[0] | "\(.result): \(.detail)"'
}

expect() {
  local description=$1 expected=$2 actual=$3
  [[ $actual == $expected ]] || fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

# Wi-Fi
new_root
mkdir -p "$fake/sys/class/net/wlan0/wireless"
pci 0000:00:14.3 0x028000 8086:a840 iwlwifi
ln -s "$fake/sys/bus/pci/devices/0000:00:14.3" "$fake/sys/class/net/wlan0/device"

expect "Wi-Fi NetworkManager has connected passes, named by its driver" "pass: connected (iwlwifi)" "$(outcome wifi)"
expect "a Wi-Fi adapter on but not connected still works" "pass: on, not connected (iwlwifi)" "$(NM_WIFI='wifi:disconnected\n' outcome wifi)"
expect "a Wi-Fi adapter NetworkManager calls unavailable fails" "fail: NetworkManager reports the adapter unavailable (iwlwifi)" "$(NM_WIFI='wifi:unavailable\n' outcome wifi)"
expect "an unmanaged second interface does not hide an unavailable one" "fail: NetworkManager reports the adapter unavailable (iwlwifi)" \
  "$(NM_WIFI='wifi:unmanaged\nwifi:unavailable\n' outcome wifi)"
expect "Wi-Fi turned off in NetworkManager is skipped" "skip: turned off in NetworkManager" "$(NM_RADIOS=disabled:enabled NM_WIFI='wifi:unavailable\n' outcome wifi)"
expect "a NetworkManager that does not answer fails" "fail: NetworkManager did not answer (iwlwifi)" "$(NM_STATUS=124 outcome wifi)"
expect "a timeout does not mean the adapter is missing" "none" "$(NM_STATUS=124 rollcall wifi | jq -r '.checks[0].reason // "none"')"
expect "no NetworkManager at all is skipped" "skip: NetworkManager is not running" "$(NM_STATUS=8 outcome wifi)"

mkdir -p "$fake/sys/class/rfkill/rfkill0"
printf 'wlan\n' >"$fake/sys/class/rfkill/rfkill0/type"
printf '1\n' >"$fake/sys/class/rfkill/rfkill0/soft"
printf '0\n' >"$fake/sys/class/rfkill/rfkill0/hard"
expect "Wi-Fi the user turned off is skipped, not failed" "skip: turned off" "$(NM_WIFI='wifi:unavailable\n' outcome wifi)"

new_root
make_laptop
expect "a laptop with no Wi-Fi at all fails" "fail: the laptop reports no Wi-Fi adapter" "$(outcome wifi)"
expect "a laptop without Wi-Fi reports the missing interface" "no-interface" "$(rollcall wifi | jq -r '.checks[0].reason // "none"')"
expect "a laptop with no Bluetooth at all fails" "fail: the laptop reports no Bluetooth controller" "$(outcome bluetooth)"
mkdir -p "$fake/sys/class/rfkill/rfkill0"
printf 'wlan\n' >"$fake/sys/class/rfkill/rfkill0/type"
printf '1\n' >"$fake/sys/class/rfkill/rfkill0/soft"
printf '1\n' >"$fake/sys/class/rfkill/rfkill0/hard"
expect "a hardware switch that keeps the interface from appearing is a skip" "skip: turned off by a hardware switch" "$(outcome wifi)"

new_root
pci 0000:00:14.3 0x028000 8086:a840
expect "a Wi-Fi card on the bus with no driver fails rather than skipping" "fail: Wi-Fi card 8086:a840 (no driver) has no wireless interface" "$(outcome wifi)"
expect "a driverless card reports the missing interface" "no-interface" "$(rollcall wifi | jq -r '.checks[0].reason // "none"')"
new_root
pci 0000:01:00.0 0x028000 17cb:1107 ath12k_pci
expect "a bound Wi-Fi driver whose firmware never loaded fails" "fail: Wi-Fi card 17cb:1107 (ath12k_pci) has no wireless interface" "$(outcome wifi)"

# Bluetooth
new_root
mkdir -p "$fake/sys/class/bluetooth/hci0/device"
ln -s /sys/bus/usb/drivers/btusb "$fake/sys/class/bluetooth/hci0/device/driver"
expect "a powered Bluetooth controller passes, with no address in the report" "pass: powered (btusb)" "$(outcome bluetooth)"
expect "an unblocked controller that never powered up fails" "fail: a controller is not blocked but did not power up (btusb)" "$(BT_POWERED=no outcome bluetooth)"

mkdir -p "$fake/sys/class/rfkill/rfkill1"
printf 'bluetooth\n' >"$fake/sys/class/rfkill/rfkill1/type"
printf '1\n' >"$fake/sys/class/rfkill/rfkill1/soft"
expect "Bluetooth blocked the way omarchy-bluetooth-power turns it off is skipped" "skip: turned off" "$(BT_POWERED=no outcome bluetooth)"

new_root
mkdir -p "$fake/sys/bus/usb/devices/1-10" "$fake/sys/bus/usb/devices/1-10:1.0"
printf '8087\n' >"$fake/sys/bus/usb/devices/1-10/idVendor"
printf '0033\n' >"$fake/sys/bus/usb/devices/1-10/idProduct"
printf 'e0\n' >"$fake/sys/bus/usb/devices/1-10:1.0/bInterfaceClass"
printf '01\n' >"$fake/sys/bus/usb/devices/1-10:1.0/bInterfaceSubClass"
printf '01\n' >"$fake/sys/bus/usb/devices/1-10:1.0/bInterfaceProtocol"
expect "a USB Bluetooth adapter with no controller fails" "fail: Bluetooth adapter 8087:0033 (no driver) has no controller" "$(outcome bluetooth)"

# Audio
new_root
pci 0000:01:00.0 0x030000 1002:13c0 amdgpu
pci 0000:01:00.1 0x040300 1002:1640 snd_hda_intel
sound_card 0000:01:00.1 0
printf '00-03: HDMI 0 : HDMI 0 : playback 1\n' >"$fake/proc/asound/pcm"
printf ' 0 [Generic        ]: HDA-Intel - HD-Audio Generic\n' >"$fake/proc/asound/cards"
expect "a desktop with only a graphics card's HDMI audio is skipped" "skip: no speaker or headphone output found" "$(outcome audio-output)"

# An AMD APU's analog controller shares the GPU's slot as function 6.
pci 0000:01:00.6 0x040300 1022:15e3 snd_hda_intel
expect "an onboard controller that registered no sound card fails, HDMI elsewhere or not" "fail: audio controller 1022:15e3 (snd_hda_intel) has no sound card" "$(outcome audio-output)"

sound_card 0000:01:00.6 1
printf '01-00: SN6140 Analog : SN6140 Analog : playback 1 : capture 1\n' >>"$fake/proc/asound/pcm"
expect "a desktop output PipeWire has not opened is skipped: its jack may be empty" "skip: PipeWire has no speaker or headphone output open; nothing plugged in? (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.1.hdmi-stereo\n' outcome audio-output)"
expect "an analog sink in PipeWire passes" "pass: 1 in PipeWire (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.1.hdmi-stereo\n57\talsa_output.pci-0000_01_00.6.analog-stereo\n' outcome audio-output)"

make_laptop
expect "a laptop's dead speakers are not excused by a graphics card's HDMI sink" "fail: PipeWire has not opened the built-in speaker or headphone output (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.1.hdmi-stereo\n' outcome audio-output)"
expect "a laptop whose one HDA card was switched to HDMI is skipped" "skip: audio is going to HDMI or DisplayPort (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.6.hdmi-stereo\n' outcome audio-output)"
expect "speakers that are open mean the card was not switched, so a missing microphone fails" "fail: PipeWire has not opened the built-in microphone (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.6.hdmi-stereo\n57\talsa_output.pci-0000_01_00.6.analog-stereo\n' outcome audio-input)"
expect "a USB DAC's speakers say nothing about the switched HDA card's microphone" "skip: audio is going to HDMI or DisplayPort (HDA-Intel)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_01_00.6.hdmi-stereo\n58\talsa_output.usb-Generic_DAC-00.analog-stereo\n' outcome audio-input)"
rm -r "$fake/proc/acpi"
printf '3\n' >"$fake/sys/class/dmi/id/chassis_type"

# A board whose analog codec is on USB leaves the chipset controller codec-less.
rm -r "$fake/sys/bus/pci/devices/0000:01:00.6/sound"
expect "a codec-less controller beside working audio is ignored" "pass: 1 in PipeWire (HDA-Intel)" \
  "$(PA_SINKS='57\talsa_output.usb-Generic_USB_Audio-00.analog-stereo\n' outcome audio-output)"

printf '00-03: HDMI 0 : HDMI 0 : playback 1\n' >"$fake/proc/asound/pcm"
rm "$fake/sys/bus/pci/devices/0000:01:00.6/driver"
expect "an onboard audio controller with no driver fails when audio is missing" "fail: audio controller 1022:15e3 has no driver" "$(outcome audio-output)"

# A mini PC whose chipset audio carries only HDMI, DisplayPort and S/PDIF, and
# GPU audio left behind when Integrated mode detached the GPU.
new_root
pci 0000:00:1f.3 0x040300 8086:7a50 snd_hda_intel
pci 0000:01:00.1 0x040300 10de:22bc
pci 0000:02:00.1 0x040300 1002:ab28
mkdir -p "$fake/sys/bus/pci/devices/0000:00:1f.3/skl_hda_dsp_generic/sound/card0"
printf '00-01: ALC897 Digital : ALC897 Digital : playback 1\n00-03: HDMI 0 : HDMI 0 : playback 1\n00-07: DP 1 : DP 1 : playback 1\n' >"$fake/proc/asound/pcm"
expect "chipset audio with only digital outputs is skipped, its card found under the SOF machine driver" "skip: no speaker or headphone output found" "$(outcome audio-output)"

# Haswell and Broadwell put the GPU's HDMI on a controller of its own at 00:03.0.
new_root
make_laptop
pci 0000:00:03.0 0x040300 8086:160c snd_hda_intel
pci 0000:00:1b.0 0x040300 8086:9ca0 snd_hda_intel
sound_card 0000:00:03.0 0
sound_card 0000:00:1b.0 1
printf '00-03: HDMI 0 : HDMI 0 : playback 1\n01-00: ALC3263 Analog : ALC3263 Analog : playback 1 : capture 1\n' >"$fake/proc/asound/pcm"
expect "Haswell's separate HDMI controller does not excuse dead analog audio" "fail: PipeWire has not opened the built-in speaker or headphone output (no sound card)" \
  "$(PA_SINKS='56\talsa_output.pci-0000_00_03.0.hdmi-stereo\n' outcome audio-output)"

# Intel's AVS driver registers its card under a platform device of its own.
new_root
pci 0000:00:1f.3 0x040300 8086:7a50 snd_soc_avs
mkdir -p "$fake/sys/devices/platform/avs_hdaudio.2/sound/card0"
printf '00-02: HDMI2 : HDMI2 : playback 1\n' >"$fake/proc/asound/pcm"
mkdir -p "$fake/sys/devices/platform/avs_probe_mb.0.auto/sound/card1"
expect "an HDMI-only AVS machine is skipped, its card found where AVS puts it" "skip: no speaker or headphone output found" "$(outcome audio-output)"
rm -r "$fake/sys/devices/platform/avs_hdaudio.2"
expect "AVS's debug probe card does not stand in for a board that never came up" "fail: audio controller 8086:7a50 (snd_soc_avs) has no sound card" "$(outcome audio-output)"

# An Apple Silicon laptop: only a DSP filter may use the speakers and the
# microphone array, so pactl lists the filter and the ALSA nodes show only as
# physical PipeWire ports whose parent node is hidden. The speakers' card also
# has a capture PCM, for their protection.
pw_node() {
  jq -nc --argjson id "$1" --arg name "$2" '{id: $id, type: "PipeWire:Interface:Node", info: {props: {"node.name": $name}}}'
}
pw_port() {
  local id=$1 dir=$2 node_id=$3 path=$4 alias=$5 physical=${6:-true} monitor=${7:-false}
  jq -nc --argjson id "$id" --arg dir "$dir" --argjson node_id "$node_id" --arg path "$path" --arg alias "$alias" \
    --argjson physical "$physical" --argjson monitor "$monitor" \
    '{id: $id, type: "PipeWire:Interface:Port", info: {direction: $dir, props: {
      "node.id": $node_id, "object.path": $path, "port.alias": $alias,
      "format.dsp": "32 bit float mono audio",
      "port.physical": $physical, "port.terminal": $physical, "port.monitor": $monitor
    }}}'
}
pw_graph() { printf '%s\n' "$@" | jq -sc .; }

new_root
make_laptop
mkdir -p "$fake/sys/class/sound/card0" "$fake/sys/class/sound/card1"
printf '00-00: hpai : High-Quality Microphone : capture 1\n01-01: Secondary (*) :  : playback 1\n01-02: Speaker Sense (*) :  : capture 1\n' >"$fake/proc/asound/pcm"
printf ' 0 [AppleJ616HPAI  ]: aop_audio - MacBook Pro J616 HPAI\n 1 [AppleJ616      ]: macaudio - MacBook Pro J616\n' >"$fake/proc/asound/cards"
dsp_sink='95\taudio_effect.j616-convolver\n'
dsp_source='134\tomarchy_asahi_mic\n'
convolver_node=$(pw_node 88 audio_effect.j616-convolver)
convolver_port=$(pw_port 97 input 88 audio_effect.j616-convolver:playback_0 "MacBook Speakers:playback_FL" null null)
raw_speaker_0=$(pw_port 75 input 73 alsa:acp:AppleJ616:0:playback:playback_0 "RawSpeakers:playback_AUX0")
raw_speaker_1=$(pw_port 76 input 73 alsa:acp:AppleJ616:0:playback:playback_1 "RawSpeakers:playback_AUX1")
raw_speaker_mon=$(pw_port 81 output 73 alsa:acp:AppleJ616:0:playback:monitor_0 "RawSpeakers:monitor_AUX0" null true)
speaker_graph=$(pw_graph "$convolver_node" "$convolver_port" "$raw_speaker_0" "$raw_speaker_1" "$raw_speaker_mon")

expect "speakers only a DSP filter may use pass, counted once whatever their ports" "pass: 1 in PipeWire behind a DSP (aop_audio,macaudio)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP=$speaker_graph outcome audio-output)"
expect "raw PCM hidden speakers tied to a built-in card pass" "pass: 1 in PipeWire behind a DSP (aop_audio,macaudio)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP=$(pw_graph "$convolver_node" "$(pw_port 75 input 73 alsa:pcm:1:hw:1,1:playback:playback_0 "RawSpeakers:playback_AUX0")") outcome audio-output)"
expect "a DSP filter with no built-in ALSA speakers behind it fails, HDMI ports or not" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP=$(pw_graph "$convolver_node" "$convolver_port" \
    "$(pw_port 75 input 73 alsa:acp:HDMI:0:playback:playback_0 "HDMI:playback_FL")" \
    "$(pw_port 76 input 74 alsa:acp:AppleJ616:0:playback:playback_0 "HDMI 0:playback_FL")") outcome audio-output)"
expect "a native PipeWire loopback stream named alsa_output.* cannot stand in for built-in speakers" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_SINKS='1\tauto_null\n' PW_DUMP=$(pw_graph \
    "$(pw_node 99 alsa_output.platform-sound.RawSpeakers)" \
    "$(pw_port 100 input 99 alsa_output.platform-sound.RawSpeakers:input_0 "Fake:input_FL" null null)" \
    "$(pw_port 101 input 102 alsa_output.fake:playback_0 "Fake:playback_FL" true false)") outcome audio-output)"
expect "a visible PipeWire node pactl already rejected cannot pass through its ports" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_SINKS='73\talsa_output.platform-sound.hdmi-stereo\t1\n' PW_DUMP=$(pw_graph "$(pw_node 73 alsa_output.platform-sound.hdmi-stereo)" "$raw_speaker_0") outcome audio-output)"
expect "unreadable pactl JSON fails closed rather than falling back to hidden ports" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_JSON_RAW='{not json' PW_DUMP=$speaker_graph outcome audio-output)"
expect "a failing pactl JSON query fails closed rather than falling back to hidden ports" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_JSON_STATUS=1 PW_DUMP=$speaker_graph outcome audio-output)"
expect "a PipeWire graph that cannot be read leaves the speakers failed" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP_STATUS=127 PW_DUMP=$speaker_graph outcome audio-output)"
expect "a PipeWire graph with invalid JSON leaves the speakers failed" "fail: PipeWire has not opened the built-in speaker or headphone output (aop_audio,macaudio)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP='{not json' outcome audio-output)"

# A removable USB card cannot stand in for built-in speakers, even if hidden or
# given a PCI-path node name.
mkdir -p "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2"
ln -s "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2" "$fake/sys/class/sound/card2"
ln -s "$fake/sys/devices/usb3/3-1/3-1:1.0" "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2/device"
printf 'removable\n' >"$fake/sys/devices/usb3/3-1/removable"
printf '02-00: USB Audio : USB Audio : playback 1\n' >>"$fake/proc/asound/pcm"
printf ' 2 [USBDAC         ]: USB-Audio - Generic USB DAC\n' >>"$fake/proc/asound/cards"
expect "a removable USB card's hidden ports cannot stand in for a laptop's speakers" "fail: PipeWire has not opened the built-in speaker or headphone output (USB-Audio,aop_audio,macaudio)" \
  "$(PA_SINKS='60\talsa_output.pci-0000_00_14.0-usb-0_2_1.0.analog-stereo\t2\n' PW_DUMP=$(pw_graph \
    "$(pw_port 110 input 109 alsa:acp:USBDAC:0:playback:playback_0 "USB DAC:playback_FL")" \
    "$(pw_port 111 input 112 alsa:pcm:2:hw:2,0:playback:playback_0 "USB DAC:playback_FL")") outcome audio-output)"
rm "$fake/sys/class/sound/card2"
printf '00-00: hpai : High-Quality Microphone : capture 1\n01-01: Secondary (*) :  : playback 1\n01-02: Speaker Sense (*) :  : capture 1\n' >"$fake/proc/asound/pcm"
printf ' 0 [AppleJ616HPAI  ]: aop_audio - MacBook Pro J616 HPAI\n 1 [AppleJ616      ]: macaudio - MacBook Pro J616\n' >"$fake/proc/asound/cards"

# Without card IDs to confirm identity, an ALSA card-ID port fails closed.
mv "$fake/proc/asound/cards" "$fake/proc/asound/cards.bak"
expect "a hidden port whose card identity cannot be confirmed fails closed" "fail: PipeWire has not opened the built-in speaker or headphone output (no sound card)" \
  "$(PA_SINKS=$dsp_sink PW_DUMP=$speaker_graph outcome audio-output)"
mv "$fake/proc/asound/cards.bak" "$fake/proc/asound/cards"

raw_mic_0=$(pw_port 141 output 140 alsa:acp:AppleJ616HPAI:0:capture:capture_0 "RawMics:capture_AUX0")
raw_mic_1=$(pw_port 142 output 140 alsa:acp:AppleJ616HPAI:0:capture:capture_1 "RawMics:capture_AUX1")
mic_filter_node=$(pw_node 120 omarchy_asahi_mic)
mic_filter_port=$(pw_port 124 output 120 omarchy_asahi_mic:capture_0 "MacBook Microphone:capture_FL" null null)
expect "a microphone array only a DSP filter may use passes" "pass: 1 in PipeWire behind a DSP (aop_audio,macaudio)" \
  "$(PA_SOURCES=$dsp_source PW_DUMP=$(pw_graph "$mic_filter_node" "$mic_filter_port" "$raw_speaker_0" "$raw_speaker_mon" "$raw_mic_0" "$raw_mic_1") outcome audio-input)"
expect "the speakers' ports and their capture PCM do not stand in for the microphone" "fail: PipeWire has not opened the built-in microphone (aop_audio,macaudio)" \
  "$(PA_SOURCES=$dsp_source PW_DUMP=$(pw_graph "$mic_filter_node" "$mic_filter_port" "$raw_speaker_0" "$raw_speaker_mon") outcome audio-input)"

# Every laptop has speakers and a microphone, whatever bus they are on, and
# no jack to wait on.
new_root
make_laptop
expect "a laptop with no built-in microphone fails" "fail: no built-in microphone (no sound card)" "$(outcome audio-input)"
pci 0000:00:1f.3 0x040300 8086:7a50 snd_hda_intel
sound_card 0000:00:1f.3 0
printf '00-00: Analog : Analog : playback 1 : capture 1\n' >>"$fake/proc/asound/pcm"
expect "a laptop microphone PipeWire has not opened fails" "fail: PipeWire has not opened the built-in microphone (no sound card)" "$(outcome audio-input)"

# A USB headset on a plugged-in port cannot stand in for the built-in microphone.
mkdir -p "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2" "$fake/sys/class/sound"
ln -s "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2" "$fake/sys/class/sound/card2"
ln -s "$fake/sys/devices/usb3/3-1/3-1:1.0" "$fake/sys/devices/usb3/3-1/3-1:1.0/sound/card2/device"
printf 'removable\n' >"$fake/sys/devices/usb3/3-1/removable"
printf '02-00: USB Audio : USB Audio : playback 1 : capture 1\n' >>"$fake/proc/asound/pcm"
expect "a USB headset's microphone does not stand in for the built-in one" "fail: PipeWire has not opened the built-in microphone (no sound card)" \
  "$(PA_SOURCES='60\talsa_input.usb-Headset-00.mono-fallback\t2\n' outcome audio-input)"
expect "the built-in microphone in PipeWire passes" "pass: 1 in PipeWire (no sound card)" \
  "$(PA_SOURCES='60\talsa_input.usb-Headset-00.mono-fallback\t2\n61\talsa_input.pci-0000_00_1f.3.analog-stereo\t0\n' outcome audio-input)"
expect "a node with no ALSA card does not stand in for the built-in microphone" "fail: PipeWire has not opened the built-in microphone (no sound card)" \
  "$(PA_SOURCES='62\talsa_input.usb-Headset-00.mono-fallback\n' outcome audio-input)"

# With the built-in card gone, only the headset is left, and it does not count.
rm -r "$fake/sys/bus/pci/devices/0000:00:1f.3/sound" "$fake/sys/class/sound/card0"
expect "a laptop whose only sound card is a USB headset fails on its own controller" "fail: audio controller 8086:7a50 (snd_hda_intel) has no sound card" \
  "$(PA_SOURCES='60\talsa_input.usb-Headset-00.mono-fallback\t2\n' outcome audio-input)"

# Graphics
new_root
rm "$fake/dev/dri/card0"
expect "a GPU with no device node fails" "fail: no GPU device in /dev/dri" "$(outcome graphics)"
touch "$fake/dev/dri/card0"
expect "rendering on the GPU passes with the renderer" "pass: Mesa Intel(R) Graphics" "$(outcome graphics)"
expect "rendering on the CPU fails" "fail: rendering on the CPU (llvmpipe)" "$(RENDERER=llvmpipe RENDERING=0 outcome graphics)"
expect "a VM rendering in software is skipped" "skip: virtual machine, rendering in software (llvmpipe)" "$(VM=1 RENDERER=llvmpipe RENDERING=0 outcome graphics)"
expect "a renderer that cannot be read is skipped, not passed" "skip: the renderer could not be read; run this from the desktop" "$(RENDERING=2 outcome graphics)"
expect "a renderer probe that crashes fails" "fail: asking the GPU for its renderer crashed or hung" "$(RENDERING=139 outcome graphics)"

# Battery: charge-based, and not named BAT*.
new_root
mkdir -p "$fake/sys/class/power_supply/CMB0"
printf 'Battery\n' >"$fake/sys/class/power_supply/CMB0/type"
printf '1\n' >"$fake/sys/class/power_supply/CMB0/present"
printf '80\n' >"$fake/sys/class/power_supply/CMB0/capacity"
printf 'Discharging\n' >"$fake/sys/class/power_supply/CMB0/status"
printf '4500000\n' >"$fake/sys/class/power_supply/CMB0/charge_full"
printf '5000000\n' >"$fake/sys/class/power_supply/CMB0/charge_full_design"
expect "a charge-based battery gets its health" "pass: 80%, discharging, health 90%" "$(outcome battery)"
rm "$fake/sys/class/power_supply/CMB0/status"
expect "an unreadable battery status reads as unknown" "pass: 80%, unknown, health 90%" "$(outcome battery)"
rm -r "$fake/sys/class/power_supply/CMB0"
make_laptop
expect "a laptop that reports no battery fails" "fail: the laptop reports no battery" "$(outcome battery)"

# Panel and touchpad, on a laptop.
new_root
expect "a desktop skips the built-in panel" "skip: not a laptop" "$(outcome panel)"

printf '9\n' >"$fake/sys/class/dmi/id/chassis_type"
output=$(OMARCHY_ACPI_LID_PATH=$fake/proc/acpi/button/lid OMARCHY_INPUT_CLASS_PATH=$fake/sys/class/input \
  OMARCHY_DMI_CHASSIS_TYPE_PATH=$fake/sys/class/dmi/id/chassis_type "$ROOT/bin/omarchy-hw-laptop" 2>&1) ||
  fail "a laptop chassis counts without a product name"
expect "a missing product name is silent" "" "$output"
printf 'MacBookPro15,1\n' >"$fake/sys/class/dmi/id/product_name"
expect "a laptop chassis counts even without a lid switch" "fail: no built-in panel connector" "$(outcome panel)"
printf 'Macmini8,1\n' >"$fake/sys/class/dmi/id/product_name"
expect "a 2018 Mac mini with a laptop chassis skips the panel" "skip: not a laptop" "$(outcome panel)"

new_root
make_laptop
mkdir -p "$fake/sys/class/drm/card1/device" "$fake/sys/class/drm/card1-eDP-1"
ln -s /sys/bus/pci/drivers/i915 "$fake/sys/class/drm/card1/device/driver"
printf 'connected\n' >"$fake/sys/class/drm/card1-eDP-1/status"
expect "a connected eDP panel passes" "pass: eDP connected (i915)" "$(outcome panel)"

mkdir -p "$fake/sys/class/input/event5"
printf '13:69\n' >"$fake/sys/class/input/event5/dev"
printf 'E:ID_INPUT=1\nE:ID_INPUT_TOUCHPAD=1\nE:ID_BUS=usb\n' >"$fake/run/udev/data/c13:69"
mkdir -p "$fake/sys/devices/usb1/1-2/input/input9"
ln -s "$fake/sys/devices/usb1/1-2/input/input9" "$fake/sys/class/input/event5/device"
printf 'removable\n' >"$fake/sys/devices/usb1/1-2/removable"
expect "a trackpad on a removable USB port does not stand in for the built-in one" "fail: no built-in touchpad found" "$(outcome touchpad)"
# Behind a dock, the dock's own port reads unknown; the port it plugs into does not.
mkdir -p "$fake/sys/devices/usb1/1-2/1-2.3/input/input9"
rm "$fake/sys/class/input/event5/device"
ln -s "$fake/sys/devices/usb1/1-2/1-2.3/input/input9" "$fake/sys/class/input/event5/device"
printf 'unknown\n' >"$fake/sys/devices/usb1/1-2/1-2.3/removable"
expect "a trackpad behind a dock does not stand in for the built-in one" "fail: no built-in touchpad found" "$(outcome touchpad)"
printf 'fixed\n' >"$fake/sys/devices/usb1/1-2/removable"
expect "a touchpad on an internal USB port is the built-in one" "pass: found (unknown)" "$(outcome touchpad)"
printf 'E:ID_INPUT=1\nE:ID_INPUT_TOUCHPAD=1\n' >"$fake/run/udev/data/c13:69"
expect "a built-in touchpad passes" "pass: found (unknown)" "$(outcome touchpad)"

make_laptop closed
expect "a closed lid skips the built-in panel" "skip: lid is closed" "$(outcome panel)"

# Services: only units a package ships are named, instances cut to their template.
new_root
expect "units made on the machine are counted, not named" "fail: failed: 2 other wg-quick@" \
  "$(SHIPPED=wg-quick@.service FAILED_UNITS='wg-quick@corp.service loaded failed failed WireGuard\nmnt-nas.mount loaded failed failed NAS\nvpn-acme.service loaded failed failed VPN\n' outcome services)"
expect "the hostname and username are redacted wherever they appear" "fail: failed: backup_<host>.service sync-<user>.service" \
  "$(SHIPPED='backup_TestHost.service sync-tester.service' FAILED_UNITS='backup_TestHost.service loaded failed failed\nsync-tester.service loaded failed failed\n' outcome services)"

# An account named omarchy, as a stock worker's is, leaves the kernel's name alone.
expect "a username of omarchy does not rewrite the kernel or Omarchy's own units" "7.2.15-5-omarchy failed: omarchy-seamless-login.service" \
  "$(ID_USER=omarchy SHIPPED=omarchy-seamless-login.service FAILED_UNITS='omarchy-seamless-login.service loaded failed failed\n' rollcall services | jq -r '"\(.kernel) \(.checks[0].detail)"')"

# A username that is also a result word leaves the result alone.
status=0
ID_USER=fail SHIPPED=docker.service FAILED_UNITS='docker.service loaded failed failed Docker\n' rollcall services >/dev/null || status=$?
expect "a user named fail cannot turn a failure into a pass" "1" "$status"

# The whole run.
new_root
status=0
rollcall >/dev/null || status=$?
expect "a run with nothing failed exits 0" "0" "$status"
status=0
SHIPPED=docker.service FAILED_UNITS='docker.service loaded failed failed Docker\n' rollcall >/dev/null || status=$?
expect "a run with a failure exits 1" "1" "$status"
status=0
rollcall nonsense >/dev/null 2>&1 || status=$?
expect "an unknown check is a usage error" "2" "$status"
