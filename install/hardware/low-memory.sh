# Memory tuning is derived from RAM at every boot (omarchy-memory-profile.service,
# default/systemd/zram-generator.conf.d/90-omarchy.conf). Only remove the fixed
# <=8 GiB overrides earlier versions wrote, which would pin zram and swappiness.
rm -f /etc/systemd/zram-generator.conf.d/95-omarchy-low-memory.conf \
  /etc/sysctl.d/zz-omarchy-low-memory.conf
