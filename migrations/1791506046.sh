echo "Remove the leftover Voxtype install invitation"

hook="$HOME/.config/omarchy/hooks/post-update.d/install-voxtype.hook"
if grep -qs "Install Dictation with Voxtype" "$hook"; then
  rm "$hook"
fi
