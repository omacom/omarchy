echo "Enable coredump completion events and restart the crash watcher"

# Both files are package-owned, and a dev-linked checkout can run this before
# its packages are rebuilt. Wait for them instead of failing the update:
# omarchy-migrate keeps the migration pending and the next update applies it.
tmpfiles_rule=/etc/tmpfiles.d/omarchy-crash-events.conf
coredump_dropin=/etc/systemd/system/systemd-coredump@.service.d/10-omarchy-crash-events.conf
if [[ ! -f $tmpfiles_rule || ! -f $coredump_dropin ]]; then
  echo "Waiting for $tmpfiles_rule and $coredump_dropin to be installed" >&2
  exit 75
fi

# Create the event directory without waiting for reboot, and load ExecStopPost
# for future coredumps.
sudo systemd-tmpfiles --create "$tmpfiles_rule"
sudo systemctl daemon-reload

# The unit's ConditionPathExists re-checks the same toggle flag at every
# start, so a watcher the user disabled stays off: honoring the flag here
# makes this migration a no-op for them. Only nudge a watcher that is
# actually running; a stopped one stays stopped. A requested restart is left
# to fail loudly: the migration stays unmarked so omarchy-migrate retries it,
# instead of recording a success the watcher did not get.
[[ -f "$HOME/.local/state/omarchy/toggles/crash-capture-off" ]] && exit 0

if systemctl --user is-active --quiet omarchy-crash-watch.service; then
  systemctl --user restart omarchy-crash-watch.service
fi
