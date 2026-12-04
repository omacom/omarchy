echo "Hide kernel pointers and drop setuid from mount.cifs and ksu"

dropin=/etc/sysctl.d/99-omarchy-kptr-restrict.conf
if [[ ! -r $dropin ]]; then
  echo "Waiting for omarchy-settings to ship $dropin"
  exit 75
fi

sudo /usr/lib/systemd/systemd-sysctl --strict --prefix=kernel.kptr_restrict

for f in /usr/bin/mount.cifs /usr/bin/ksu; do
  if [[ -u $f || -g $f ]]; then
    sudo chmod ug-s "$f"
  fi
done
