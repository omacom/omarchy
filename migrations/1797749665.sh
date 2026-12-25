echo "Install the signed Xbox controller module when Arch linux sits beside linux-omarchy"

# The earlier swap stayed on DKMS whenever any other kernel was installed.
# Older Omarchy installs still carry Arch's linux kernel, and Secure Boot
# then refuses xpadneo-dkms. The signed module covers linux-omarchy.
omarchy-pkg-present xpadneo-dkms linux-omarchy || exit 0

kernels=$(pacman -Qqo /usr/lib/modules/*/modules.builtin 2>/dev/null | sort -u || true)
if [[ -z $kernels ]]; then
  echo "Waiting for the kernel package to finish installing"
  exit 75
fi
[[ $kernels == "linux-omarchy" || $kernels == $'linux\nlinux-omarchy' ]] || exit 0

while read -r pattern; do
  case linux-omarchy in $pattern) exit 0 ;; esac
done < <(LC_ALL=C pacman-conf IgnorePkg 2>/dev/null || true)

installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(pacman -Si linux-omarchy-xpadneo 2>/dev/null | grep -o -m1 'linux-omarchy=[^ ]*' || true)

if [[ $offered != "linux-omarchy=$installed" ]] || ! pacman -Si xpadneo &>/dev/null; then
  echo "Waiting for linux-omarchy-xpadneo $installed to reach this machine's packages"
  exit 75
fi

sudo pacman -S --noconfirm --needed --ask 4 linux-omarchy-xpadneo xpadneo
sudo modprobe hid_xpadneo 2>/dev/null || true
