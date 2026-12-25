echo "Match LocalSend's running window to its launcher"

# The packaged localsend.desktop has no StartupWMClass, so the dock cannot
# match the window's app id org.localsend.localsend_app. A user launcher
# overrides the package file without editing it.
system_desktop=/usr/share/applications/localsend.desktop
user_desktop="$HOME/.local/share/applications/localsend.desktop"

[[ -f $system_desktop ]] || exit 0
grep -q '^StartupWMClass=' "$system_desktop" && exit 0
[[ -f $user_desktop ]] && grep -q '^StartupWMClass=' "$user_desktop" && exit 0

mkdir -p "$HOME/.local/share/applications"
if [[ ! -f $user_desktop ]]; then
  cp "$system_desktop" "$user_desktop"
fi
printf 'StartupWMClass=org.localsend.localsend_app\n' >>"$user_desktop"
