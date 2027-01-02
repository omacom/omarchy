echo "Update the fingerprint resume hook to skip ChromeOS FPMCU devices"

# Refresh the previous stock hook so existing /dev/cros_fp setups receive the
# guard, while leaving administrator-modified hooks untouched.

hook_src="${OMARCHY_FPRINTD_RESUME_SRC:-$OMARCHY_PATH/default/systemd/system-sleep/fprintd-resume}"
hook_dst="${OMARCHY_FPRINTD_RESUME_DST:-/usr/lib/systemd/system-sleep/fprintd-resume}"
prev_stock_sha="97b33e1ef96c6f173482d24131d68f3e6d2cd3b0233e64f01a551d3f553e8bb6"

[[ -f $hook_src && -f $hook_dst && -x $hook_dst && ! -L $hook_dst ]] || exit 0

if [[ $(sha256sum "$hook_dst" | cut -d ' ' -f 1) == "$prev_stock_sha" ]]; then
  sudo install -Dm755 "$hook_src" "$hook_dst"
fi
