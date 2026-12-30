echo "Strip CAP_SYS_ADMIN from gsr-kms-server"

hook=90-omarchy-strip-gsr-kms-caps.hook
caps_present=0
if [[ -x /usr/bin/gsr-kms-server ]] && command -v setcap >/dev/null 2>&1 && getcap /usr/bin/gsr-kms-server 2>/dev/null | grep -q .; then
  caps_present=1
fi

# A packaged hook, or the copy this migration writes until that package lands,
# is enough to keep later upgrades stripped. wf-recorder is a default package
# and is not part of this repair: requiring it kept the migration pending after
# the capability was already gone.
hook_ready=0
if [[ -f /usr/share/libalpm/hooks/$hook && ! -e /etc/pacman.d/hooks/$hook ]]; then
  hook_ready=1
elif [[ -f /etc/pacman.d/hooks/$hook && ! -f /usr/share/libalpm/hooks/$hook ]]; then
  hook_ready=1
fi

if (( ! caps_present && hook_ready )); then
  if ! omarchy-cmd-present wf-recorder; then
    # Caps can already be gone while wf-recorder is still missing. Exit 0 here
    # marks the migration complete, so a later authenticated update never retries.
    (( EUID == 0 )) || id -nG | grep -qw wheel || exit 0
    if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
      echo "Waiting for sudo authorization to install wf-recorder. Run omarchy update as a wheel user."
      exit 75
    fi
    if (( EUID == 0 )); then
      pacman -S --noconfirm --needed -- wf-recorder
    else
      sudo -n pacman -S --noconfirm --needed -- wf-recorder
    fi
  fi
  exit 0
fi

# A second account outside wheel cannot authorize this. Leave it for a wheel
# user instead of blocking every later migration.
(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to strip gsr-kms-server capabilities. Run omarchy update as a wheel user."
  exit 75
fi

# Arch's gpu-screen-recorder package re-applies cap_sys_admin=ep on every
# upgrade. Strip it now and install a pacman hook so upgrades stay stripped.
# omarchy-capture-screenrecording uses the portal backend when the helper no
# longer has the capability, avoiding gpu-screen-recorder's pkexec fallback;
# wf-recorder keeps monitor, region, and --fullscreen recording noninteractive
# on that path, so make sure it is installed.

if [[ -x /usr/bin/gsr-kms-server ]] && command -v setcap >/dev/null 2>&1; then
  if getcap /usr/bin/gsr-kms-server 2>/dev/null | grep -q .; then
    sudo -n setcap -r /usr/bin/gsr-kms-server
  fi
fi

# Skip installing wf-recorder when a provider (e.g. wf-recorder-git from AUR)
# already supplies the binary, so pacman does not fail on a package conflict.
# Use sudo -n so a missing ticket cannot prompt in the middle of migrations.
if ! omarchy-cmd-present wf-recorder; then
  if (( EUID == 0 )); then
    pacman -S --noconfirm --needed -- wf-recorder
  else
    sudo -n pacman -S --noconfirm --needed -- wf-recorder
  fi
fi

# The same hook ships in the omarchy package (default/libalpm/hooks). Where that
# has not landed yet, keep the same hook under /etc/pacman.d/hooks instead; where
# it has, remove any copy an earlier run of this migration left there, because
# /etc/pacman.d/hooks shadows /usr/share/libalpm/hooks (alpm-hooks(5)) and would
# keep package updates from ever reaching the packaged hook.
# The hook is written whole through a rename and rewritten on every run, so an
# interrupted update can neither leave a half-written hook behind nor let the
# migration complete with a broken one: a retry repairs it.
if [[ -f /usr/share/libalpm/hooks/$hook ]]; then
  sudo -n rm -f "/etc/pacman.d/hooks/$hook"
else
  sudo -n mkdir -p /etc/pacman.d/hooks
  sudo -n rm -f "/etc/pacman.d/hooks/.$hook.tmp."*
  tmp=$(sudo -n mktemp "/etc/pacman.d/hooks/.$hook.tmp.XXXXXX")
  sudo -n chmod 644 "$tmp"
  sudo -n tee "$tmp" >/dev/null <<'HOOK'
[Trigger]
Operation = Install
Operation = Upgrade
Type = Package
Target = gpu-screen-recorder
Target = omarchy
Target = omarchy-dev

[Action]
Description = Stripping file capabilities from gsr-kms-server...
When = PostTransaction
Depends = omarchy
Exec = /usr/bin/omarchy-strip-gsr-kms-caps
HOOK
  sudo -n mv -f "$tmp" "/etc/pacman.d/hooks/$hook"
fi
