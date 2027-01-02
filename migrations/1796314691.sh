echo "Remove the duplicate T3 Code sign-in link registration"

if [[ -x $HOME/.local/share/t3code/T3-Code.AppImage ]]; then
  "$OMARCHY_PATH/bin/omarchy-t3code-register-links"
fi
