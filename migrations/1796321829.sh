echo "Replace the Composer Laravel installer with the Laravel CLI"

# The stamp marks a swap that stopped after the Composer proxy was deleted.
# A different command at this path is left alone, stamp or not.
proxy="$HOME/.local/bin/laravel"
target="$HOME/.laravel/bin/laravel"
stamp="$HOME/.local/state/omarchy/laravel-cli-swap"

if [[ -L $proxy ]]; then
  resolved=$(readlink -f "$proxy" || true)
  if [[ $resolved == "$target" && -x $target ]]; then
    rm -f "$stamp"
    exit 0
  fi
fi

is_composer_proxy=false
if [[ -f $proxy && ! -L $proxy ]] && grep -Fq "laravel/installer/bin/laravel" "$proxy"; then
  is_composer_proxy=true
fi

if [[ -e $proxy && $is_composer_proxy == false ]]; then
  rm -f "$stamp"
  exit 0
fi

if [[ ! -e $proxy && ! -f $stamp ]]; then
  exit 0
fi

mkdir -p "${stamp%/*}"
touch "$stamp"

omarchy-install-dev-env laravel-cli

resolved=$(readlink -f "$proxy" || true)
if [[ -L $proxy && $resolved == "$target" && -x $target ]]; then
  rm -f "$stamp"
else
  exit 1
fi
