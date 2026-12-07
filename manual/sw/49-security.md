# Usalama

Omarchy inauchukulia usalama kwa uzito wa hali ya juu sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Kuanzia unapoanza kuitumia, bila wewe kusanidi chochote:

- **ISO ya sasa ya Omarchy husimba kwa ufungaji mfumo na faili zako.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila ya diski yako hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda ulisanidiwa bila usimbaji fiche.
- **Ngome imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani huhitaji. Tazama [ngome](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaosasishwa mfululizo, hivyo marekebisho ya udhaifu wowote wa kiusalama hupatikana mara tu yanapofungashwa. Endesha `omarchy update` na utakuwa nayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inakotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: nywila zako, ni lini mashine huziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa ajili ya kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa ufungaji una nywila mbili: moja hufungua diski wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huziweka kuwa sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, hivyo hubaki sawa. Huomba nywila ya sasa ya diski, kisha mpya, hubadilisha ya diski, na kisha huweka nywila yako ya kuingia ilingane nayo.

- Kwenye mashine isiyo na usimbaji fiche wa diski, hubadilisha nywila yako ya kuingia pekee.
- Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena. Huomba nywila inayofungua diski sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo.
- Kubadilisha nywila ya diski nyingine iliyosimbwa kwa ufungaji, endesha `omarchy drive password` katika terminali.

## Sudo bila nywila

Wakati mwingine unataka `sudo` iachie kukuomba nywila, mara nyingi zaidi wakala wa AI anapokufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huuliza kwa muda gani wa kuruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine katika upau wa juu wakati ufikiaji unaendelea. Ibofye au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy security passwordless sudo 30`, au utumie `omarchy security passwordless sudo permanent`.

Ufikiaji wa muda humalizika wenyewe kiotomatiki, ikiwa ni pamoja na mara moja baada ya kuamka kutoka katika kusitishwa kulikopita tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hubaki baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Usasishaji wa Omarchy unaweza kumaliza ufikiaji wa muda mapema. Na ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi ufikiaji bila nywila umezimwa.

Kuwa na macho wazi kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu nzima, na pia ni hatari nzima.

## Kuingia bila nywila

Baadhi ya mashine hulazimika kuanza bila mtu yeyote wa kuchapa nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski katika taswira ya kuwasha, hivyo mashine huwasha moja kwa moja hadi kwenye eneo kazi lako, kwa **Kuwasha kunakofuata**, **Mara 3 zijazo za kuwasha**, au **Daima**. Kuamka kutoka usingizini pia huacha kukuomba nywila yako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa mashine kama hizo bila usimamizi, tazama [usakinishaji usiohitaji usimamizi](06-unattended-installs.md).)

## Wakala wa SSH

Ikiwa ufunguo wako wa SSH una maneno ya siri, unaombwa kila unapotumia `ssh` au `git push`. Wakala wa SSH hukushikilia ufunguo uliofunguliwa, hivyo unachapa maneno ya siri mara moja. Omarchy haiendeshi mmoja kuanzia unapoanza kuitumia, lakini ni hatua moja kuuwasha:

1. Chagua _Setup > Security > SSH Agent_ katika menyu ya Omarchy.
2. Toka na uingie tena, ili kila programu ijue kuuhusu.

Mara ya kwanza unapotumia ufunguo wenye maneno ya siri, kidirisha hukuomba, kikiwa na chaguo la kuyakumbuka katika mkusanyiko wako wa funguo ili usiombwe tena.

Kuizima, chagua _Remove > Services > SSH Agent_, na utoke na uingie tena.

Ikiwa unatumia 1Password kwa funguo zako za SSH, huhitaji hii. 1Password ina wakala wake mwenyewe.

## Ngome

Ngome imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inaruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa ruta yako |
| Maswali ya DNS kutoka kwa kontena za Docker | Hukubaliwa tu katika anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka katika safu za anwani za faragha ambazo Docker huipa kontena zake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nywila, na ndipo tu hufungua port 22 (ikiwa na kikomo cha kasi dhidi ya mashambulizi ya kubahatisha).
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi.

## Mahali programu yako inakotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Vifurushi ya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Ni usakinishaji chache tu wa hiari, kama vivinjari vya wahusika wengine, ndio huchota kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambayo huifanya iendelee kupatikana. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unamkabidhi mtu mwingine mashine yako, sio lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, chapa `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa diski ikiwa utaombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za seva pangishi, na vyote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua diski ikiwa imesimbwa kwa ufungaji.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [picha ya mfumo](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, hivyo hupatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Kuweka upya kwa kiwandani si kufuta kwa usalama. Kwenye diski isiyosimbwa kwa ufungaji hufuta faili zako, na kwenye iliyosimbwa hubadilisha nywila bila kusimba upya kile kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa kufuta kwa usalama wa mtengenezaji wa diski kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishiwa systemd-boot kwa ajili ya Secure Boot hurudi kwenye kipakiaji chake cha awali cha kuwasha, hivyo mmiliki wake anayefuata huisanidi Secure Boot kuanzia mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, hivyo unaweza kuangalia kuwa kile ulichopakua ni kile Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha kwenye openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` pia kinauwa nao, na ndiyo jinsi mabadiliko yoyote ya ufunguo ya baadaye yanavyoifikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kuwa kipakiaji cha kuwasha (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo huhitaji, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptop za Snapdragon zinazotumika). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot. ZBook huhitaji suluhisho la muda la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuisanidi ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza katika kila kitu kilicho hapa chini na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lilo hilo linalofanywa kwa mkono.

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya usanidi wa programu dhibiti ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hali ya kulala kwa muda mrefu haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya picha za mfumo za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Uko na toleo la sasa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo hufunga kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine na diski ya MBR?** Kabla Omarchy haijabadilisha kwenda systemd-boot kwa ajili ya Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Kipakiaji gani cha kuwasha?** Endesha `omarchy boot backend`. Ikiwa itasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huahamisha kompyuta yako kwenda systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot huhitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta picha zako za mfumo za zamani, na Windows inaweza kuondoka kwenye menyu ya kuwasha, hivyo hakikisha menyu ya kuwasha ya kompyuta yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haitachapisha chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umesanidi Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uwasiliane na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, programu dhibiti ya HP inaweza kufuta funguo zilizosajiliwa upya mara moja (hata unapoingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye miundo mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini itabaki nyeusi wakati wa kuanza baadaye kwenye kompyuta ya mezani yenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha utakapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na unaweza kudai ufunguo wake wa urejeshaji wakati usanidi wa kuwasha unabadilika. Hivyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unasanidi Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa urejeshaji wenye tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminali kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe na uendeshe hii katika terminali ya msimamizi.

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
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshaji ambavyo kompyuta yako imejijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` kinachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshaji vilivyosainiwa huhitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe dhidi ya masasisho. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo `immutable` wakati wa usajili | Huenda programu dhibiti yako ilifuta ufunguo mmoja tu. Ikiwa unasanidi kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kuweka upya kwa kiwandani au urejeshaji wa picha ya mfumo unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
