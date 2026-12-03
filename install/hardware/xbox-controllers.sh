# Bluetooth Xbox controllers work out of the box: linux-omarchy ships xpadneo prebuilt and signed, so it loads under Secure Boot too.
# Any other kernel beside it (T2 Macs carry linux-t2) keeps Install > Gaming > Xbox Controllers, which builds it through DKMS.

if omarchy-hw-x86 && [[ $(pacman -Qqo /usr/lib/modules/*/modules.builtin 2>/dev/null | sort -u) == "linux-omarchy" ]]; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add linux-omarchy-xpadneo xpadneo
fi
