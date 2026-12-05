# Usaidizi wa Mac

## Omarchy kwa Apple Silicon

Omarchy for Apple Silicon ni suluhisho rasmi la Omacom, lililotolewa kwa mara ya kwanza na Omarchy 4.5. Husakinika kando ya macOS, na unachagua kati ya hizo mbili Mac yako inapoanza.

Umepata arifa kuhusu Omarchy Mac? Nenda kwenye [Unatoka Omarchy Mac](#coming-from-omarchy-mac).

Hufanya kazi kwenye Mac hizi:

| Mac | Chipu |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac za M4 na mpya zaidi bado haziungwi mkono. Usaidizi wa M4 unajaribiwa kwenye edge channel na unakuja baadaye. Kisakinishi hukagua Mac yako kabla hakijabadilisha chochote.

Kwenye Mac yoyote ya Apple Silicon, ikiwemo M4 na mpya zaidi, unaweza kuendesha Omarchy kwenye mashine pepe kwa [Try Omarchy](https://github.com/omacom/try-omarchy).

### Unachohitaji

- macOS 15 Sequoia au mpya zaidi, na akaunti ya msimamizi
- Nafasi tupu ya diski kwa ajili ya Omarchy. Kisakinishi hupendekeza ukubwa na hukuruhusu kuubadilisha.
- Nakala rudufu ya Mac yako, umeme, na muunganisho wa intaneti. Usakinishaji hupakua gigabaiti kadhaa.

### Kusakinisha

Unasakinisha kutoka macOS. Sakinisha Omarchy Installer kwa [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Au pakua Omarchy Installer kutoka [omarchy.org](https://omarchy.org/#install) na uifungue.

Kisakinishi hukagua Mac yako, hukuonyesha mpango, na hufanya nafasi kwa ajili ya Omarchy kwa kupunguza ukubwa wa partition ya macOS. macOS hubaki kwenye diski na hakuna kiendeshi cha USB kinachohitajika. Hatua ya kwanza ikikamilika, hukuongoza kukamilisha usanidi katika macOS Recovery: zima, shikilia kitufe cha kuwasha hadi "Loading startup options" ionekane, chagua Omarchy, na ufuate hatua.

Kwenye kuwasha kwa mara ya kwanza, Omarchy huomba nenosiri linalosimba diski yake kwa njia fiche. Hakuna ufunguo wa kurejesha: ukisahau nenosiri, faili zako za Omarchy haziwezi kurejeshwa.

Ili kubadilisha kati ya Omarchy na macOS baadaye, zima, kisha shikilia kitufe cha kuwasha hadi chaguo za kuanzisha zionekane na uchague moja.

### Unatoka Omarchy Mac

Omarchy Mac sasa ni sehemu ya Omarchy for Apple Silicon, na kila Mac iliyoiendesha inaungwa mkono. Usakinishaji wako wa sasa unaendelea kufanya kazi, na vifurushi vyake vya mfumo bado vinasasishwa, lakini haupati tena masasisho ya Omarchy. Hakuna tarehe ya mwisho na hakuna uboreshaji wa mahali palepale: unahifadhi nakala, unaondoa usakinishaji wa zamani, unasakinisha upya, na unarejesha. Hatua 2 hadi 5 hufanyika katika macOS, kwa hiyo fungua ukurasa huu kwenye simu yako kabla hujawasha upya.

1. **Hifadhi nakala kutoka Omarchy, nje ya Mac.** Kuondoa usakinishaji wa zamani huufuta, na macOS haiwezi kusoma diski ya Omarchy. Nakili folda yako ya nyumbani kwenye kiendeshi cha nje au kompyuta nyingine, ikiwemo funguo za SSH na GPG, wasifu wa kivinjari na kazi ambayo haijasukumwa. Hifadhi orodha yako ya vifurushi kwa `pacman -Qqe > ~/packages.txt`. Hifadhi nakala ya macOS pia, kwa kuwa kuondoa na kusakinisha vyote hubadilisha ukubwa wa diski yake.
2. **Anzisha Mac yako katika macOS.** Zima, shikilia kitufe cha kuwasha hadi chaguo za kuanzisha zionekane, na uchague macOS.
3. **Sakinisha Omarchy Installer** kama inavyoonyeshwa katika [Kusakinisha](#installing).
4. **Ondoa usakinishaji wa zamani.** Fungua Omarchy Installer na uchague Installation > Remove Omarchy. Huonyesha kitakachofuta na hurudisha nafasi kwa macOS. Isipoutambua usakinishaji wako, husimama bila kubadilisha diski. Omba msaada katika [Discord](https://discord.gg/tXFUdasqhY) badala ya kufuta partitions kwa mkono, jambo linaloweza kufuta macOS.
5. **Sakinisha Omarchy for Apple Silicon** kwa kisakinishi.
6. **Rejesha faili zako.** Rudisha mipangilio yako kipande kimoja kwa wakati badala ya kunakili `~/.config` yote juu ya mipangilio chaguo-msingi mipya, kwa kuwa mipangilio ya zamani inaweza kuibatilisha.

### Vizuri kujua

- Kwenye MacBook za M1 na M2, amka kutoka usingizini kwa kufungua kifuniko au kubonyeza kitufe cha kuwasha.
- Omarchy for Apple Silicon ina stable channel kama kila mashine nyingine ya Omarchy. Badilisha chini ya _Update > Channel_ katika menyu ya Omarchy.
- Maswali au matatizo: uliza katika [Discord](https://discord.gg/tXFUdasqhY) yetu.

[README ya kisakinishi](https://github.com/omacom/omarchy-mac-installer#readme) inaeleza kuhusu release channels, kusasisha kisakinishi na kuondoa Omarchy.

## Mac za Intel

Katika jaribio rahisi, tuliweza kupata ongezeko la 36% la utendaji kwenye MacBook Pro ya 2019 kwa kusakinisha Omarchy tu.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Kusakinisha Omarchy kwenye Mac

Omarchy kwa sasa inaunga mkono kuwa **pekee** OS iliyosakinishwa tu. Wakati wa usakinishaji, kiendeshi kitafutwa na MacOS haitoweza kuwashwa tena.

Bado unaweza kuirejesha baadaye kupitia Internet Recovery ukipenda.

Kwa ajili ya sehemu hii, tutadhani tayari umepitia [Kuanza](02-getting-started.md) na kiendeshi chako cha USB kiko tayari. Kama hujafanya hivyo endelea na ufanye hivyo sasa.

#### Zima Secure Boot

Ni lazima kuzima Secure Boot ya Apple ili kuwasha USB inayoweza kuwashwa, pamoja na OS. Ili kuizima, fanya yafuatayo:

1. Zima Mac yako
2. Iwasha na _mara moja_ bonyeza na ushikilie Command-R hadi uone skrini ya kupakia ikionekana
3. Chagua mtumiaji wako na uingize nenosiri lako ukiombwa
4. Ukiwa kwenye skrini ya kurejesha, chagua **Utilities > Startup Security Utility** kutoka kwenye menubar
5. Ingiza nenosiri lako unapoombwa kujithibitisha
6. Chagua "No Security" kutoka kwenye chaguo za Secure Boot
7. Chagua "Allow booting from external or removable media" kutoka kwenye chaguo za External Boot

#### Anza Usakinishaji

1. Ingiza kiendeshi cha USB
2. Washa upya Mac yako na _mara moja_ bonyeza na ushikilie Option hadi uone skrini ya vifaa vya kuwasha
3. Chagua kifaa cha oranji cha EFI Boot
4. Endelea na [usakinishaji kama kawaida](02-getting-started.md)

Kisakinishi hutambua vifaa vya Mac na hutumia marekebisho yanayohitajika kiotomatiki: viendeshi na firmware ya Broadcom Wi-Fi, kiendeshi cha kamera ya FaceTime HD kwenye mashine zenye Broadcom 1570 (firmware yake hupakuliwa kutoka Apple Mac ikiwa mtandaoni, kwa kuwa kisakinishi hufanya kazi nje ya mtandao), kiendeshi cha kibodi cha SPI kwenye miundo ya MacBook inayokihitaji, na marekebisho ya NVMe suspend kwa miundo hiyo hiyo.

### Vikwazo Vinavyojulikana

Wanachama wa jumuiya wanafanya kazi kila mara kutafuta suluhisho la changamoto hizi kwa hiyo kama hizi ni tatizo kwako, jiunge na #omarchy-on-other katika [Discord](https://discord.gg/tXFUdasqhY) yetu na uone kama kuna mbinu zozote za kisasa za kuzitatua.

#### Kamera ya FaceTime HD

Kiendeshi cha kamera hukwamisha mashine kikipakiwa Mac inapokuwa katika hibernation, kwa hiyo huondolewa kwanza. Hakiwezi kuondolewa programu ikiwa imefungua kamera, kwa hiyo hibernation hubatilishwa kwa arifa inayotaja programu: ifunge na ufanye hibernation tena. Hiyo inajumuisha kufanya hibernation kiotomatiki betri ikiwa katika hali kritiki, na suspend-then-hibernate, ambayo hukataliwa kabla haijasuspend. Suspend ya kawaida hukataliwa na kiendeshi chenyewe kamera ikiwa imefunguliwa, bila arifa.

Firmware ya kamera hupakuliwa kutoka Apple, kwa hiyo kamera hufanya kazi tu Mac ikiwa imekuwa mtandaoni. Upakuaji huanza wakati wa kuwasha na hujaribiwa tena kila dakika 15 mtandao ukiwa ndio tatizo; faili la Apple likiwa limebadilika, husimama na hungoja sasisho la Omarchy. Kamera isipoonekana, `journalctl -u facetimehd-firmware-fetcher` hueleza kwa nini, `sudo systemctl restart facetimehd-firmware-fetcher` hujaribu tena, na kuwasha upya hupakia kiendeshi upakuaji ukiwa umekamilika lakini kamera bado haipo.

#### Vifaa vyenye Chipu ya T1

Chipu ya Apple T1 ilianzishwa mwishoni mwa 2016 na ilitumiwa pekee katika miundo ya MacBook Pro ya kizazi cha kwanza yenye Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Masuala Yanayojulikana

- Touch Bar haifanyi kazi
- Sauti haifanyi kazi

#### Vifaa vyenye Chipu ya T2

Apple T2 Security Chip ilianzishwa mwaka 2017. Chipu ya T2 ilisitishwa na mpito kwenda Apple silicon (chipu za M-series) kuanzia 2020.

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

Kwenye miundo hii, kisakinishi huweka kiotomatiki kernel ya `linux-t2` iliyorekebishwa, usanidi wa sauti wa T2, firmware ya Apple ya Broadcom Wi-Fi/Bluetooth, na udhibiti wa feni kupitia `t2fanrd`. Touch Bar hufanya kazi kwenye usaidizi wa ndani wa kernel wa mtindo wa Boot Camp.

#### iMac Retina 5K (2017)

iMac ya 2017 ya 27-inch haina chipu ya T2, kwa hiyo kisakinishi huiweka kama Mac nyingine za Intel.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Masuala Yanayojulikana

- Onyesho haliendeshwi kwa azimio lake asilia la 5120×2880: paneli ni vigae viwili, na kiendeshi cha kawaida huwasha kimoja tu
- Sauti haifanyi kazi
- Udhibiti wa mwangaza hauna athari yoyote
- Usingizi hukwamisha mashine; kuizima na kuiwasha tu ndiko huirejesha

Kirekebishaji cha jumuiya kwa muundo huu hurekebisha onyesho, sauti na mwangaza: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
