echo "Replace the Composer Laravel installer with the Laravel CLI"

# Only the proxy this dev-env used to write. A different command at that path
# is left alone.
proxy="$HOME/.local/bin/laravel"
[[ -f $proxy && ! -L $proxy ]] && grep -Fq "laravel/installer/bin/laravel" "$proxy" || exit 0

omarchy-install-dev-env laravel
