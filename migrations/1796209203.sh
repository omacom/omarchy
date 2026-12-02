echo "Add a 5-second timeout to sudo fingerprint authentication"

"$OMARCHY_PATH/bin/omarchy-apply-fingerprint-pam" --sudo-timeout
