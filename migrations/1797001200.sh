echo "Configure transparent hugepage policy for kernel page size and RAM"

for req in \
  /etc/systemd/system/omarchy-thp.service \
  /etc/systemd/system/sysinit.target.d/omarchy-thp.conf \
  /usr/bin/omarchy-system-thp; do
  if [[ ! -f $req ]]; then
    echo "Waiting for omarchy and omarchy-settings packages to ship $req" >&2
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
