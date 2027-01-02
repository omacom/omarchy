echo "Bundle the console keymap into the initramfs so Plymouth uses the right keyboard layout at the LUKS prompt"

HOOKS_CONF="/etc/mkinitcpio.conf.d/omarchy_hooks.conf"

if [[ -f $HOOKS_CONF ]]; then
  if ! grep -q '_omarchy_vc' "$HOOKS_CONF"; then
    # Remove any unconditional FILES+=(/etc/vconsole.conf) line a previous run
    # may have added, then append the conditional block. Passphrases are Latin
    # characters, so bundling a non-Latin layout would make the correct
    # passphrase untypeable at the Plymouth LUKS prompt and lock the user out.
    sudo sed -i '/^FILES+=(\/etc\/vconsole\.conf)$/d' "$HOOKS_CONF"
    sudo tee -a "$HOOKS_CONF" >/dev/null <<'EOF'

# Bundle vconsole.conf so Plymouth uses the configured keyboard layout at the
# LUKS prompt, but only when that layout types Latin letters.
if [[ -f /etc/vconsole.conf ]]; then
  _omarchy_vc=$(unset XKBLAYOUT XKBVARIANT; . /etc/vconsole.conf 2>/dev/null && printf '%s:%s' "${XKBLAYOUT%%,*}" "${XKBVARIANT%%,*}")
  if [[ $_omarchy_vc == rs:latin* && $_omarchy_vc != rs:latinunicode* ]]; then
    FILES+=(/etc/vconsole.conf)
  else
    case $(. /etc/vconsole.conf && echo "${XKBLAYOUT%%,*}") in
      af | am | ara | bd | bg | by | et | ge | gr | il | in | iq | ir | kg | kh | kz | la | lk | mk | mm | mn | mv | np | rs | ru | sy | th | tj | ua) ;;
      *) FILES+=(/etc/vconsole.conf) ;;
    esac
  fi
  unset _omarchy_vc
fi
EOF
  fi

  # Rebuild even when the block was already present: a previous run may have
  # appended it and then failed at limine-mkinitcpio (for example when the ESP
  # filled up), leaving the UKI with the old keymap. Only a successful rebuild
  # lets the migration be recorded as done.
  if omarchy-cmd-present limine-mkinitcpio; then
    sudo limine-mkinitcpio
  fi
fi
