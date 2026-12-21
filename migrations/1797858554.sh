echo "Lower the Bluetooth LE discovery scan duty so a scan left running cannot starve Bluetooth audio"

# Left for the next start of Bluetooth: a restart now would drop connected headphones, keyboards and mice.
omarchy-apply-bluetooth-scan-duty --no-restart
