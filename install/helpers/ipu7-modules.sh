# Print the packages that carry the IPU7 and v4l2loopback kernel modules for
# this machine. A machine whose only kernel is linux-omarchy takes the signed
# modules built with it. Any other kernel needs DKMS, and so does a machine
# that already has the DKMS packages.

omarchy_ipu7_module_packages() {
  local found=0 pkgbase
  local ipu7_pkg=linux-omarchy-ipu7 v4l2_pkg=linux-omarchy-v4l2loopback

  if omarchy-hw-x86 && omarchy-pkg-present linux-omarchy; then
    for pkgbase in /usr/lib/modules/*/pkgbase; do
      [[ -f $pkgbase ]] || continue
      if [[ $(<"$pkgbase") != "linux-omarchy" ]]; then
        found=0
        break
      fi
      found=1
    done
  fi

  if (( found )); then
    omarchy-pkg-present intel-ipu7-drivers-dkms && ipu7_pkg=intel-ipu7-drivers-dkms
    omarchy-pkg-present v4l2loopback-dkms && v4l2_pkg=v4l2loopback-dkms
  else
    ipu7_pkg=intel-ipu7-drivers-dkms
    v4l2_pkg=v4l2loopback-dkms
  fi

  echo "$ipu7_pkg $v4l2_pkg"
}
