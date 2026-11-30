echo "Install Maple Mono NF CN, the terminal font for Simplified Chinese"

if ! omarchy-pkg-present maplemono-nf-cn-basic && ! omarchy-pkg-present maplemono-nf-cn; then
  if ! pacman -Si maplemono-nf-cn-basic >/dev/null 2>&1; then
    echo "Waiting for maplemono-nf-cn-basic to ship"
    exit 75
  fi
  omarchy-pkg-add maplemono-nf-cn-basic
fi
