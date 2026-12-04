# Usalama

Omarchy inachukulia usalama kwa uzito wa hali ya juu sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Kwa hivyo hivi ndivyo tunavyofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda data yako kimwili. Ikiwa kompyuta yako imepotea au imeibwa, data imefanyiwa usimbaji fiche kamili kwa kutumia LUKS (Linux Unified Key Setup) ya kawaida.
2. *Ngome imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: port 53317 kwa [LocalSend](https://localsend.org/); maswali ya DNS kwa kitatuzi cha kompyuta yenyewe katika anwani ya daraja la Docker (172.17.0.1), yanayokubaliwa kutoka katika safu za anwani za faragha ambazo Docker huzipa kontena zake; na DNS ya multicast (port 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hayo, ngome huhifadhi ruhusa za kawaida za UFW za ping, kupata anwani kutoka kwa router yako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi uiwashie kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nywila, na ndipo tu hufungua port 22 (imewekewa kikomo cha kasi dhidi ya mashambulizi ya kubahatisha kwa nguvu). Tena tunafunga ufikiaji wa Docker kwa kutumia mpangilio wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi karibuni kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa. Hii ina maana kwamba udhaifu wowote wa usalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi karibuni na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hutunza vifurushi na kioo chake chenyewe*: Omarchy hutegemea tu, kwa chaguo-msingi, vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji machache tu wa hiari, kama vivinjari vya wahusika wengine, ndio huchukua kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, kioo cha Arch — inalindwa nyuma ya ngao imara ya DDoS ya Cloudflare na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora sana.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliofanyiwa usimbaji fiche: moja inayofungua kiendeshi wakati wa kuwasha, na moja unayotumia kuingia na `sudo`. Usanidi huzifanya ziwe sawa. _Update > Password_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, ili zibaki sawa: inaomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi na kisha huweka nywila yako ya kuingia ilingane nayo. Bila usimbaji fiche wa kiendeshi hubadilisha nywila yako ya kuingia tu. Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena: inaomba nywila inayofungua kiendeshi sasa, humalizia mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo. Ili kubadilisha nywila ya kiendeshi kingine kilichofanyiwa usimbaji fiche, endesha `omarchy-drive-password` katika terminal.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, huondoa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachojitokeza baada ya hapo ni mchawi wa usanidi wa kuwasha kwa mara ya kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimefanyiwa usimbaji fiche.

Inafanya kazi kwa kurejesha snapshot ya msingi ambayo kisakinishi huichukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka Omarchy ISO. Na kwenye kiendeshi kilichosakinishwa bila usimbaji fiche, kama visakinishi vya zamani vilivyoruhusu, urejeshaji ni ufutaji badala ya ufutaji salama, kwa hivyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo bila nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anapokufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huuliza kwa muda gani wa kuruhusu ufikiaji: **Dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Aikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji unaendelea. Ibofye au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha nambari yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au utumie `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda huisha wenyewe kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka katika kusitishwa kulikopita tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hunusurika miwashaji upya na hubaki umewashwa hadi uuzime.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla usaidizi wake wa kuisha haujabadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, itatue kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kuwa ufikiaji usio na nywila umezimwa.

Kuwa macho kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo maana nzima, na hiyo pia ndiyo hatari nzima.

## Kuingia bila nywila

Baadhi ya mashine hulazimika kuanza kukiwa hakuna mtu wa kuandika nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya taswira ya kuwasha, ili mashine iwashe moja kwa moja hadi kwenye desktop yako, kwa **Uwashaji ujao**, **Miwashaji 3 ijayo**, au **Daima**. Kuamka kutoka usingizini pia huacha kukuomba nywila yako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashe tu kwa muda unaoihitaji.

## Secure Boot

Secure Boot huifanya kompyuta yako ikague kwamba bootloader na kernel vimesainiwa kabla ya kuvianzisha. Baadhi ya michezo huhitaji, kama [Fortnite](26-gaming.md#fortnite). Inafanya kazi kwenye PC nyingi za Intel na AMD. Macs, Steam Deck, na HP ZBook Ultra G3a 16 hazijumuishwi. ZBook huhitaji suluhisho la usingizi linalokinzana na Secure Boot.

### Kabla ya kuanza

- Ikiwa pia unatumia Windows na BitLocker, [sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- Endesha `omarchy update` na uwashe upya ikiwa itakuomba kufanya hivyo.
- Katika mipangilio yako ya UEFI, washa **TPM 2.0** (mara nyingi huitwa Intel PTT au AMD fTPM) na **IOMMU** (Intel VT-d au AMD-Vi).
- Mipangilio yako ya UEFI lazima ikuruhusu kufuta funguo za Secure Boot. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- Endesha `omarchy-boot-backend`. Ikisema `limine`, tumia _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`) badala ya hatua zilizo hapa chini. Kwanza huisogeza kompyuta yako hadi systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot huhitaji, ambayo huchukua miwashaji upya miwili na haiwezi kutenduliwa, kisha hukupitisha katika kuwasha Secure Boot. Usogezi huo hufuta snapshot zako za zamani, na Windows inaweza kuondoka kwenye menyu ya kuwasha, kwa hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu.
- Hibernation haifanyi kazi wakati Secure Boot imewashwa, na baadhi ya snapshot za zamani haziwezi kurejeshwa.

### Kuwasha Secure Boot

1. Kagua ikiwa kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikichapisha hakuna kitu, uko tayari. Ikiripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uwasiliane na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kusimamisha mfumo mwingine wa uendeshaji usiwashe. Vinginevyo, washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, washa Secure Boot na uwashe upya:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwashe katika mipangilio yako ya UEFI. Kwenye mbao za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Kagua kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini itabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya michoro, chomeka monita kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itakupa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

Ikiwa pia unatumia Windows na BitLocker, hifadhi ufunguo wako wa kurejesha wenye tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Kuzima Secure Boot

1. Ikiwa unatumia Windows na BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Secure Boot haiwezi kupakia viendeshi ambavyo kompyuta yako imejijengea yenyewe. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` kiwe kernel yako pekee, na isizuiliwe kupata masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy-boot-rebuild` na uwashe upya. |
| Hitilafu ya ufunguo `immutable` wakati wa uandikishaji | Firmware yako inaweza kuwa imefuta ufunguo mmoja tu. Ikiwa unaweka mipangilio ukitumia funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye mbao za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy-boot-rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Urejeshaji wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |

## Funguo za Kusaini

Ufunguo wa umma wa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauweka huu pia na kitatumika kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
