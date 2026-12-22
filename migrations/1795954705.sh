echo "Restore kernel default proactive memory compaction"

proactiveness=/proc/sys/vm/compaction_proactiveness
sysctl_dropin=/etc/sysctl.d/99-omarchy-desktop.conf

[[ -r $proactiveness ]] || exit 0

# A dev checkout can run ahead of omarchy-settings: stay pending until the
# updated drop-in removes vm.compaction_proactiveness so the change persists
# across reboots too.
if [[ -r $sysctl_dropin ]] &&
  grep -Eq '^[[:space:]]*-?vm[./]compaction_proactiveness[[:space:]]*=' "$sysctl_dropin"; then
  echo "Waiting for omarchy-settings to drop vm.compaction_proactiveness from $sysctl_dropin"
  exit 75
fi

# Nothing to restore if proactive compaction is already non-zero.
[[ $(<"$proactiveness") == "0" ]] || exit 0

# Preserve any explicit setting from another sysctl.d drop-in (e.g. an
# administrator's zz-local.conf), otherwise restore the kernel default (20).
if ! sysctl_config=$(/usr/lib/systemd/systemd-sysctl --tldr --no-pager 2>/dev/null); then
  sysctl_config=$(sudo /usr/lib/systemd/systemd-sysctl --tldr --no-pager)
fi

configured=$(
  awk '
    /^[[:space:]]*-?vm[./]compaction_proactiveness[[:space:]]*=/ {
      val = $0
      sub(/^[^=]*=/, "", val)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
      next
    }
    /^[[:space:]]*-vm[./]compaction_proactiveness[[:space:]]*$/ {
      val = ""
    }
    END { print val }
  ' <<< "$sysctl_config"
)

if [[ $configured == "0" ]]; then
  exit 0
elif [[ -n $configured ]]; then
  sudo /usr/lib/systemd/systemd-sysctl --prefix=vm.compaction_proactiveness
else
  sudo sysctl -q -w vm.compaction_proactiveness=20
fi
