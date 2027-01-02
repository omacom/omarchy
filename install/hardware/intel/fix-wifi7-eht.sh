# Temporary fix for Intel Wi-Fi 7 adapters
# Disable WiFi 7 (EHT/802.11be) on Intel BE200/BE201/BE211 cards.
# BE200/BE211: the iwlwifi driver has a broken EHT RX data path — APs drop to
# MCS 0 NSS 1 when EHT is negotiated, making WiFi unusable.
# BE201 (Arrow Lake CNVi, 8086:7740): MLO roaming between mesh nodes fails
# group-key rekey and drops the connection.
# Disabling EHT falls back to WiFi 6 (HE/802.11ax).
# This should be removed when Intel fixes the firmware/driver.

if omarchy-hw-pci 8086:e440 8086:272b 8086:7740; then
  mkdir -p /etc/modprobe.d
  cat > /etc/modprobe.d/iwlwifi-disable-eht.conf <<'EOF'
# Temporary fix for Intel BE200/BE201/BE211
# Disable WiFi 7 (EHT) — broken RX rate adaptation on BE200/BE211,
# and MLO roaming drops on BE201.
# Remove this file when fixes land in the iwlwifi EHT data path
options iwlwifi disable_11be=Y
EOF
fi
