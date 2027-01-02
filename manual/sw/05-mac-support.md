# Usaidizi wa Mac

Omarchy inaendeshwa kwenye aina zote mbili za Mac, lakini usakinishaji huo miwili haufanani sana:

- **[Mac za Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 na MacBook Neo) husakinishwa kutoka macOS, na Omarchy huishi kando ya macOS.
- **[Mac za Intel](#intel-macs)** husakinishwa kutoka kijiti cha USB kama PC, na Omarchy huchukua nafasi ya macOS.

Umepokea arifa kuhusu Omarchy Mac? Nenda kwenye [Unatoka Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy kwa Apple Silicon

Omarchy kwa Apple Silicon ni suluhisho rasmi la Omacom. Husakinishwa kando ya macOS, na unachagua kati ya hizo mbili Mac yako inapoanza.

Inaendeshwa kwenye Mac hizi:

| Mac | Chipu |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac za M4 na mpya zaidi bado haziauniwi. Usaidizi wa M4 unajaribiwa kwenye channeli ya edge na utafuata. Kisakinishi hukagua Mac yako kabla hakijabadilisha chochote.

Kwenye Mac yoyote ya Apple Silicon, ikiwemo M4 na mpya zaidi, unaweza kuendesha Omarchy kwenye mashine pepe kwa [Try Omarchy](https://github.com/omacom/try-omarchy).

### Unachohitaji

- macOS 15 Sequoia au mpya zaidi, na akaunti ya msimamizi
- Nafasi tupu ya diski kwa ajili ya Omarchy. Kisakinishi hupendekeza ukubwa na hukuruhusu kuubadilisha.
- Nakala rudufu ya Mac yako, umeme, na muunganiko wa intaneti. Usakinishaji hupakua gigabaiti kadhaa.

### Kusakinisha

Unasakinisha kutoka macOS. macOS hubaki kwenye diski na hakuna kiendeshi cha USB kinachohitajika.

1. Pata Kisakinishi cha Omarchy. Aidha kisakinishe kwa [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Au kipakue kutoka [omarchy.org](https://omarchy.org/#install) na ukifungue.

2. Endesha kisakinishi. Hukagua Mac yako, hukuonyesha mpango, na kutengeneza nafasi kwa ajili ya Omarchy kwa kupunguza kizigeu cha macOS.
3. Hatua ya kwanza ikikamilika, malizia usanidi katika macOS Recovery, kama kisakinishi kinavyokuongoza: zima, shikilia kitufe cha kuwasha hadi "Loading startup options" ionekane, chagua Omarchy, na ufuate hatua.
4. Kwenye kuwasha kwa kwanza, chagua nenosiri linalosimbisha kwa njia fiche diski ya Omarchy. Hakuna ufunguo wa kurejesha: ukisahau nenosiri, faili zako za Omarchy haziwezi kurejeshwa.

### Kubadilisha kati ya Omarchy na macOS

Zima, kisha shikilia kitufe cha kuwasha hadi chaguo za kuanzisha zionekane na uchague moja.

### Vizuri kujua

- Kwenye MacBook za M1 na M2, amka kutoka usingizini kwa kufungua kifuniko au kubonyeza kitufe cha kuwasha.
- Usakinishaji mpya huanza kwenye [channeli](47-updates.md#four-channels) ya edge. Kuna channeli thabiti kama kwenye kila mashine nyingine ya Omarchy: badilisha chini ya _Update > Channel_ kwenye menyu ya Omarchy.
- Hibernation na Secure Boot havipatikani kwenye Mac za Apple Silicon.
- Maswali au matatizo: uliza kwenye [Discord](https://discord.gg/tXFUdasqhY).

[README ya kisakinishi](https://github.com/omacom/omarchy-mac-installer#readme) inaeleza channeli za matoleo, kusasisha kisakinishi na kuondoa Omarchy.

## Mac za Intel

Katika jaribio rahisi, MacBook Pro ya 2019 ilipata ongezeko la 36% la utendaji kwa kusakinisha Omarchy tu.

![Kundi lile lile la majaribio likimaliza katika sekunde 396 kwenye macOS na sekunde 253 kwenye Omarchy](images/macbook-omarchy.webp)

Kwenye Mac ya Intel, Omarchy lazima iwe OS **pekee** iliyosakinishwa. Wakati wa usakinishaji, kiendeshi hufutwa na macOS haitawashika tena. Bado unaweza kurejesha macOS baadaye kupitia Internet Recovery ukipenda.

### Kusakinisha kwenye Mac ya Intel

Soma [Kusakinisha Omarchy](02-getting-started.md) kwanza na uwe na kijiti chako cha USB chenye ISO ya x86 tayari. Kisha kuna sehemu mbili maalum kwa Mac: kuruhusu Mac kuwasha kutoka USB, na kuanza kutoka kijitini.

#### 1. Zima Secure Boot

Secure Boot ya Apple lazima izimwe ili kuwasha kijiti cha USB na Omarchy yenyewe:

1. Zima Mac yako.
2. Iwasha na _mara moja_ bonyeza na ushikilie `Cmd + R` hadi uone skrini ya kupakia ikionekana.
3. Chagua mtumiaji wako na uweke nenosiri lako ukiombwa.
4. Ukiwa kwenye skrini ya urejeshaji, chagua _Utilities > Startup Security Utility_ kutoka upau wa menyu.
5. Weka nenosiri lako unapoombwa kujithibitisha.
6. Chagua **No Security** kutoka chaguo za Secure Boot.
7. Chagua **Allow booting from external or removable media** kutoka chaguo za External Boot.

#### 2. Anza usakinishaji

1. Ingiza kijiti cha USB.
2. Anzisha upya Mac yako na _mara moja_ bonyeza na ushikilie `Option` hadi uone skrini ya vifaa vya kuwasha.
3. Chagua kifaa cha rangi ya machungwa cha EFI Boot.
4. Endelea na [usakinishi kama kawaida](02-getting-started.md).

Kisakinishi hugundua vifaa vya Mac na kutumia marekebisho yanayohitajika kiotomatiki:

- Viendeshi vya Broadcom Wi-Fi na firmware.
- Kiendeshi cha kamera ya FaceTime HD kwenye mashine zenye Broadcom 1570. Firmware yake hupakuliwa kutoka Apple Mac ikiwa mtandaoni, kwa kuwa kisakinishi hufanya kazi nje ya mtandao.
- Kiendeshi cha kibodi cha SPI kwenye miundo ya MacBook inayokihitaji, na marekebisho ya kusimamisha NVMe kwa miundo hiyo hiyo.

### Mac zipi za Intel hufanya kazi, na kwa kiwango gani

Kinachofanya kazi hutegemea zaidi chipu gani ya usalama ya Apple Mac inayo.

| Mac | Muundo | Chipu | Cha kutarajia |
| --- | --- | --- | --- |
| MacBook Pro inchi 13 (2011) | A1278 (MacBookPro8,1) | Hakuna | Huandaliwa kiotomatiki |
| MacBook Pro inchi 13 (2016, milango miwili ya Thunderbolt 3) | A1706 | T1 | Touch Bar na sauti hazifanyi kazi |
| MacBook Pro inchi 13 (2016, milango minne ya Thunderbolt 3) | A1708 | T1 | Touch Bar na sauti hazifanyi kazi |
| MacBook Pro inchi 15 (2016) | A1707 | T1 | Touch Bar na sauti hazifanyi kazi |
| iMac (Retina 5K, inchi 27, 2017) | A1419 | Hakuna | Tazama [hapa chini](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 13 (2018, milango minne ya Thunderbolt 3) | A1989 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 15 (2018) | A1990 | T2 | Huandaliwa kiotomatiki |
| MacBook Air (Retina, inchi 13, 2018) | A1932 | T2 | Huandaliwa kiotomatiki |
| Mac mini (2018) | A1998 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 13 (2019, milango miwili ya Thunderbolt 3) | A2159 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 13 (2019, milango minne ya Thunderbolt 3) | A2178 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 15 (2019) | A1990 | T2 | Huandaliwa kiotomatiki |
| iMac (Retina 5K, inchi 27, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 13 (2020, milango miwili ya Thunderbolt 3) | A2265 | T2 | Huandaliwa kiotomatiki |
| MacBook Pro inchi 15 (2020) | A1990 | T2 | Huandaliwa kiotomatiki |

Chipu ya T1 ilitumika tu kwenye miundo ya kizazi cha kwanza ya MacBook Pro yenye Touch Bar, kutoka mwishoni mwa 2016. Chipu ya T2 ilifuata mwaka 2017 na kudumu hadi kuhamia Apple Silicon mwaka 2020.

Kwenye miundo ya T2, kisakinishi huandaa kiotomatiki kernel iliyorekebishwa ya `linux-t2`, usanidi wa sauti wa T2, firmware ya Apple ya Broadcom Wi-Fi/Bluetooth, na udhibiti wa feni kupitia `t2fanrd`. Touch Bar huendeshwa kwenye usaidizi wa ndani wa kernel wa mtindo wa Boot Camp.

Jamii hufanya kazi kila mara kwenye mapengo yaliyosalia, kwa hivyo kama moja ni tatizo kwako, jiunge na #omarchy-on-other kwenye [Discord](https://discord.gg/tXFUdasqhY) na uone kama kuna marekebisho ya kisasa.

#### iMac Retina 5K (2017)

iMac ya inchi 27 ya 2017 haina chipu ya T2, kwa hivyo kisakinishi huiandaa kama Mac nyingine za Intel. Ina matatizo haya yanayojulikana:

- Skrini haifanyi kazi katika mwonekano wake asilia wa 5120×2880: paneli ni vigae viwili, na kiendeshi cha kawaida huwasha kimoja tu.
- Sauti haifanyi kazi.
- Udhibiti wa mwangaza hauna athari.
- Usingizi hukwamisha mashine, na mzunguko wa kuzima na kuwasha umeme tu ndio huirejesha.

Kipachika cha jamii kwa muundo huu hurekebisha skrini, sauti na mwangaza: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera ya FaceTime HD

Mambo mawili ya kujua kuhusu kamera iliyojengwa ndani kwenye Mac za Intel:

**Inafanya kazi tu Mac ikiwa imekuwa mtandaoni.** Firmware ya kamera hupakuliwa kutoka Apple. Upakuaji huanza wakati wa kuwasha na hujaribiwa tena kila dakika 15 mradi mtandao ndio tatizo; kama faili ya Apple imebadilika, husimama na kusubiri sasisho la Omarchy. Kama kamera haionekani:

| Amri | Inachofanya |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Inasema kwa nini upakuaji umeshindwa |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Inajaribu upakuaji tena |

Kama upakuaji umekamilika lakini kamera bado haipo, washa upya ili kupakia kiendeshi.

**Funga programu za kamera kabla ya kuhibernate.** Kiendeshi cha kamera hukwamisha mashine kama kimepakiwa Mac inapohibernate, kwa hivyo Omarchy hukipakua kwanza, na hakiwezi kupakuliwa wakati programu ina kamera wazi. Katika hali hiyo hibernation hubatilishwa kwa arifa inayotaja programu: ifunge na uhhibernate tena. Hiyo inajumuisha kuhibernate kiotomatiki betri inapokuwa katika kiwango hatarishi, na suspend-then-hibernate, ambayo hukataliwa kabla haijasimamisha. Kusimamisha kwa kawaida hukataliwa na kiendeshi chenyewe kamera ikiwa wazi, bila arifa.

## Unatoka Omarchy Mac

Omarchy Mac, Omarchy ya awali kwa Mac za Apple Silicon, sasa ni sehemu ya Omarchy kwa Apple Silicon, na kila Mac iliyoiendesha inaauniwa. Usakinishaji wako wa sasa unaendelea kufanya kazi, na vifurushi vyake vya mfumo bado husasishwa, lakini haipati tena sasisho za Omarchy.

Hakuna tarehe ya mwisho na hakuna uboreshaji wa mahali palepale: unahifadhi nakala rudufu, unaondoa usakinishaji wa zamani, unasakinisha upya, na kurejesha. Hatua 2 hadi 5 hutokea katika macOS, kwa hivyo fungua ukurasa huu kwenye simu yako kabla ya kuanzisha upya.

1. **Hifadhi nakala rudufu kutoka Omarchy, nje ya Mac.** Kuondoa usakinishaji wa zamani huufuta, na macOS haiwezi kusoma diski ya Omarchy. Nakili folda yako ya nyumbani kwenye kiendeshi cha nje au kompyuta nyingine, ikiwemo funguo za SSH na GPG, wasifu wa kivinjari na kazi ambayo haijasukumwa. Hifadhi orodha yako ya vifurushi kwa `pacman -Qqe > ~/packages.txt`. Hifadhi nakala rudufu ya macOS pia, kwa kuwa kuondoa na kusakinisha vyote hubadilisha ukubwa wa diski yake.
2. **Anzisha Mac yako katika macOS.** Zima, shikilia kitufe cha kuwasha hadi chaguo za kuanzisha zionekane, na uchague macOS.
3. **Sakinisha Kisakinishi cha Omarchy** kama inavyoonyeshwa katika [Kusakinisha](#installing).
4. **Ondoa usakinishaji wa zamani.** Fungua Kisakinishi cha Omarchy na uchague _Installation > Remove Omarchy_. Hukuonyesha kitakachofuta na kurejesha nafasi kwa macOS. Kama hakitambui usakinishaji wako, husimama bila kubadilisha diski. Omba msaada katika [Discord](https://discord.gg/tXFUdasqhY) badala ya kufuta vizigeu kwa mkono, jambo linaloweza kufuta macOS.
5. **Sakinisha Omarchy kwa Apple Silicon** kwa kisakinishi.
6. **Rejesha faili zako.** Rejesha mipangilio yako kipande kimoja kwa wakati badala ya kunakili `~/.config` yote juu ya chaguo-msingi mpya, kwa kuwa mipangilio ya zamani inaweza kuzibatilisha.
