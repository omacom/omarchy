# The LG gram 14Z90P-K.AAB8U1 drains less battery in S3 than in s2idle.
# systemd falls back to s2idle if the running kernel cannot select S3.

dmi_dir=${OMARCHY_LG_GRAM_14Z90P_DMI_DIR:-/sys/class/dmi/id}
sleep_config="${OMARCHY_LG_GRAM_14Z90P_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}/lg-gram-14z90p.conf"

if omarchy-hw-x86 &&
  omarchy-hw-match "14Z90P" &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "LG Electronics" && ! -e $sleep_config && ! -L $sleep_config ]]; then
  install_command=(/usr/bin/install)
  if [[ ${1:-} == "--migration" ]] && (( EUID != 0 )); then
    id -nG | grep -qw wheel || return 0
    if ! sudo -n true 2>/dev/null; then
      echo "Waiting for sudo authorization to configure LG gram sleep. Run omarchy update as a wheel user."
      return 75
    fi
    install_command=(sudo -n /usr/bin/install)
  fi

  "${install_command[@]}" -Dm644 "$OMARCHY_PATH/default/systemd/sleep.conf.d/lg-gram-14z90p.conf" "$sleep_config"
fi
