# ASUS Vivobook S16 S3607NA (Snapdragon X2 Elite).
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,vivobook-s16-s3607na; then
  # The card uses the UX3407NA topology name. Its two-stream firmware lacks
  # the playback and capture streams for the WCD9378 jack.
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add asus-zenbook-a14-ux3407na-audio

  # BIOS 313 advertises deep sleep but rejects it with EOPNOTSUPP.
  # Select suspend-to-idle directly, without changing hibernation policy.
  sleep_config_dir=${OMARCHY_VIVOBOOK_S3607NA_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}
  mkdir -p "$sleep_config_dir"
  cat >"$sleep_config_dir/60-vivobook-s3607na.conf" <<'CONF'
[Sleep]
SuspendState=freeze
CONF
fi
