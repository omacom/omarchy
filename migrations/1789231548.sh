echo "Strip file capabilities from btop"

if [[ -x /usr/bin/btop ]] && command -v setcap >/dev/null 2>&1; then
  if getcap /usr/bin/btop 2>/dev/null | grep -q .; then
    sudo setcap -r /usr/bin/btop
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
hook=90-omarchy-strip-btop-caps.hook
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
Target = btop
Target = omarchy

[Action]
Description = Stripping file capabilities from btop...
When = PostTransaction
Depends = omarchy
Exec = /usr/bin/omarchy-strip-btop-caps
HOOK
  sudo mv -f "$tmp" "/etc/pacman.d/hooks/$hook"
fi
