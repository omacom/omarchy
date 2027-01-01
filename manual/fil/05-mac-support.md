# Suporta sa Mac

Gumagana ang Omarchy sa parehong klase ng Mac, pero halos walang pagkakapareho ang dalawang pag-install:

- **[Mga Apple Silicon Mac](#omarchy-for-apple-silicon)** (M1, M2, M3 at ang MacBook Neo) ay nag-i-install mula sa macOS, at nabubuhay ang Omarchy katabi ng macOS.
- **[Mga Intel Mac](#intel-macs)** ay nag-i-install mula sa isang USB stick tulad ng isang PC, at pinapalitan ng Omarchy ang macOS.

May natanggap kang abiso tungkol sa Omarchy Mac? Pumunta sa [Galing sa Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy para sa Apple Silicon

Ang Omarchy para sa Apple Silicon ay isang opisyal na solusyon ng Omacom. Nag-i-install ito katabi ng macOS, at pipili ka sa dalawa kapag nagsimula ang Mac mo.

Gumagana ito sa mga Mac na ito:

| Mac | Mga Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Hindi pa sinusuportahan ang M4 at mas bagong mga Mac. Sinusubukan ang suporta sa M4 sa edge channel at susunod na ito. Sinusuri ng installer ang Mac mo bago ito may baguhin.

Sa anumang Apple Silicon Mac, kasama ang M4 at mas bago, maaari mong patakbuhin ang Omarchy sa isang virtual machine gamit ang [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ang kailangan mo

- macOS 15 Sequoia o mas bago, at isang administrator account
- Libreng espasyo sa disk para sa Omarchy. Nagmumungkahi ang installer ng laki at hinahayaan kang baguhin ito.
- Isang backup ng Mac mo, kuryente, at isang koneksyon sa internet. Nagda-download ang pag-install ng ilang gigabyte.

### Pag-install

Mag-i-install ka mula sa macOS. Mananatili ang macOS sa disk at hindi kailangan ng USB drive.

1. Kunin ang Omarchy Installer. Maaari mo itong i-install gamit ang [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   O i-download ito mula sa [omarchy.org](https://omarchy.org/#install) at buksan ito.

2. Patakbuhin ang installer. Sinusuri nito ang Mac mo, ipinapakita sa iyo ang plano, at nagbibigay ng espasyo para sa Omarchy sa pamamagitan ng pagpapaliit sa partition ng macOS.
3. Kapag tapos na ang unang yugto, tapusin ang setup sa macOS Recovery, habang ginagabayan ka ng installer: mag-shut down, pindutin nang matagal ang power button hanggang lumabas ang "Loading startup options", piliin ang Omarchy, at sundin ang mga hakbang.
4. Sa unang pag-boot, piliin ang password na nag-e-encrypt sa disk ng Omarchy. Walang recovery key: kung makalimutan mo ang password, hindi na mababawi ang mga file mo sa Omarchy.

### Pagpapalit sa pagitan ng Omarchy at macOS

Mag-shut down, pagkatapos ay pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa startup at pumili ng isa.

### Mabuting malaman

- Sa M1 at M2 na mga MacBook, gisingin mula sa pagtulog sa pamamagitan ng pagbukas ng takip o pagpindot sa power button.
- Nagsisimula ang mga bagong install sa edge [channel](47-updates.md#four-channels). Mayroong stable channel tulad sa bawat ibang makinang Omarchy: lumipat sa ilalim ng _Update > Channel_ sa menu ng Omarchy.
- Hindi available ang Hibernation at Secure Boot sa mga Apple Silicon Mac.
- Mga tanong o problema: magtanong sa [Discord](https://discord.gg/tXFUdasqhY).

Saklaw ng [README ng installer](https://github.com/omacom/omarchy-mac-installer#readme) ang mga release channel, pag-update sa installer at pag-alis sa Omarchy.

## Mga Intel Mac

Sa isang simpleng pagsubok, nakakuha ng 36% na pagtaas ng performance ang isang 2019 MacBook Pro sa pamamagitan lang ng pag-install ng Omarchy.

![Ang parehong test suite na natapos sa loob ng 396 segundo sa macOS at 253 segundo sa Omarchy](images/macbook-omarchy.webp)

Sa isang Intel Mac, kailangang ang Omarchy ang **tanging** OS na naka-install. Sa panahon ng pag-install, mabubura ang drive at hindi na magbu-boot ang macOS. Maaari mo pa ring i-restore ang macOS mamaya sa pamamagitan ng Internet Recovery kung gusto mo.

### Pag-install sa isang Intel Mac

Basahin muna ang [Pag-install ng Omarchy](02-getting-started.md) at ihanda ang USB stick mo na may x86 ISO. Pagkatapos ay may dalawang bahaging tukoy sa Mac: ang hayaan ang Mac na mag-boot mula sa USB, at ang pagsisimula mula sa stick.

#### 1. I-disable ang Secure Boot

Kailangang naka-off ang Secure Boot ng Apple para mag-boot ang USB stick at ang Omarchy mismo:

1. Patayin ang Mac mo.
2. Buksan ito at _agad_ pindutin nang matagal ang `Cmd + R` hanggang makita mong lumabas ang loading screen.
3. Piliin ang user mo at ilagay ang password mo kung hihingin.
4. Kapag nasa recovery screen na, piliin ang _Utilities > Startup Security Utility_ mula sa menu bar.
5. Ilagay ang password mo kapag hiniling na mag-authenticate.
6. Piliin ang **No Security** mula sa mga opsyon ng Secure Boot.
7. Piliin ang **Allow booting from external or removable media** mula sa mga opsyon ng External Boot.

#### 2. Simulan ang pag-install

1. Ipasok ang USB stick.
2. I-restart ang Mac mo at _agad_ pindutin nang matagal ang `Option` hanggang makita mo ang isang screen ng mga boot device.
3. Piliin ang kulay kahel na EFI Boot device.
4. Magpatuloy sa [pag-install nang normal](02-getting-started.md).

Natutukoy ng installer ang Mac hardware at awtomatikong inilalapat ang mga kailangang ayos:

- Mga driver at firmware ng Broadcom Wi-Fi.
- Ang driver ng FaceTime HD camera sa mga makinang may Broadcom 1570. Dina-download ang firmware nito mula sa Apple kapag online na ang Mac, dahil gumagana offline ang installer.
- Ang driver ng SPI keyboard sa mga modelong MacBook na nangangailangan nito, at isang NVMe suspend fix para sa parehong mga modelong iyon.

### Aling mga Intel Mac ang gumagana, at gaano kahusay

Nakasalalay karamihan sa kung aling Apple security chip ang mayroon ang Mac kung ano ang gumagana.

| Mac | Modelo | Chip | Ano ang aasahan |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Wala | Awtomatikong nase-setup |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Hindi gumagana ang Touch Bar at tunog |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Hindi gumagana ang Touch Bar at tunog |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Hindi gumagana ang Touch Bar at tunog |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Wala | Tingnan [sa ibaba](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Awtomatikong nase-setup |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Awtomatikong nase-setup |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Awtomatikong nase-setup |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Awtomatikong nase-setup |
| Mac mini (2018) | A1998 | T2 | Awtomatikong nase-setup |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Awtomatikong nase-setup |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Awtomatikong nase-setup |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Awtomatikong nase-setup |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Awtomatikong nase-setup |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Awtomatikong nase-setup |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Awtomatikong nase-setup |

Ginamit lang ang T1 chip sa mga unang henerasyong modelong MacBook Pro na may Touch Bar, mula sa huling bahagi ng 2016. Sumunod ang T2 chip noong 2017 at tumagal hanggang sa paglipat sa Apple Silicon noong 2020.

Sa mga T2 model, awtomatikong sine-setup ng installer ang naka-patch na `linux-t2` kernel, ang T2 audio configuration, ang Broadcom Wi-Fi/Bluetooth firmware ng Apple, at fan control sa pamamagitan ng `t2fanrd`. Gumagana ang Touch Bar sa built-in na Boot Camp-style support ng kernel.

Palaging nagtatrabaho ang komunidad sa mga natitirang kakulangan, kaya kung problema ito para sa iyo, sumali sa #omarchy-on-other sa [Discord](https://discord.gg/tXFUdasqhY) at tingnan kung mayroong napapanahong ayos.

#### iMac Retina 5K (2017)

Walang T2 chip ang 2017 na 27-inch iMac, kaya sine-setup ito ng installer tulad ng ibang mga Intel Mac. Mayroon itong mga kilalang isyung ito:

- Hindi tumatakbo ang display sa katutubo nitong 5120×2880: dalawang tile ang panel, at isang tile lang ang pinapailaw ng stock driver.
- Hindi gumagana ang tunog.
- Walang epekto ang kontrol sa brightness.
- Nagha-hang ang makina sa pagtulog, at isang power cycle lang ang nakakabawi dito.

Inaayos ng isang community patcher para sa modelong ito ang display, tunog at brightness: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Ang FaceTime HD camera

Dalawang bagay na dapat malaman tungkol sa built-in camera sa mga Intel Mac:

**Gumagana lang ito kapag nakapag-online na ang Mac.** Dina-download mula sa Apple ang firmware ng camera. Nagsisimula ang pag-download sa pag-boot at inuulit bawat 15 minuto habang ang network ang problema; kung nagbago ang file ng Apple, hihinto ito at maghihintay ng isang update ng Omarchy. Kung hindi lumalabas ang camera:

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Sinasabi kung bakit nabigo ang pag-download |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Sinusubukan ulit ang pag-download |

Kung natapos ang pag-download pero wala pa rin ang camera, mag-reboot para i-load ang driver.

**Isara ang mga camera app bago ka mag-hibernate.** Nagha-hang sa makina ang driver ng camera kung naka-load ito kapag nag-hibernate ang Mac, kaya ina-unload muna ito ng Omarchy, at hindi ito ma-unload habang may app na nakabukas sa camera. Sa ganoong kaso, nakakansela ang hibernation na may notification na pinapangalanan ang app: isara ito at mag-hibernate ulit. Kasama dito ang awtomatikong pag-hibernate sa isang kritikal na baterya, at ang suspend-then-hibernate, na tinatanggihan bago ito mag-suspend. Tinatanggihan ng driver mismo ang ordinaryong suspend habang nakabukas ang camera, nang walang notification.

## Galing sa Omarchy Mac

Ang Omarchy Mac, ang naunang Omarchy para sa mga Apple Silicon Mac, ay bahagi na ngayon ng Omarchy para sa Apple Silicon, at suportado ang bawat Mac na nagpatakbo nito. Patuloy na tumatakbo ang kasalukuyan mong install, at patuloy pa ring nag-a-update ang mga system package nito, pero hindi na ito makakatanggap ng mga update ng Omarchy.

Walang deadline at walang in-place upgrade: magba-back up ka, aalisin mo ang lumang install, mag-i-install nang bago, at ire-restore. Nangyayari ang mga Hakbang 2 hanggang 5 sa macOS, kaya buksan ang page na ito sa telepono mo bago ka mag-restart.

1. **Mag-back up mula sa Omarchy, sa labas ng Mac.** Nabubura ang lumang install kapag inalis ito, at hindi mabasa ng macOS ang disk ng Omarchy. Kopyahin ang home folder mo sa isang external drive o ibang computer, kasama ang mga SSH at GPG key, mga browser profile at hindi pa na-push na trabaho. I-save ang listahan ng package mo gamit ang `pacman -Qqe > ~/packages.txt`. Mag-back up din ng macOS, dahil parehong ni-re-resize ng pag-alis at pag-install ang disk nito.
2. **Simulan ang Mac mo sa macOS.** Mag-shut down, pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa startup, at piliin ang macOS.
3. **I-install ang Omarchy Installer** tulad ng ipinapakita sa [Pag-install](#installing).
4. **Alisin ang lumang install.** Buksan ang Omarchy Installer at piliin ang _Installation > Remove Omarchy_. Ipinapakita nito kung ano ang buburahin nito at ibinabalik ang espasyo sa macOS. Kung hindi nito nakilala ang install mo, hihinto ito nang hindi binabago ang disk. Humingi ng tulong sa [Discord](https://discord.gg/tXFUdasqhY) sa halip na burahin ang mga partition nang manu-mano, na maaaring magbura sa macOS.
5. **I-install ang Omarchy para sa Apple Silicon** gamit ang installer.
6. **I-restore ang mga file mo.** Ibalik ang mga setting mo nang paunti-unti sa halip na kopyahin ang buong `~/.config` sa ibabaw ng mga bagong default, dahil maaaring i-override ng mga lumang setting ang mga ito.
