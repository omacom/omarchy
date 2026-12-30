# The 2017 Pixelbook's UCM profiles match Google-Eve-1.0. AVS now calls the
# cards "AVS I2S <codec>". Its compatibility option restores both the names
# and the PCM numbers those profiles use.
omarchy-hw-google-pixelbook-eve || return 0

# Respect an administrator's choice, including an explicit opt-out. Let
# modprobe resolve configuration precedence, hyphens and continuations.
modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
conf="$modprobe_dir/google-pixelbook-eve-audio.conf"
[[ ! -e $conf && ! -L $conf ]] || return 0
avs_options=$(modprobe --showconfig ${OMARCHY_MODPROBE_DIR:+-C "$modprobe_dir"} |
  awk '$1 == "options" && $2 == "snd_soc_avs" { print }')
[[ $avs_options =~ [[:space:]]obsolete[-_]card[-_]names(=|[[:space:]]|$) ]] && return 0

# Only existing installs need a reboot prompt. Set it before writing the
# file so a failed prompt can be retried on the next migration run.
if [[ ${1:-} == "--request-reboot" ]]; then
  omarchy-state set reboot-required
fi

sudo mkdir -p "$modprobe_dir"
sudo tee "$conf" >/dev/null <<'CONF'
# Google Pixelbook (Eve): use the card names and PCM numbers in the UCM profiles.
# Remove once alsa-ucm-conf ships https://github.com/alsa-project/alsa-ucm-conf/pull/571
options snd_soc_avs obsolete_card_names=1
CONF
