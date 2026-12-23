echo "Use shared-mime-info for xdg-mime and delegate graphical xdg-open to gio"

omarchy-pkg-add perl-file-mimeinfo

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/config/xdg-open.sh"
'
