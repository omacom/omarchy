# The 2017 Pixelbook's UCM profiles match Google-Eve-1.0. AVS now calls the
# cards "AVS I2S <codec>". Its compatibility option restores both the names
# and the PCM numbers those profiles use.
omarchy-hw-google-pixelbook-eve || return 0

# Respect an administrator's choice, including an explicit opt-out. Let
# modprobe resolve configuration precedence, hyphens and continuations.
modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
conf="$modprobe_dir/google-pixelbook-eve-audio.conf"
[[ ! -e $conf && ! -L $conf ]] || return 0

# The installer runs with errexit alone. Propagate a failed modprobe even
# when awk successfully reads an empty stream.
read_avs_options() {
  set -o pipefail
  "$@" modprobe -c ${OMARCHY_MODPROBE_DIR:+-C "$modprobe_dir"} |
    awk '$1 == "options" && $2 == "snd_soc_avs" { print }'
}

# Skip authentication for a visible override. Before writing, check again
# as root because modprobe silently skips files it cannot read.
avs_option_pattern='[[:space:]]"?obsolete[-_]card[-_]names(=|"|[[:space:]]|$)'
if [[ -d $modprobe_dir && ! -x $modprobe_dir ]]; then
  # A private directory can hide a mask, including a link to /dev/null.
  if sudo test -e "$conf" || sudo test -L "$conf"; then
    return 0
  fi
elif (( EUID != 0 )); then
  avs_options=$(read_avs_options)
  [[ $avs_options =~ $avs_option_pattern ]] && return 0
fi
avs_options=$(read_avs_options sudo)
[[ $avs_options =~ $avs_option_pattern ]] && return 0

# Keep cleanup local to this leaf and never replace a concurrent admin edit.
(
  sudo mkdir -p "$modprobe_dir"
  tmp=$(sudo mktemp "$modprobe_dir/.google-pixelbook-eve-audio.XXXXXXXX")
  trap 'sudo rm -f -- "$tmp"' EXIT
  sudo tee "$tmp" >/dev/null <<'CONF'
# Google Pixelbook (Eve): use the card names and PCM numbers in the UCM profiles.
# Remove once alsa-ucm-conf ships https://github.com/alsa-project/alsa-ucm-conf/pull/571
options snd_soc_avs obsolete_card_names=1
CONF
  sudo chmod 0644 "$tmp"

  # Record the rebuild before publishing the file so a retry still sees it.
  if [[ ${1:-} == "--rebuild-marker" ]]; then
    sudo install -Dm644 /dev/null "$2"
  fi
  sudo ln -T -- "$tmp" "$conf"
)
