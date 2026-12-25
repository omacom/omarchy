echo "Use shared-mime-info for xdg-mime and delegate graphical xdg-open to gio"

omarchy-pkg-add perl-file-mimeinfo

source "$OMARCHY_PATH/install/config/xdg-open.sh"
