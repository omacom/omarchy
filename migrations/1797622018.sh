echo "Offer to turn on TRIM for encrypted SSDs that never receive it"

omarchy-hw-trim-blocked || exit 0

# Made at the next login, like the Chrome offer, so it does not compete with the
# reboot prompt the update ends on.
omarchy-provision-next-boot add omarchy-update-trim-offer
