echo "Strip file capabilities from btop"

hook=90-omarchy-strip-btop-caps.hook
caps_present=0
if [[ -x /usr/bin/btop ]] && command -v setcap >/dev/null 2>&1 && getcap /usr/bin/btop 2>/dev/null | grep -q .; then
  caps_present=1
fi

hook_ready=0
if [[ -f /usr/share/libalpm/hooks/$hook && ! -e /etc/pacman.d/hooks/$hook ]]; then
  hook_ready=1
elif [[ -f /etc/pacman.d/hooks/$hook && ! -f /usr/share/libalpm/hooks/$hook ]]; then
  hook_ready=1
fi

if (( ! caps_present && hook_ready )); then
  exit 0
fi

# A second account outside wheel cannot authorize this. Leave it for a wheel
# user instead of blocking every later migration.
(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to strip btop capabilities. Run omarchy update as a wheel user."
  exit 75
fi

if [[ -x /usr/bin/btop ]] && command -v setcap >/dev/null 2>&1; then
  if getcap /usr/bin/btop 2>/dev/null | grep -q .; then
    sudo -n setcap -r /usr/bin/btop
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
Target = btop
Target = omarchy
Target = omarchy-dev

[Action]
Description = Stripping file capabilities from btop...
When = PostTransaction
Depends = omarchy
Exec = /usr/bin/omarchy-strip-btop-caps
HOOK
  sudo -n mv -f "$tmp" "/etc/pacman.d/hooks/$hook"
fi
