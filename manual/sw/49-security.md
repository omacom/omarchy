# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Kuanzia unapoanza, bila wewe kuhitaji kuweka chochote:

- **ISO ya sasa ya Omarchy husimba kwa njia fiche mfumo na faili zako.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri la diski yako hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo inayohitajika na mtandao wa nyumbani. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, kwa hivyo marekebisho ya udhaifu wowote hupatikana mara tu yanapofungashwa. Endesha `omarchy update` na utayapata.
- **Programu zako hutoka katika orodha fupi ya vyanzo.** Tazama [programu zako hutoka wapi](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: manenosiri yako, ni lini mashine hukuomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha manenosiri yako

Usakinishaji uliosimbwa kwa njia fiche una manenosiri mawili: moja hufungua kiendeshi wakati wa kuwasha, na jingine ni la kuingia na `sudo`. Usanidi huwayafanya yafanane, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha yote mawili pamoja, kwa hivyo hubaki yakifanana. Huomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lifanane nalo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia pekee.
- Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena. Huomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa njia fiche, endesha `omarchy drive password` katika terminal.

## sudo bila nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huuliza kwa muda gani uruhusu ufikiaji: **15 minutes**, **1 Hour**, **1 Day**, au **Permanently**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine katika upau wa juu wakati ufikiaji unaendelea. Bofya au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy sudo passwordless 30`, au utumie `omarchy sudo passwordless permanent`.

Ufikiaji wa muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka katika kusinzia kulikopita tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hubaki baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Sasisho la Omarchy linaweza kumaliza ufikiaji wa muda mapema. Na ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi kuwa ufikiaji bila nenosiri umezimwa.

Kuwa na macho wazi kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu yote, na pia ndiyo hatari yote.

## Kuingia bila nenosiri

Baadhi ya mashine hulazimika kuwasha bila mtu wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya picha ya kuwasha, kwa hivyo mashine huwasha moja kwa moja hadi kwenye desktop yako, kwa **Next boot**, **Next 3 boots**, au **Always**. Kuamka kutoka usingizini huacha pia kukuomba nenosiri lako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji usiohitaji kushughulikiwa wa mashine kama hizo, tazama [usakinishaji usiohitaji kushughulikiwa](06-unattended-installs.md).)

## Wakala wa SSH

Ikiwa ufunguo wako wa SSH una kaulisiri, unaombwa kila unapotumia `ssh` au `git push`. Wakala wa SSH hukushikilia ufunguo uliofunguliwa, kwa hivyo unaandika kaulisiri mara moja. Omarchy haiendeshi mmoja kuanzia unapoanza, lakini ni hatua moja kuuwasha:

1. Chagua _Setup > Security > SSH Agent_ katika menyu ya Omarchy.
2. Toka na uingie tena, ili kila programu ijue kulihusu.

Mara ya kwanza unapotumia ufunguo wenye kaulisiri, kidirisha huomba, kikiwa na chaguo la kuikumbuka katika keyring yako ili usiombwe tena.

Kuizima, chagua _Remove > Services > SSH Agent_, na utoke na uingie tena.

Ikiwa unatumia 1Password kwa funguo zako za SSH, huhitaji hii. 1Password ina wakala wake mwenyewe.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inayoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu printa na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na UPnP discovery | Ruhusa za kawaida za UFW, ikiwa ni pamoja na kupata anwani kutoka kwa router yako |
| Maswali ya DNS kutoka kwa Docker containers | Hukubaliwa tu katika anwani ya Docker bridge (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka katika safu za anwani za faragha ambazo Docker huzipa containers zake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwasha kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na ndipo tu hufungua port 22 (ikiwa na kikomo cha kasi dhidi ya mashambulizi ya nguvu).
- **Docker haiwezi kufungua ports kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) kuzuia containers zako zisiwekwe wazi.

## Programu zako hutoka wapi

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji wa hiari chache tu, kama vivinjari vya watu wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huifanya iendelee kupatikana. Kila kitu kimetiwa saini, tazama [funguo za kutia saini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na kufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachokuja ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa njia fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Factory reset si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa njia fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kwa njia fiche kile kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishiwa systemd-boot kwa Secure Boot hurudi kwenye bootloader yake ya asili, kwa hivyo mmiliki wake anayefuata huweka Secure Boot kuanzia mwanzo.

## Funguo za Kutia Saini

Kila ISO na kifurushi cha Omarchy kimetiwa saini, kwa hivyo unaweza kuangalia kuwa ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauo pia, na ndiyo njia ambayo mabadiliko yoyote ya ufunguo ya baadaye hufikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kuwa bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimetiwa saini kabla ya kuzianzisha, kwa hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD. Haipatikani kwenye mashine za ARM (laptop za RTX Spark, DGX Spark, laptop za Snapdragon, Raspberry Pi), Mac, Steam Deck, au HP ZBook Ultra G3a 16. ZBook inahitaji suluhisho la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukupitisha katika yote yaliyo hapa chini na kufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni kitu kimoja kilichofanywa kwa mkono.

Hatua kadhaa hutokea katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshots za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Je, unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bootloader gani?** Endesha `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, bootloader ambayo Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamisho hufuta snapshots zako za zamani, na Windows inaweza kuondoka kwenye menyu ya kuwasha, kwa hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uangalie na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, washa Secure Boot na uwashe upya:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haifanyi hivyo, iwashe katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini itabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya graphics, chomeka monitor kwenye motherboard badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hivyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unaweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wenye tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja DKMS modules | DKMS modules ni drivers ambazo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachotaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililotiwa saini la Omarchy, kama `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Drivers zilizotiwa saini zinahitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe na masasisho. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa PCR bank, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa uandikishaji | Firmware yako inaweza kuwa ilifuta ufunguo mmoja pekee. Ikiwa unaweka kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama `sbctl sign`, imetia saini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila path iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja loader, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Factory reset au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
