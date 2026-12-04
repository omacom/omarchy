# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Kwa hivyo hiki ndicho tunachofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda kimwili data yako. Ikiwa kompyuta yako imepotea au imeibwa, data imefanyiwa usimbaji fiche kamili kwa kutumia LUKS (Linux Unified Key Setup) ya kawaida.
2. *Firewall imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache tu: mlango 53317 kwa ajili ya [LocalSend](https://localsend.org/); maswali ya DNS kwenda kwenye kisuluhishi cha kompyuta yenyewe katika anwani ya daraja la Docker (172.17.0.1), yanayokubaliwa kutoka katika safu za anwani za faragha ambazo Docker huwapa kontena zake; na DNS ya multicast (mlango 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana, na pia hutangaza jina la kompyuta yako huko. Zaidi ya hayo, firewall huhifadhi vibali vya kawaida vya UFW kwa ping, kupata anwani kutoka kwenye kipanga njia chako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi utakapoiiwasha kupitia _Usanidi > Usalama > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nenosiri, na hapo tu ndipo hufungua mlango 22 (umewekewa kikomo cha kasi dhidi ya mashambulizi ya kubahatisha kwa nguvu). Tena tunafunga ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi karibuni kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea. Hii ina maana kwamba udhaifu wowote wa usalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi karibuni na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hudumisha vifurushi na kioo chake chenyewe*: Omarchy hutegemea tu vifurushi kutoka katika hazina rasmi za Arch za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Vifurushi vya Omarchy kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji michache tu ya hiari, kama vivinjari vya wahusika wengine, ndiyo huchota kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, kioo cha Arch — imelindwa nyuma ya ngao imara ya Cloudflare dhidi ya DDoS na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora wa hali ya juu.

## Kubadilisha manenosiri yako

Una manenosiri mawili kwenye usakinishaji uliofanyiwa usimbaji fiche: lile linalofungua kiendeshi wakati wa kuwasha, na lile unalotumia kuingia na `sudo`. Usanidi huviweka viwe sawa. _Sasisha > Nenosiri_ katika menyu ya Omarchy hubadilisha vyote viwili kwa wakati mmoja, kwa hivyo hubaki sawa: huuliza nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi na kisha huweka nenosiri lako la kuingia lilingane nalo. Bila usimbaji fiche wa kiendeshi hubadilisha nenosiri lako la kuingia tu. Ikiwa mabadiliko yataingiliwa, endesha _Sasisha > Nenosiri_ tena: huuliza nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo. Ili kubadilisha nenosiri la kiendeshi kingine kilichofanyiwa usimbaji fiche, endesha `omarchy-drive-password` katika terminali.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Ondoa > Weka Upya wa Kiwandani_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ikiwa utaombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, hutupa mbali vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za mwenyeji, na vyote. Kinachorudi ni mchawi wa usanidi wa kuwasha kwa mara ya kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimefanyiwa usimbaji fiche.

Hufanya kazi kwa kurejesha taswira ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy. Na kwenye kiendeshi kilichosakinishwa bila usimbaji fiche, kama visakinishi vya zamani vilivyoruhusu, kuweka upya ni ufutaji badala ya ufutaji salama, kwa hivyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo isiyohitaji nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Usanidi > Usalama > Sudo Isiyohitaji Nenosiri_ huuliza ni kwa muda gani wa kuruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Aikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji umeamilishwa. Bonyeza au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au tumia `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka kusinzia kulikopita tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hunusurika kuwashwa upya na hubaki umewashwa hadi utakapo uzima.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla usaidizi wake wa kuisha muda kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kwamba ufikiaji usiohitaji nenosiri hauko hai.

Kuwa macho wazi kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hiyo ndiyo maana nzima, na pia ndiyo hatari nzima.

## Kuingia kusikohitaji nenosiri

Baadhi ya mashine zinapaswa kuwaka bila mtu yeyote wa kuchapa nenosiri la diski: mashine ya mbali, seva ya nyumbani, au ile uliyoikabidhi kwa wakala. _Usanidi > Usalama > Kuingia Kusikohitaji Nenosiri_ huweka ufunguo unaofungua diski ndani ya taswira ya kuwasha, kwa hivyo mashine huwaka moja kwa moja hadi kwenye eneo-kazi lako, kwa **Kuwasha kunakofuata**, **Mawasha 3 yanayofuata**, au **Kila wakati**. Kuamka kutoka usingizini huacha pia kukuomba nenosiri lako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashi tu kwa muda unaoihitaji.

## Secure Boot

Secure Boot hufanya kompyuta yako ikague kwamba kipakiaji cha kuwasha na kerneli vimesainiwa kabla ya kuvianzisha. Baadhi ya michezo huhitaji, kama [Fortnite](26-gaming.md#fortnite). Inafanya kazi kwenye PC nyingi za Intel na AMD. Macs, Steam Deck, na HP ZBook Ultra G3a 16 hazijumuishwi. ZBook huhitaji suluhisho la usingizi linalokinzana na Secure Boot.

### Kabla ya kuanza

- Ikiwa pia unatumia Windows na BitLocker, [sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- Endesha `omarchy update` na uwashe upya ikiwa itakuomba ufanye hivyo.
- Katika mipangilio yako ya UEFI, washa **TPM 2.0** (mara nyingi huitwa Intel PTT au AMD fTPM) na **IOMMU** (Intel VT-d au AMD-Vi).
- Endesha `omarchy-boot-backend`. Ikiwa itasema `limine`, badilisha kwanza kwenda systemd-boot kwa _Sasisha > Kipakiaji Salama cha Kuwasha_ katika menyu ya Omarchy (`Super + Space`), na uwashe upya mara mbili utakapoombwa. Kubadilisha hufuta taswira zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha (bado unaweza kuianzisha kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe). Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu.
- Mipangilio yako ya UEFI lazima ikuruhusu kufuta funguo za Secure Boot. Baadhi ya laptopu, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- Usinziaji wa kina haufanyi kazi wakati Secure Boot imewashwa, na baadhi ya taswira za zamani haziwezi kurejeshwa.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haitachapisha chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umehifadhi funguo zake, au unadhibiti funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo zingine maalum za Secure Boot, simama hapa na uwasiliane na yeyote anayedhibiti funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwaka. Vinginevyo, washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa kwenye jedwali hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi Omarchy, washa Secure Boot na uwashe upya:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haiwashi, iwashi katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, ingia kwenye Windows na [iwashi tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, kwa hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini itabaki nyeusi wakati wa kuanza baadaye kwenye kompyuta ya mezani yenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye miundo mingine, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kisha thibitisha utakapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

Ikiwa pia unatumia Windows na BitLocker, hifadhi ufunguo wako wa kurejesha wenye tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminali kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Utakapokuwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminali ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows na BitLocker, [isitisha kwanza](#windows-and-bitlocker).
2. Washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, ingia kwenye Windows na [iwashi tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Secure Boot haiwezi kupakia viendeshi ambavyo kompyuta yako imejijengea yenyewe. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` iwe kerneli yako pekee, na isizuiliwe kupata masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy-boot-rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa uandikishaji | Firmware yako inaweza kuwa imefuta ufunguo mmoja tu. Ikiwa unaweka kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kerneli, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy-boot-rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kuweka upya wa kiwandani au kurejesha taswira kunakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |

## Funguo za Kusaini

Ufunguo wa umma wa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kina hii pia na kitatumika kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
