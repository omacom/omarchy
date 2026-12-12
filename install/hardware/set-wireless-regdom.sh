# Persist wireless regulatory domain based on the target timezone. Install is
# followed by reboot, so don't mutate live Wi-Fi state with `iw reg set`.
regdom_file=/etc/conf.d/wireless-regdom
[[ -f $regdom_file ]] || exit 0

if grep -q '^WIRELESS_REGDOM=' "$regdom_file"; then
  exit 0
fi

timezone=""
if [[ -e /etc/localtime ]]; then
  timezone=$(readlink -f /etc/localtime || true)
  timezone=${timezone#/usr/share/zoneinfo/}
fi

country="${timezone%%/*}"
zone_tab=/usr/share/zoneinfo/zone.tab
if [[ ! $country =~ ^[A-Z]{2}$ && -n $timezone && -f $zone_tab ]]; then
  country=$(awk -v tz="$timezone" '$3 == tz {print $1; exit}' "$zone_tab")
fi

# timedatectl list-timezones includes single-country legacy tzdata names
# absent from zone.tab (e.g. Canada/*, EST5EDT, Japan). Names shared across
# countries (e.g. UTC, GMT, CET, EST, MST) intentionally stay unmapped.
if [[ ! $country =~ ^[A-Z]{2}$ && -n $timezone ]]; then
  case $timezone in
    Australia/*) country=AU ;;
    Brazil/*) country=BR ;;
    Canada/*) country=CA ;;
    Chile/*) country=CL ;;
    Cuba) country=CU ;;
    Egypt) country=EG ;;
    Eire) country=IE ;;
    EST5EDT | CST6CDT | MST7MDT | PST8PDT | HST | Navajo) country=US ;;
    GB-Eire) country=GB ;;
    Hongkong) country=HK ;;
    Iceland) country=IS ;;
    Iran) country=IR ;;
    Israel) country=IL ;;
    Jamaica) country=JM ;;
    Japan) country=JP ;;
    Kwajalein) country=MH ;;
    Libya) country=LY ;;
    Mexico/*) country=MX ;;
    NZ-CHAT) country=NZ ;;
    Poland) country=PL ;;
    Portugal) country=PT ;;
    PRC) country=CN ;;
    ROC) country=TW ;;
    ROK) country=KR ;;
    Singapore) country=SG ;;
    Turkey) country=TR ;;
    W-SU) country=RU ;;
  esac
fi

if [[ $country =~ ^[A-Z]{2}$ ]]; then
  if (( EUID == 0 )); then
    printf 'WIRELESS_REGDOM="%s"\n' "$country" >>"$regdom_file"
  else
    printf 'WIRELESS_REGDOM="%s"\n' "$country" | sudo tee -a "$regdom_file" >/dev/null
  fi
fi
