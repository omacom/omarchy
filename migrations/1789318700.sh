echo "Strip CAP_SYS_ADMIN from gsr-kms-server"

# Arch's gpu-screen-recorder package re-applies cap_sys_admin=ep on every
# upgrade. Strip it now and install a pacman hook so upgrades stay stripped.
# omarchy-capture-screenrecording uses the portal backend when the helper no
# longer has the capability, avoiding gpu-screen-recorder's pkexec fallback;
# wf-recorder keeps monitor, region, and --fullscreen recording noninteractive
# on that path, so make sure it is installed.

if [[ -x /usr/bin/gsr-kms-server ]] && command -v setcap >/dev/null 2>&1; then
  if getcap /usr/bin/gsr-kms-server 2>/dev/null | grep -q .; then
    sudo setcap -r /usr/bin/gsr-kms-server
  fi
fi

# Skip installing wf-recorder when a provider (e.g. wf-recorder-git from AUR)
# already supplies the binary, so pacman does not fail on a package conflict.
omarchy-cmd-present wf-recorder || omarchy-pkg-add wf-recorder

# The same hook ships in the omarchy package (default/libalpm/hooks). Where that
# has not landed yet, keep the same hook under /etc/pacman.d/hooks instead; where
# it has, remove any copy an earlier run of this migration left there, because
# /etc/pacman.d/hooks shadows /usr/share/libalpm/hooks (alpm-hooks(5)) and would
# keep package updates from ever reaching the packaged hook.
# The hook is written whole through a rename and rewritten on every run, so an
# interrupted update can neither leave a half-written hook behind nor let the
# migration complete with a broken one: a retry repairs it.
hook=90-omarchy-strip-gsr-kms-caps.hook
if [[ -f /usr/share/libalpm/hooks/$hook ]]; then
  sudo rm -f "/etc/pacman.d/hooks/$hook"
else
  sudo mkdir -p /etc/pacman.d/hooks
  sudo rm -f "/etc/pacman.d/hooks/.$hook.tmp."*
  tmp=$(sudo mktemp "/etc/pacman.d/hooks/.$hook.tmp.XXXXXX")
  sudo chmod 644 "$tmp"
  sudo tee "$tmp" >/dev/null <<'HOOK'
[Trigger]
Operation = Install
Operation = Upgrade
Type = Package
Target = gpu-screen-recorder
Target = omarchy

[Action]
Description = Stripping file capabilities from gsr-kms-server...
When = PostTransaction
Depends = omarchy
Exec = /usr/bin/omarchy-strip-gsr-kms-caps
HOOK
  sudo mv -f "$tmp" "/etc/pacman.d/hooks/$hook"
fi
