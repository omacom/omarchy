# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Moja kwa moja, bila wewe kuhitaji kuweka chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri la diski yako hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, hivyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na utakuwa nayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: nywila zako, ni lini mashine inakuomba hizo, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa uthibitishaji kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huzifanya ziwe sawa, na _Update > Password_ kwenye menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, hivyo hubaki sawa. Inakuomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lifanane nalo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia tu.
- Ikiwa mabadiliko yamekatizwa, endesha _Update > Password_ tena. Inakuomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Ili kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` kwenye terminali.

## Sudo bila nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huuliza kwa muda gani wa kuruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Aikoni nyekundu ya onyo huonekana kando ya viashiria vingine kwenye upau wa juu wakati ufikiaji unaendelea. Bofya hiyo au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy security passwordless sudo 30`, au tumia `omarchy security passwordless sudo permanent`.

Ufikiaji wa muda humalizika kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka kusinzia kulikopita tarehe ya mwisho. Kuanzisha upya kompyuta humaliza mapema. Ufikiaji wa kudumu hubaki baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Sasisho la Omarchy linaweza kumaliza ufikiaji wa muda mapema. Na ikiwa amri inaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi kuwa ufikiaji bila nenosiri umezimwa.

Kuwa mwangalifu kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Ndiyo maana nzima, na pia ndiyo hatari nzima.

## Kuingia bila nenosiri

Baadhi ya mashine hulazimika kuwasha bila mtu wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya picha ya kuwasha, hivyo mashine huwasha moja kwa moja hadi kwenye eneo-kazi lako, kwa **Kuwasha kunakofuata**, **Miwasha 3 inayofuata**, au **Daima**. Kuamka kutoka usingizini pia huacha kukuomba nenosiri lako. Endesha tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ukiwa umewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Uwashe tu kwa muda unaouhitaji. (Kwa usakinishaji wa mashine kama hizo bila kuhudhuria, tazama [usakinishaji usiohitaji kuhudhuria](06-unattended-installs.md).)

## Wakala wa SSH

Ikiwa ufunguo wako wa SSH una kaulisiri, utaulizwa hiyo kila unapotumia `ssh` au `git push`. Wakala wa SSH hukushikilia ufunguo uliofunguliwa, hivyo unaandika kaulisiri mara moja. Omarchy haiendeshi mmoja moja kwa moja, lakini ni hatua moja kuwasha:

1. Chagua _Setup > Security > SSH Agent_ kwenye menyu ya Omarchy.
2. Toka na uingie tena, ili kila programu ijue kulihusu.

Mara ya kwanza unapotumia ufunguo wenye kaulisiri, kisanduku cha mazungumzo hukuomba hiyo, kikiwa na chaguo la kuikumbuka kwenye mkusanyiko wako wa funguo ili usiulizwe tena.

Ili kuizima, chagua _Remove > Services > SSH Agent_, na toka na uingie tena.

Ikiwa unatumia 1Password kwa funguo zako za SSH, huhitaji hii. 1Password ina wakala wake mwenyewe.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inayoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Mlango 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (mlango 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa kipanga njia chako |
| Maswali ya DNS kutoka kwenye kontena za Docker | Hukubaliwa tu kwenye anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huwapa kontena zake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwasha kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na ndipo tu hufungua mlango 22 (ikiwa na kikomo cha kasi dhidi ya mashambulizi ya kubahatisha).
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisionekane hadharani.

## Mahali programu yako inapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Vifurushi vya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji michache tu ya hiari, kama vivinjari vya watu wengine, huchukua kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huifanya ipatikane. Kila kitu kimetiwa saini, tazama [funguo za kutia saini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, huhitaji kuisakinisha upya. Endesha _Remove > Factory Reset_ kwenye menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiulizwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za seva pangishi, na vyote. Kinachorudi ni wizadi ya usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Urejeshaji wa kiwandani si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kurejesha. Mashine iliyohamishiwa systemd-boot kwa Secure Boot hurudi kwenye bootloader yake ya awali, hivyo mmiliki wake anayefuata huweka Secure Boot kutoka mwanzo.

## Funguo za Kutia Saini

Kila ISO na kifurushi cha Omarchy kimetiwa saini, hivyo unaweza kuangalia kuwa ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha kwenye openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinayo pia, na ndiyo njia ambayo mabadiliko yoyote ya ufunguo ya baadaye hufikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kuwa bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimetiwa saini kabla ya kuzianzisha, hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo huifanya, kama [Fortnite](23-gaming.md#fortnite).

Inafanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyotiwa saini (`linux-omarchy-efi-signed`, kama vile laptop za Snapdragon zinazotumika). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot. ZBook inahitaji suluhisho la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ kwenye menyu ya Omarchy (`Super + Space`), ambayo hukupitisha katika kila kitu kilicho hapa chini na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lilo hilo lililofanywa kwa mkono.

Hatua kadhaa hufanyika kwenye mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachopoteza:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote kwenye mipangilio yako ya UEFI.
- **Iko ya kisasa?** Endesha `omarchy update` na uwashe upya ikiwa inakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Kwenye mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama kwenye kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia kwenye kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blade nyingi, haziruhusu, na bado haziwezi kutumia Secure Boot.
- **Bootloader ipi?** Endesha `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, bootloader ambayo Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamisho hufuta snapshot zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa inaripoti tatizo, lisuluhishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na wasiliana na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa kwenye jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi kwenye Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja kwenye mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata unapoingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili tena mara moja zaidi, kisha washa **Secure Boot** kwenye UEFI. Kwenye miundo mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwashe kwenye mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [iwasha tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini inabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya michoro, chomeka monita kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa inatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Hivyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unaweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wenye tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminali kama msimamizi kwenye Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii kwenye terminali ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi kwenye Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [iwasha tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililotiwa saini la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyotiwa saini vinahitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe kupata sasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) kwenye mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** kwenye mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo `immutable` wakati wa usajili | Firmware yako huenda ilifuta ufunguo mmoja tu. Ikiwa unaweka funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** kwenye mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imetia saini tena faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe tena kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Urejeshaji wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
