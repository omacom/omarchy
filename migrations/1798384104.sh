echo "Keep a new Hybrid GPU selection after a failed Integrated restore"

# Patch only the stock hook installed by the GPU toggle. Leave custom and disabled hooks alone.
hook=/usr/lib/systemd/system-sleep/force-igpu
[[ -f $hook && ! -L $hook && -x $hook ]] || exit 0
[[ $(stat -c '%u:%g:%a' -- "$hook") == 0:0:755 ]] || exit 0
stock=cb619d71989c044e75c0c446af29fc6fb7853e47a29c41800e083c0218a71f3d
digest=$(sha256sum -- "$hook")
[[ ${digest%% *} == "$stock" ]] || exit 0

sudo /usr/bin/sed -i -f - "$hook" <<'SED'
/^    .*install -m 0600 .*restore_marker"$/a\
    elif /usr/bin/grep -Eq '"mode"[[:space:]]*:[[:space:]]*"Hybrid"' /etc/supergfxd.conf 2>/dev/null; then\
      # A new Hybrid choice supersedes a failed restore. Keep retrying for Vfio.\
      /usr/bin/rm -f -- "$restore_marker"\
      exit 0
SED
