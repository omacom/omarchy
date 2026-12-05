# Usalama

Omarchy inachukulia usalama kwa uzito wa hali ya juu sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Basi hivi ndivyo tunavyofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda data yako kimwili. Ikiwa kompyuta yako imepotea au imeibwa, data imefanyiwa usimbaji fiche kikamilifu kwa kutumia LUKS ya kawaida (Linux Unified Key Setup).
2. *Ngome imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: mlango 53317 kwa ajili ya [LocalSend](https://localsend.org/); maswali ya DNS kwenda kwa kisuluhishi cha kompyuta yenyewe katika anwani ya daraja la Docker (172.17.0.1), yanayokubaliwa kutoka katika masafa ya anwani za faragha ambayo Docker huzipa kontena zake; na DNS ya multicast (mlango 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hayo, ngome huhifadhi vibali vya kawaida vya UFW kwa ajili ya ping, kupata anwani kutoka kwa kipanga njia chako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi utakapoiwasha kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nywila, na ndipo tu hufungua mlango 22 (uliowekewa kikomo cha kasi dhidi ya mashambulizi ya kubahatisha). Tumezuia pia ufikiaji wa Docker kwa kutumia mpangilio wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi punde zaidi kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa. Hii ina maana kwamba udhaifu wowote wa usalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa ajili ya kusakinisha kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi punde zaidi na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hutunza vifurushi vyake yenyewe na kioo chake*: Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji michache tu ya hiari, kama vile vivinjari vya wahusika wengine, ndiyo huchukua kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji wa Omarchy — ISO, vifurushi vya Omarchy, kioo cha Arch — imelindwa nyuma ya ngao imara ya Cloudflare dhidi ya DDoS na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora wa hali ya juu.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliofanyiwa usimbaji fiche: ile inayofungua kiendeshi wakati wa kuwasha, na ile unayotumia kuingia na `sudo`. Mpangilio wa awali huzifanya ziwe sawa. _Update > Password_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, hivyo zinabaki sawa: inaomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi na kisha huweka nywila yako ya kuingia ilingane nayo. Bila usimbaji fiche wa kiendeshi hubadilisha nywila yako ya kuingia tu. Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena: inaomba nywila inayofungua kiendeshi sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo. Ili kubadilisha nywila ya kiendeshi kingine kilichofanyiwa usimbaji fiche, endesha `omarchy-drive-password` katika terminali.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za mwenyeji, na kila kitu. Kinachorudi ni mchawi wa mpangilio wa kuwasha kwa mara ya kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimefanyiwa usimbaji fiche.

Inafanya kazi kwa kurejesha snapshot ya msingi ambayo kisakinishi huchukua, hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy. Na kwenye kiendeshi kilichosakinishwa bila usimbaji fiche, kama visakinishi vya zamani vilivyoruhusu, urejeshaji ni ufutaji badala ya ufutaji salama, hivyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake. Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya urejeshaji. Mashine iliyohamishiwa systemd-boot kwa ajili ya Secure Boot hurudi kwenye boot loader yake ya awali, hivyo mmiliki wake anayefuata huandaa Secure Boot kutoka mwanzo.

## sudo Isiyo na Nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anapokufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huuliza kwa muda gani uruhusu ufikiaji: **Dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji umewashwa. Bofya hiyo au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au utumie `omarchy-sudo-passwordless permanent`.

Ufikiaji wenye muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka katika kusitishwa kulikopita tarehe ya mwisho. Kuwasha upya kompyuta humaliza mapema. Ufikiaji wa kudumu hudumu baada ya kuwasha upya na hubaki umewashwa hadi utakapouzima.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla ya usaidizi wake wa kuisha kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, itatue kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kwamba ufikiaji usio na nywila umezimwa.

Kuwa na macho wazi kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hiyo ndiyo hoja nzima, na pia ndiyo hatari nzima.

## Kuingia Bila Nywila

Baadhi ya mashine hulazimika kuanza bila mtu yeyote wa kuchapa nywila ya diski: mashine ya mbali, seva ya nyumbani, au ile uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya taswira ya kuwasha, hivyo mashine huwasha moja kwa moja hadi kwenye desktop yako, kwa ajili ya **Kuwasha kunakofuata**, **Kuwasha 3 kunakofuata**, au **Kila Wakati**. Kuamka kutoka usingizini pia huacha kuomba nywila yako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ukiwa umewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashi tu kwa muda unaoihitaji.

## Secure Boot

Secure Boot huifanya kompyuta yako ikague kwamba boot loader na kernel vimetiwa saini kabla ya kuvianzisha. Baadhi ya michezo inaihitaji, kama vile [Fortnite](26-gaming.md#fortnite). Inafanya kazi kwenye PC nyingi za Intel na AMD. Haipatikani kwenye mashine za ARM (laptop za RTX Spark, DGX Spark, laptop za Snapdragon, Raspberry Pi), Mac, Steam Deck, au HP ZBook Ultra G3a 16. ZBook inahitaji mbinu ya kukwepa tatizo la usingizi inayokinzana na Secure Boot.

### Kabla ya kuanza

- Ikiwa pia unatumia Windows yenye BitLocker, [simamisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- Endesha `omarchy update` na uwashe upya ikiwa itakuomba kufanya hivyo.
- Katika mipangilio yako ya UEFI, washa **TPM 2.0** (mara nyingi huitwa Intel PTT au AMD fTPM) na **IOMMU** (Intel VT-d au AMD-Vi).
- Mipangilio yako ya UEFI lazima ikuruhusu kufuta funguo za Secure Boot. Baadhi ya laptop, kama vile Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- Njia rahisi zaidi ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukupitisha katika kila kitu kilicho hapa chini na hujifungua tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo hapo, Secure Boot haipatikani kwenye usakinishaji huu.
- Endesha `omarchy-boot-backend` kwanza. Ikiwa itasema `limine`, lazima utumie menyu, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, boot loader ambayo Secure Boot inaihitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows inaweza kuondoka kwenye menyu ya kuwasha, hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.
- Hali ya kujificha (hibernation) haifanyi kazi wakati Secure Boot imewashwa, na baadhi ya snapshot za zamani haziwezi kurejeshwa.

### Washa Secure Boot

1. Kagua ikiwa kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haitoi chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa Matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeandaa Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo zingine maalum za Secure Boot, simama hapa na uwasiliane na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, washa Secure Boot na uwashe upya:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haiwashi, iwashi katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Kagua kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisimamisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini inabaki nyeusi wakati wa kuwasha baadaye kwenye kompyuta ya mezani yenye kadi ya michoro, chomeka kifuatilizi kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haizifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa chaguo la **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

Ikiwa pia unatumia Windows yenye BitLocker, hifadhi ufunguo wako wa urejeshaji wenye tarakimu 48 mahali pengine isipokuwa kwenye kompyuta hii. Kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminali kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminali ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isimamishe](#windows-and-bitlocker) kwanza.
2. Washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisimamisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa Matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Secure Boot haiwezi kupakia viendeshi ambavyo kompyuta yako ilijijengea yenyewe. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililotiwa saini la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyotiwa saini vinahitaji `linux-omarchy` iwe kernel yako pekee, na isizuiwe kupata masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy-boot-rebuild` na uwashe upya. |
| Hitilafu ya ufunguo `immutable` wakati wa uandikishaji | Firmware yako inaweza kuwa ilifuta ufunguo mmoja tu. Ikiwa unaandaa kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imetia saini tena faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe tena kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja loader, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy-boot-rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Urejeshaji wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |

## Funguo za Kutia Saini

Ufunguo wa umma kwa saini zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([uthibitishe katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` pia kina ufunguo huu na kitatumika kusambaza masasisho yoyote yanayoweza kutokea bila mshono.

Unaweza kupata saini kwa toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama vile `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama vile `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
