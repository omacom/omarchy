# Usaidizi wa Mac

Omarchy inaendeshwa kwenye aina zote mbili za Mac, lakini usakinishaji huo miwili haufanani sana:

- **[Mac za Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 na MacBook Neo) husakinishwa kutoka macOS, na Omarchy hukaa kando ya macOS.
- **[Mac za Intel](#intel-macs)** husakinishwa kutoka kifimbo cha USB kama PC, na Omarchy huchukua nafasi ya macOS.

Umepokea taarifa kuhusu Omarchy Mac? Nenda kwenye [Kutoka Omarchy Mac](#coming-from-omarchy-mac).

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

Mac za M4 na mpya zaidi bado haziungwi mkono. Usaidizi wa M4 unajaribiwa kwenye channel ya edge na unakuja baadaye. Kisakinishi hukagua Mac yako kabla hakijabadilisha chochote.

Kwenye Mac yoyote ya Apple Silicon, ikiwa ni pamoja na M4 na mpya zaidi, unaweza kuendesha Omarchy kwenye mashine pepe ukitumia [Try Omarchy](https://github.com/omacom/try-omarchy).

### Unachohitaji

- macOS 15 Sequoia au mpya zaidi, na akaunti ya msimamizi
- Nafasi tupu ya diski kwa ajili ya Omarchy. Kisakinishi hupendekeza ukubwa na hukuruhusu kuubadilisha.
- Nakala rudufu ya Mac yako, umeme, na muunganisho wa intaneti. Usakinishaji hupakua gigabaiti kadhaa.

### Kusakinisha

Unasakinisha kutoka macOS. macOS hubaki kwenye diski na hakuna hifadhi ya USB inayohitajika.

1. Pata Kisakinishi cha Omarchy. Aidha kisakinishe ukitumia [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Au kipakue kutoka [omarchy.org](https://omarchy.org/#install) na ukifungue.

2. Endesha kisakinishi. Hukagua Mac yako, hukuonyesha mpango, na hutengeneza nafasi kwa ajili ya Omarchy kwa kupunguza kizigeu cha macOS.
3. Hatua ya kwanza ikikamilika, malizia usanidi katika macOS Recovery, kama kisakinishi kinavyokuongoza: izime, shikilia kitufe cha kuwasha hadi "Loading startup options" ionekane, chagua Omarchy, na ufuate hatua hizo.
4. Unapowasha kwa mara ya kwanza, chagua nenosiri linalosimba diski ya Omarchy kwa njia fiche. Hakuna ufunguo wa kurejesha: ukisahau nenosiri, faili zako za Omarchy haziwezi kurejeshwa.

### Kubadilisha kati ya Omarchy na macOS

Izime, kisha shikilia kitufe cha kuwasha hadi chaguo za kuwasha zionekane na uchague moja.

### Mambo ya kujua

- Kwenye MacBook za M1 na M2, iamshwe kutoka usingizini kwa kufungua kifuniko au kubonyeza kitufe cha kuwasha.
- Usakinishaji mpya huanza kwenye [channel](47-updates.md#four-channels) ya edge. Kuna channel thabiti kama kwenye kila mashine nyingine ya Omarchy: ibadilishe chini ya _Update > Channel_ katika menyu ya Omarchy.
- Hibernation na Secure Boot hazipatikani kwenye Mac za Apple Silicon.
- Maswali au matatizo: uliza katika [Discord](https://discord.gg/tXFUdasqhY).

[README ya kisakinishi](https://github.com/omacom/omarchy-mac-installer#readme) inaeleza kuhusu channel za matoleo, kusasisha kisakinishi na kuondoa Omarchy.

## Mac za Intel

Katika jaribio rahisi, MacBook Pro ya 2019 ilipata ongezeko la 36% la utendaji kwa kusakinisha Omarchy tu.

![Mkusanyiko huohuo wa majaribio ukikamilika katika sekunde 396 kwenye macOS na sekunde 253 kwenye Omarchy](images/macbook-omarchy.webp)

Kwenye Mac ya Intel, Omarchy lazima iwe OS pekee iliyosakinishwa. Wakati wa usakinishaji, hifadhi hufutwa na macOS haitaweza kuwashwa tena. Bado unaweza kurejesha macOS baadaye kupitia Internet Recovery ukipenda.

### Kusakinisha kwenye Mac ya Intel

Soma [Kusakinisha Omarchy](02-getting-started.md) kwanza na uandae kifimbo chako cha USB chenye ISO ya x86. Kisha kuna sehemu mbili maalum kwa Mac: kuruhusu Mac kuwasha kutoka USB, na kuanza kutoka kwenye kifimbo.

#### 1. Zima Secure Boot

Secure Boot ya Apple lazima izimwe ili kuwasha kifimbo cha USB na Omarchy yenyewe:

1. Izime Mac yako.
2. Iwasha na _mara moja_ bonyeza na ushikilie `Cmd + R` hadi uone skrini ya kupakia ikionekana.
3. Chagua mtumiaji wako na uweke nenosiri lako ukiombwa.
4. Ukiwa kwenye skrini ya urejeshaji, chagua _Utilities > Startup Security Utility_ kutoka kwenye upau wa menyu.
5. Weka nenosiri lako unapoombwa kujithibitisha.
6. Chagua **No Security** kutoka kwenye chaguo za Secure Boot.
7. Chagua **Allow booting from external or removable media** kutoka kwenye chaguo za External Boot.

#### 2. Anza usakinishaji

1. Ingiza kifimbo cha USB.
2. Anzisha upya Mac yako na _mara moja_ bonyeza na ushikilie `Option` hadi uone skrini ya vifaa vya kuwashia.
3. Chagua kifaa cha machungwa cha EFI Boot.
4. Endelea na [usakinishaji kama kawaida](02-getting-started.md).

Kisakinishi hugundua vifaa vya Mac na kutumia marekebisho yanayohitajika kiotomatiki:

- Viendeshi na firmware ya Broadcom Wi-Fi.
- Kiendeshi cha kamera ya FaceTime HD kwenye mashine zenye Broadcom 1570. Firmware yake hupakuliwa kutoka Apple Mac ikiwa mtandaoni, kwa kuwa kisakinishi hufanya kazi bila mtandao.
- Kiendeshi cha kibodi cha SPI kwenye miundo ya MacBook inayokihitaji, na marekebisho ya kusitisha NVMe kwa miundo hiyo hiyo.

### Ni Mac zipi za Intel zinafanya kazi, na kwa kiwango gani

Kinachofanya kazi hutegemea zaidi ni chipu gani ya usalama ya Apple Mac iliyonayo.

| Mac | Modeli | Chipu | Cha kutarajia |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar na sauti hazifanyi kazi |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar na sauti hazifanyi kazi |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar na sauti hazifanyi kazi |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Hakuna | Tazama [hapo chini](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Huwekwa kiotomatiki |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Huwekwa kiotomatiki |
| Mac mini (2018) | A1998 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Huwekwa kiotomatiki |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Huwekwa kiotomatiki |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Huwekwa kiotomatiki |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Huwekwa kiotomatiki |

Chipu ya T1 ilitumika tu katika miundo ya kizazi cha kwanza ya MacBook Pro yenye Touch Bar, kuanzia mwishoni mwa 2016. Chipu ya T2 ilifuata mwaka 2017 na ikaendelea hadi kuhamia Apple Silicon mwaka 2020.

Kwenye miundo ya T2, kisakinishi huweka kiotomatiki kernel ya `linux-t2` iliyorekebishwa, usanidi wa sauti wa T2, firmware ya Apple ya Broadcom Wi-Fi/Bluetooth, na udhibiti wa feni kupitia `t2fanrd`. Touch Bar huendeshwa kwenye usaidizi wa mtindo wa Boot Camp uliojengwa ndani ya kernel.

Jumuiya inaendelea kufanya kazi kwenye mapengo yaliyosalia, kwa hivyo kama moja ni tatizo kwako, jiunge na #omarchy-on-other katika [Discord](https://discord.gg/tXFUdasqhY) na uone kama kuna marekebisho ya kisasa.

#### iMac Retina 5K (2017)

iMac ya inchi 27 ya 2017 haina chipu ya T2, kwa hivyo kisakinishi huiweka kama Mac nyingine za Intel. Ina matatizo haya yanayojulikana:

- Skrini haiendeshwi katika ubora wake halisi wa 5120×2880: paneli ni vigae viwili, na kiendeshi cha kawaida huwasha kimoja tu.
- Sauti haifanyi kazi.
- Udhibiti wa mwangaza hauna athari.
- Usingizi huikwamisha mashine, na kuzima na kuwasha upya tu ndiko huiokoa.

Kirekebishaji cha jumuiya kwa modeli hii hurekebisha skrini, sauti na mwangaza: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera ya FaceTime HD

Mambo mawili ya kujua kuhusu kamera iliyojengwa ndani kwenye Mac za Intel:

**Inafanya kazi tu baada ya Mac kuunganishwa mtandaoni.** Firmware ya kamera hupakuliwa kutoka Apple. Upakuaji huanza wakati wa kuwasha na hurudiwa kila baada ya dakika 15 ilhali mtandao ndio tatizo; kama faili ya Apple imebadilika, husimama na hungoja sasisho la Omarchy. Kama kamera haionekani:

| Amri | Inafanya nini |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Husema kwa nini upakuaji umeshindwa |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Hujaribu kupakua tena |

Kama upakuaji umekamilika lakini kamera bado haipo, washa upya ili kupakia kiendeshi.

**Funga programu za kamera kabla ya kuiweka kwenye hibernation.** Kiendeshi cha kamera huikwamisha mashine kikiwa kimepakiwa Mac inapoiweka kwenye hibernation, kwa hivyo Omarchy hukiondoa kwanza, na hakiwezi kuondolewa ilhali programu imefungua kamera. Katika hali hiyo hibernation hubatilishwa kwa taarifa inayotaja programu: ifunge na uiweke kwenye hibernation tena. Hiyo inajumuisha kuiweka kwenye hibernation kiotomatiki betri inapokuwa katika kiwango hatari, na suspend-then-hibernate, ambayo hukataliwa kabla haijaingia kwenye suspend. Suspend ya kawaida hukataliwa na kiendeshi chenyewe kamera ikiwa wazi, bila taarifa.

## Kutoka Omarchy Mac

Omarchy Mac, Omarchy ya awali kwa Mac za Apple Silicon, sasa ni sehemu ya Omarchy kwa Apple Silicon, na kila Mac iliyoiendesha inaungwa mkono. Usakinishaji wako wa sasa unaendelea kufanya kazi, na vifurushi vyake vya mfumo bado husasishwa, lakini haupati tena sasisho za Omarchy.

Hakuna tarehe ya mwisho na hakuna uboreshaji wa mahali palepale: unahifadhi nakala rudufu, unaondoa usakinishaji wa zamani, unasakinisha upya, na unarejesha. Hatua 2 hadi 5 hufanyika katika macOS, kwa hivyo fungua ukurasa huu kwenye simu yako kabla ya kuanzisha upya.

1. **Hifadhi nakala rudufu kutoka Omarchy, nje ya Mac.** Kuondoa usakinishaji wa zamani huufuta, na macOS haiwezi kusoma diski ya Omarchy. Nakili folda yako ya nyumbani kwenye hifadhi ya nje au kompyuta nyingine, ikiwa ni pamoja na funguo za SSH na GPG, wasifu wa kivinjari na kazi ambayo haijasukumwa. Hifadhi orodha yako ya vifurushi kwa `pacman -Qqe > ~/packages.txt`. Hifadhi nakala rudufu ya macOS pia, kwa kuwa kuondoa na kusakinisha vyote hubadilisha ukubwa wa diski yake.
2. **Washa Mac yako katika macOS.** Izime, shikilia kitufe cha kuwasha hadi chaguo za kuwasha zionekane, na uchague macOS.
3. **Sakinisha Kisakinishi cha Omarchy** kama inavyoonyeshwa katika [Kusakinisha](#installing).
4. **Ondoa usakinishaji wa zamani.** Fungua Kisakinishi cha Omarchy na uchague _Installation > Remove Omarchy_. Hukuonyesha kitakachofuta na hurejesha nafasi hiyo kwa macOS. Kama hakitambui usakinishaji wako, husimama bila kubadilisha diski. Omba msaada katika [Discord](https://discord.gg/tXFUdasqhY) badala ya kufuta vizigeu kwa mkono, jambo linaloweza kufuta macOS.
5. **Sakinisha Omarchy kwa Apple Silicon** ukitumia kisakinishi.
6. **Rejesha faili zako.** Rudisha mipangilio yako kipande kimoja kwa wakati badala ya kunakili `~/.config` yote juu ya chaguo-msingi mpya, kwa kuwa mipangilio ya zamani inaweza kuzibatilisha.
