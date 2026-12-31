# The Apple-slot Samsung S4LN058A01 (SSUBX) AHCI PCIe SSD (144d:a801, shipped
# in Mid 2015 MacBook Pros such as MacBookPro11,4) can hang under queued
# parallel writes (NCQ) for ~80s with Aborted Command and detach the drive
# (ata1.00: detaching). Disabling NCQ prevents the queue stall.

if omarchy-hw-pci 144d:a801; then
  echo "Detected Apple Samsung SSUBX AHCI SSD (144d:a801); disabling NCQ"
  omarchy-boot-cmdline set apple-ssubx-ahci-ncq libata.force=noncq
fi
