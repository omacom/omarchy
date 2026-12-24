# Suporta sa Mac

Gumagana ang Omarchy sa parehong uri ng Mac, pero kaunti lang ang pagkakapareho ng dalawang pag-install:

- **[Mga Apple Silicon Mac](#omarchy-for-apple-silicon)** (M1, M2, M3 at ang MacBook Neo) ay nag-i-install mula sa macOS, at katabi ng macOS nabubuhay ang Omarchy.
- **[Mga Intel Mac](#intel-macs)** ay nag-i-install mula sa USB stick tulad ng PC, at pinapalitan ng Omarchy ang macOS.

Nakatanggap ka ba ng abiso tungkol sa Omarchy Mac? Pumunta sa [Galing sa Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy para sa Apple Silicon

Ang Omarchy para sa Apple Silicon ay opisyal na solusyon ng Omacom. Nag-i-install ito katabi ng macOS, at pipili ka sa dalawa kapag nagsimula ang Mac mo.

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

Hindi pa sinusuportahan ang M4 at mas bagong mga Mac. Sinusubukan na ang suporta sa M4 sa edge channel at susunod na ito. Sinusuri ng installer ang Mac mo bago may baguhin ito sa kahit ano.

Sa anumang Apple Silicon Mac, kasama ang M4 at mas bago, maaari mong patakbuhin ang Omarchy sa virtual machine gamit ang [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ang kailangan mo

- macOS 15 Sequoia o mas bago, at isang administrator account
- Libreng espasyo sa disk para sa Omarchy. Nagmumungkahi ang installer ng laki at hinahayaan kang baguhin ito.
- Backup ng Mac mo, kuryente, at koneksyon sa internet. Nagda-download ang pag-install ng ilang gigabyte.

### Pag-install

Nag-i-install ka mula sa macOS. Mananatili ang macOS sa disk at hindi kailangan ng USB drive.

1. Kunin ang Omarchy Installer. I-install ito gamit ang [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   O i-download ito mula sa [omarchy.org](https://omarchy.org/#install) at buksan ito.

2. Patakbuhin ang installer. Sinusuri nito ang Mac mo, ipinapakita sa iyo ang plano, at naglalaan ng espasyo para sa Omarchy sa pamamagitan ng pagpapaliit sa partition ng macOS.
3. Kapag tapos na ang unang yugto, tapusin ang setup sa macOS Recovery, habang ginagabayan ka ng installer: i-shut down, pindutin nang matagal ang power button hanggang lumabas ang "Loading startup options", piliin ang Omarchy, at sundin ang mga hakbang.
4. Sa unang boot, piliin ang password na nag-e-encrypt sa disk ng Omarchy. Walang recovery key: kung makalimutan mo ang password, hindi na mababawi ang mga file mo sa Omarchy.

### Pagpapalipat-lipat sa Omarchy at macOS

I-shut down, pagkatapos ay pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa pagsisimula at pumili ng isa.

### Makabubuting malaman

- Sa mga M1 at M2 MacBook, gisingin mula sa pagtulog sa pamamagitan ng pagbukas ng takip o pagpindot sa power button.
- Nagsisimula ang mga bagong install sa edge [channel](47-updates.md#four-channels). May stable channel tulad sa bawat ibang makina ng Omarchy: lumipat sa ilalim ng _Update > Channel_ sa menu ng Omarchy.
- Hindi available ang Hibernation at Secure Boot sa mga Apple Silicon Mac.
- Mga tanong o problema: magtanong sa [Discord](https://discord.gg/tXFUdasqhY).

Saklaw ng [README ng installer](https://github.com/omacom/omarchy-mac-installer#readme) ang mga release channel, pag-update sa installer at pag-alis sa Omarchy.

## Mga Intel Mac

Sa simpleng pagsubok, nakakuha ang isang 2019 MacBook Pro ng 36% na pagtaas sa performance sa pamamagitan lang ng pag-install ng Omarchy.

![Parehong test suite na natapos sa loob ng 396 segundo sa macOS at 253 segundo sa Omarchy](images/macbook-omarchy.webp)

Sa Intel Mac, kailangang ang Omarchy ang **tanging** OS na naka-install. Sa panahon ng pag-install, buburahin ang drive at hindi na magbu-boot ang macOS. Maaari mo pa ring i-restore ang macOS mamaya sa pamamagitan ng Internet Recovery kung gusto mo.

### Pag-install sa Intel Mac

Basahin muna ang [Pag-install ng Omarchy](02-getting-started.md) at ihanda ang USB stick mo na may x86 ISO. Pagkatapos ay may dalawang bahaging partikular sa Mac: ang pagpapahintulot sa Mac na mag-boot mula sa USB, at pagsisimula mula sa stick.

#### 1. I-disable ang Secure Boot

Kailangang naka-off ang Secure Boot ng Apple para mag-boot ang USB stick at ang Omarchy mismo:

1. I-off ang Mac mo.
2. I-on ito at _agad_ pindutin at hawakan ang `Cmd + R` hanggang makita mong lumabas ang loading screen.
3. Piliin ang user mo at ilagay ang password mo kung hihingin.
4. Kapag nasa recovery screen na, piliin ang _Utilities > Startup Security Utility_ mula sa menu bar.
5. Ilagay ang password mo kapag hiningi para mag-authenticate.
6. Piliin ang **No Security** mula sa mga opsyon ng Secure Boot.
7. Piliin ang **Allow booting from external or removable media** mula sa mga opsyon ng External Boot.

#### 2. Simulan ang pag-install

1. Ipasok ang USB stick.
2. I-restart ang Mac mo at _agad_ pindutin at hawakan ang `Option` hanggang makita mo ang screen ng mga boot device.
3. Piliin ang orange na EFI Boot device.
4. Magpatuloy sa [pag-install nang normal](02-getting-started.md).

Awtomatikong natutukoy ng installer ang Mac hardware at inilalapat ang mga kailangang pag-aayos:

- Mga Broadcom Wi-Fi driver at firmware.
- Ang driver ng FaceTime HD camera sa mga makinang may Broadcom 1570. Dina-download ang firmware nito mula sa Apple kapag online na ang Mac, dahil offline gumagana ang installer.
- Ang driver ng SPI keyboard sa mga model ng MacBook na nangangailangan nito, at isang NVMe suspend fix para sa parehong mga model.

### Aling mga Intel Mac ang gumagana, at gaano kahusay

Depende ang gumagana karamihan sa kung aling Apple security chip ang mayroon ang Mac.

| Mac | Model | Chip | Ano ang aasahan |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Hindi gumagana ang Touch Bar at tunog |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Hindi gumagana ang Touch Bar at tunog |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Hindi gumagana ang Touch Bar at tunog |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Tingnan sa [ibaba](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Awtomatikong naka-setup |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Awtomatikong naka-setup |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Awtomatikong naka-setup |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Awtomatikong naka-setup |
| Mac mini (2018) | A1998 | T2 | Awtomatikong naka-setup |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Awtomatikong naka-setup |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Awtomatikong naka-setup |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Awtomatikong naka-setup |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Awtomatikong naka-setup |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Awtomatikong naka-setup |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Awtomatikong naka-setup |

Ginamit lang ang T1 chip sa mga unang henerasyong model ng MacBook Pro na may Touch Bar, mula sa huling bahagi ng 2016. Sumunod ang T2 chip noong 2017 at tumagal hanggang sa paglipat sa Apple Silicon noong 2020.

Sa mga model na T2, awtomatikong ise-setup ng installer ang patched na `linux-t2` kernel, ang T2 audio configuration, ang Broadcom Wi-Fi/Bluetooth firmware ng Apple, at fan control sa pamamagitan ng `t2fanrd`. Gumagana ang Touch Bar sa built-in na Boot Camp-style na suporta ng kernel.

Patuloy na nagtatrabaho ang komunidad sa mga natitirang kakulangan, kaya kung problema sa iyo ang isa, sumali sa #omarchy-on-other sa [Discord](https://discord.gg/tXFUdasqhY) at tingnan kung may napapanahong pag-aayos.

#### iMac Retina 5K (2017)

Walang T2 chip ang 2017 27-inch iMac, kaya ise-setup ito ng installer tulad ng ibang mga Intel Mac. Mayroon itong mga kilalang isyung ito:

- Hindi tumatakbo ang display sa katutubong 5120×2880 nito: dalawang tile ang panel, at isa lang ang pinapailaw ng stock driver.
- Hindi gumagana ang tunog.
- Walang epekto ang kontrol sa liwanag.
- Nai-hang ng sleep ang makina, at power cycle lang ang makakabawi dito.

Inaayos ng isang community patcher para sa model na ito ang display, tunog at liwanag: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Ang FaceTime HD camera

Dalawang bagay na dapat malaman tungkol sa built-in camera sa mga Intel Mac:

**Gumagana lang ito kapag nakapag-online na ang Mac.** Dina-download mula sa Apple ang firmware ng camera. Nagsisimula ang download sa boot at inuulit bawat 15 minuto habang ang network ang problema; kung nagbago ang file ng Apple, hihinto ito at maghihintay ng update ng Omarchy. Kung hindi lumabas ang camera:

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Sinasabi kung bakit nabigo ang download |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Sinusubukang muli ang download |

Kung natapos ang download pero wala pa rin ang camera, mag-reboot para i-load ang driver.

**Isara ang mga camera app bago ka mag-hibernate.** Nai-hang ng driver ng camera ang makina kung naka-load ito kapag nag-hibernate ang Mac, kaya ina-unload muna ito ng Omarchy, at hindi ito mai-unload habang may app na nakabukas sa camera. Sa kasong iyon, kakanselahin ang hibernation na may notification na pinapangalanan ang app: isara ito at mag-hibernate ulit. Kasama rito ang awtomatikong pag-hibernate sa kritikal na baterya, at ang suspend-then-hibernate, na tinatanggihan bago ito mag-suspend. Ang ordinaryong suspend ay tinatanggihan ng driver mismo habang nakabukas ang camera, nang walang notification.

## Galing sa Omarchy Mac

Ang Omarchy Mac, ang naunang Omarchy para sa mga Apple Silicon Mac, ay bahagi na ngayon ng Omarchy para sa Apple Silicon, at sinusuportahan ang bawat Mac na nagpatakbo nito. Patuloy na tatakbo ang kasalukuyang install mo, at patuloy pa ring mag-a-update ang mga system package nito, pero hindi na ito makakatanggap ng mga update ng Omarchy.

Walang deadline at walang in-place upgrade: magba-backup ka, aalisin ang lumang install, mag-i-install nang bago, at magre-restore. Ang mga hakbang 2 hanggang 5 ay nangyayari sa macOS, kaya buksan ang page na ito sa telepono mo bago ka mag-restart.

1. **Mag-backup mula sa Omarchy, sa labas ng Mac.** Buburahin ng pag-alis sa lumang install ito, at hindi mababasa ng macOS ang disk ng Omarchy. Kopyahin ang home folder mo sa external drive o ibang computer, kasama ang mga SSH at GPG key, mga browser profile at hindi pa na-push na trabaho. I-save ang listahan ng package mo gamit ang `pacman -Qqe > ~/packages.txt`. Mag-backup din ng macOS, dahil parehong ni-re-resize ng pag-alis at pag-install ang disk nito.
2. **Simulan ang Mac mo sa macOS.** I-shut down, pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa pagsisimula, at piliin ang macOS.
3. **I-install ang Omarchy Installer** tulad ng ipinapakita sa [Pag-install](#installing).
4. **Alisin ang lumang install.** Buksan ang Omarchy Installer at piliin ang _Installation > Remove Omarchy_. Ipinapakita nito kung ano ang buburahin nito at ibinabalik ang espasyo sa macOS. Kung hindi nito makilala ang install mo, hihinto ito nang hindi binabago ang disk. Humingi ng tulong sa [Discord](https://discord.gg/tXFUdasqhY) sa halip na manu-manong magbura ng mga partition, na maaaring magbura sa macOS.
5. **I-install ang Omarchy para sa Apple Silicon** gamit ang installer.
6. **I-restore ang mga file mo.** Ibalik ang mga setting mo nang paisa-isa sa halip na kopyahin ang lahat ng `~/.config` sa ibabaw ng mga bagong default, dahil maaaring i-override ng mga lumang setting ang mga ito.
