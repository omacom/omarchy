# Suporta sa Mac

## Omarchy para sa Apple Silicon

Ang Omarchy para sa Apple Silicon ay isang opisyal na solusyon ng Omacom, unang inilabas kasama ng Omarchy 4.5. Nag-i-install ito katabi ng macOS, at pipili ka sa dalawa kapag nagsimula ang Mac mo.

Nakakuha ka ba ng abiso tungkol sa Omarchy Mac? Pumunta sa [Galing sa Omarchy Mac](#coming-from-omarchy-mac).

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

Hindi pa sinusuportahan ang M4 at mas bagong mga Mac. Sinusubukan na ang suporta para sa M4 sa edge channel at susunod na ito. Sinusuri ng installer ang Mac mo bago may baguhin ito.

Sa anumang Apple Silicon Mac, kabilang ang M4 at mas bago, maaari mong patakbuhin ang Omarchy sa isang virtual machine gamit ang [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ano ang kailangan mo

- macOS 15 Sequoia o mas bago, at isang administrator account
- Libreng espasyo sa disk para sa Omarchy. Magmumungkahi ang installer ng laki at hahayaan kang baguhin ito.
- Isang backup ng Mac mo, kuryente, at koneksyon sa internet. Nagda-download ang pag-install ng ilang gigabyte.

### Pag-install

Mag-i-install ka mula sa macOS. I-install ang Omarchy Installer gamit ang [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

O i-download ang Omarchy Installer mula sa [omarchy.org](https://omarchy.org/#install) at buksan ito.

Sinusuri ng installer ang Mac mo, ipinapakita sa iyo ang plano, at naglalaan ng espasyo para sa Omarchy sa pamamagitan ng pagpapaliit sa partition ng macOS. Mananatili ang macOS sa disk at hindi kailangan ng USB drive. Kapag tapos na ang unang yugto, gagabayan ka nito sa pagtatapos ng setup sa macOS Recovery: patayin, pindutin nang matagal ang power button hanggang lumabas ang "Loading startup options", piliin ang Omarchy, at sundin ang mga hakbang.

Sa unang boot, hihingi ang Omarchy ng password na nag-e-encrypt sa disk nito. Walang recovery key: kung makalimutan mo ang password, hindi na mababawi ang mga file mo sa Omarchy.

Para lumipat sa pagitan ng Omarchy at macOS sa ibang pagkakataon, patayin, pagkatapos ay pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa startup at pumili ng isa.

### Galing sa Omarchy Mac

Bahagi na ngayon ang Omarchy Mac ng Omarchy para sa Apple Silicon, at sinusuportahan ang bawat Mac na nagpatakbo nito. Patuloy na gumagana ang kasalukuyan mong install, at patuloy pa ring nag-a-update ang mga system package nito, pero hindi na ito makakatanggap ng mga update ng Omarchy. Walang deadline at walang in-place upgrade: magba-back up ka, aalisin mo ang lumang install, mag-i-install ka nang bago, at ibabalik mo ang mga file. Sa macOS ginagawa ang mga Hakbang 2 hanggang 5, kaya buksan ang page na ito sa telepono mo bago ka mag-restart.

1. **Mag-back up mula sa Omarchy, palayo sa Mac.** Mababura ang lumang install kapag inalis ito, at hindi mababasa ng macOS ang disk ng Omarchy. Kopyahin ang home folder mo sa isang external drive o ibang computer, kabilang ang mga SSH at GPG key, mga profile ng browser at trabahong hindi pa naitutulak. I-save ang listahan ng package mo gamit ang `pacman -Qqe > ~/packages.txt`. Mag-back up din ng macOS, dahil parehong babaguhin ng pag-alis at pag-install ang laki ng disk nito.
2. **Simulan ang Mac mo sa macOS.** Patayin, pindutin nang matagal ang power button hanggang lumabas ang mga opsyon sa startup, at piliin ang macOS.
3. **I-install ang Omarchy Installer** gaya ng ipinapakita sa [Pag-install](#installing).
4. **Alisin ang lumang install.** Buksan ang Omarchy Installer at piliin ang Installation > Remove Omarchy. Ipapakita nito kung ano ang buburahin nito at ibabalik ang espasyo sa macOS. Kung hindi nito makilala ang install mo, hihinto ito nang hindi binabago ang disk. Humingi ng tulong sa [Discord](https://discord.gg/tXFUdasqhY) sa halip na manu-manong magbura ng mga partition, na maaaring magbura sa macOS.
5. **I-install ang Omarchy para sa Apple Silicon** gamit ang installer.
6. **Ibalik ang mga file mo.** Ibalik ang mga setting mo nang paunti-unti sa halip na kopyahin ang lahat ng `~/.config` papunta sa mga bagong default, dahil maaaring patungan ng mga lumang setting ang mga ito.

### Mabuting malaman

- Sa mga M1 at M2 MacBook, gisingin mula sa sleep sa pamamagitan ng pagbukas ng takip o pagpindot sa power button.
- May stable channel ang Omarchy para sa Apple Silicon tulad ng bawat ibang Omarchy machine. Lumipat sa ilalim ng _Update > Channel_ sa menu ng Omarchy.
- Mga tanong o problema: magtanong sa aming [Discord](https://discord.gg/tXFUdasqhY).

Sinasaklaw ng [README ng installer](https://github.com/omacom/omarchy-mac-installer#readme) ang mga release channel, pag-update sa installer at pag-alis ng Omarchy.

## Mga Intel Mac

Sa isang simpleng pagsubok, nakakuha kami ng 36% na pagtaas ng performance sa isang 2019 MacBook Pro sa pamamagitan lang ng pag-install ng Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Pag-install ng Omarchy sa Mac

Sinusuportahan lang ng Omarchy sa ngayon na ito ang **tanging** OS na naka-install. Sa panahon ng pag-install, buburahin ang drive at hindi na mabu-boot ang MacOS.

Maaari mo pa rin itong ibalik sa ibang pagkakataon sa pamamagitan ng Internet Recovery kung gusto mo.

Para sa bahaging ito, ipagpapalagay naming nasuri mo na ang [Pagsisimula](02-getting-started.md) at handa na ang USB drive mo. Kung hindi pa, sige, gawin mo na iyon ngayon.

#### I-disable ang Secure Boot

Kailangang i-disable ang Secure Boot ng Apple para ma-boot ang bootable USB, pati na rin ang OS. Para i-disable ito, gawin ang sumusunod:

1. Patayin ang Mac mo
2. Buksan ito at _agad_ pindutin nang matagal ang Command-R hanggang makita mong lumabas ang loading screen
3. Piliin ang user mo at ilagay ang password mo kung hihingin
4. Kapag nasa recovery screen ka na, piliin ang **Utilities > Startup Security Utility** mula sa menubar
5. Ilagay ang password mo kapag hiningi para mag-authenticate
6. Piliin ang "No Security" mula sa mga opsyon ng Secure Boot
7. Piliin ang "Allow booting from external or removable media" mula sa mga opsyon ng External Boot

#### Simulan ang Pag-install

1. Ipasok ang USB drive
2. I-restart ang Mac mo at _agad_ pindutin nang matagal ang Option hanggang makita mo ang screen ng mga boot device
3. Piliin ang kulay-kahel na EFI Boot device
4. Magpatuloy sa [pag-install gaya ng karaniwan](02-getting-started.md)

Awtomatikong nade-detect ng installer ang hardware ng Mac at inilalapat ang mga kailangang ayos: mga Broadcom Wi-Fi driver at firmware, ang FaceTime HD camera driver sa mga makinang may Broadcom 1570 (mada-download ang firmware nito mula sa Apple kapag online na ang Mac, dahil gumagana nang offline ang installer), ang SPI keyboard driver sa mga model ng MacBook na nangangailangan nito, at isang NVMe suspend fix para sa parehong mga model na iyon.

### Mga Kilalang Limitasyon

Palaging nagtatrabaho ang mga miyembro ng komunidad sa mga solusyon sa mga hamong ito kaya kung problema ito para sa iyo, sumali sa #omarchy-on-other sa aming [Discord](https://discord.gg/tXFUdasqhY) at tingnan kung may mga napapanahong paraan para lutasin ang mga ito.

#### FaceTime HD Camera

Nagha-hang ang makina dahil sa camera driver kung naka-load ito kapag nag-hibernate ang Mac, kaya ina-unload muna ito. Hindi ito maia-unload habang may app na nakabukas ang camera, kaya kinakansela ang hibernation na may notification na pinapangalanan ang app: isara ito at mag-hibernate ulit. Kasama rito ang awtomatikong pag-hibernate kapag kritikal na ang baterya, at ang suspend-then-hibernate, na tinatanggihan bago ito mag-suspend. Ang ordinaryong suspend ay tinatanggihan ng driver mismo habang nakabukas ang camera, nang walang notification.

Mada-download ang firmware ng camera mula sa Apple, kaya gagana lang ang camera kapag naging online na ang Mac. Nagsisimula ang download sa boot at inuulit tuwing 15 minuto habang ang network ang problema; kung nagbago ang file ng Apple, hihinto ito at maghihintay ng update ng Omarchy. Kung hindi lumalabas ang camera, sasabihin ng `journalctl -u facetimehd-firmware-fetcher` kung bakit, susubukan ulit ng `sudo systemctl restart facetimehd-firmware-fetcher`, at ilo-load ng reboot ang driver kung natapos ang download pero wala pa rin ang camera.

#### Mga Device na may T1 Chip

Ipinakilala ang Apple T1 chip noong huling bahagi ng 2016 at eksklusibong ginamit sa mga unang henerasyong model ng MacBook Pro na may Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Mga Kilalang Isyu

- Hindi gumagana ang Touch Bar
- Hindi gumagana ang tunog

#### Mga Device na may T2 Chip

Ipinakilala ang Apple T2 Security Chip noong 2017. Itinigil ang T2 chip kasabay ng paglipat sa Apple silicon (mga M-series chip) simula noong 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Sa mga model na ito, awtomatikong sine-set up ng installer ang naka-patch na `linux-t2` kernel, ang configuration ng audio ng T2, ang Broadcom Wi-Fi/Bluetooth firmware ng Apple, at ang fan control sa pamamagitan ng `t2fanrd`. Gumagana ang Touch Bar sa built-in na Boot Camp-style na suporta ng kernel.

#### iMac Retina 5K (2017)

Walang T2 chip ang 2017 27-inch na iMac, kaya sine-set up ito ng installer tulad ng ibang mga Intel Mac.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Mga Kilalang Isyu

- Hindi tumatakbo ang display sa native nitong 5120×2880: dalawang tile ang panel, at isa lang ang pinapailaw ng stock driver
- Hindi gumagana ang tunog
- Walang epekto ang brightness control
- Nagha-hang ang makina sa sleep; power cycle lang ang makakabawi nito

Inaayos ng isang community patcher para sa model na ito ang display, tunog at brightness: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
