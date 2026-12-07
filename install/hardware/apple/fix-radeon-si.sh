# MacBookPro11,5's Venus XT dGPU is Southern Islands: both radeon and
# amdgpu claim it, and amdgpu's experimental SI support freezes these
# machines (hard hangs running normally, black screen on switcheroo OFF).
# Pin the arbitration to radeon, which binds cleanly and survives suspend
# cycles. Verified on MacBookPro11,5 with radeon 2.51.0; MacBookPro11,4
# carries the same dGPU and is the evident next candidate on field report.
dmi_product="${OMARCHY_DMI_PRODUCT:-/sys/class/dmi/id/product_name}"
limine_dir="${OMARCHY_LIMINE_ENTRY_TOOL_D:-/etc/limine-entry-tool.d}"
drm_dir="${OMARCHY_DRM_CLASS:-/sys/class/drm}"
dropin="$limine_dir/radeon-si.conf"

product_name="$(cat "$dmi_product" 2>/dev/null || true)"

# The PCI vendor of the card driving the internal panel, or nothing when no
# internal connector reports connected. Pinning the dGPU is only safe while
# the panel is not on that dGPU: on an 11,5 whose eDP-1 runs on the AMD card,
# these flags leave radeon responsible for the panel and deep S3, s2idle and
# pm_test=platform all hang (field report on this change). With the panel on
# the iGPU they only move an idle dGPU, which is the case verified here.
# Unknown is treated as unsafe rather than pinned: a hang is the worse outcome.
internal_panel_vendor() {
  local connector card

  for connector in "$drm_dir"/card*-eDP-1 "$drm_dir"/card*-LVDS-1 "$drm_dir"/card*-DSI-1; do
    [[ -e $connector ]] || continue
    [[ $(cat "$connector/status" 2>/dev/null) == connected ]] || continue
    card=${connector##*/}
    card=${card%%-*}
    cat "$drm_dir/$card/device/vendor" 2>/dev/null && return 0
  done
}

if [[ $product_name == "MacBookPro11,5" ]]; then
  panel_vendor="$(internal_panel_vendor)"

  if [[ $panel_vendor == 0x8086 ]]; then
    echo "Detected MacBookPro11,5 dGPU; arbitrating Southern Islands to radeon"

    [[ -d $limine_dir ]] || sudo mkdir -p "$limine_dir"
    if [[ ! -f $dropin ]]; then
      sudo tee "$dropin" >/dev/null <<'EOF'
# MacBookPro11,5: Venus XT is Southern Islands; amdgpu's experimental SI
# support hangs these machines, so pin the arbitration to radeon.
KERNEL_CMDLINE[default]+=" radeon.si_support=1 amdgpu.si_support=0"
EOF
    fi
  elif [[ -n $panel_vendor ]]; then
    echo "Detected MacBookPro11,5 with its panel on another GPU ($panel_vendor); leaving driver arbitration alone"
  else
    echo "Detected MacBookPro11,5 but could not tell which GPU drives its panel; leaving driver arbitration alone"
  fi
fi
