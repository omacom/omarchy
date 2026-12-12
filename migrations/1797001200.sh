echo "Configure transparent hugepage policy for kernel page size and RAM"

# Kernels built without THP have nothing to apply live; boot-time activation
# is handled automatically via sysinit.target.d/omarchy-thp.conf.
if [[ ! -e /sys/kernel/mm/transparent_hugepage/enabled ]]; then
  exit 0
fi

for req in \
  /etc/systemd/system/omarchy-thp.service \
  /etc/systemd/system/sysinit.target.d/omarchy-thp.conf \
  /usr/share/omarchy/default/systemd/omarchy-thp-apply; do
  if [[ ! -f $req ]]; then
    echo "Waiting for the omarchy-settings package that ships $req" >&2
    exit 75
  fi
done

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

state=$(systemctl is-enabled omarchy-thp.service 2>/dev/null || true)
[[ $state == "masked" ]] && exit 0

as_root systemctl daemon-reload
as_root systemctl start omarchy-thp.service
