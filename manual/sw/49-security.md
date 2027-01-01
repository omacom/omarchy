# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Bila kuhitaji wewe kuweka chochote:

- **ISO ya sasa ya Omarchy husimba mfumo wako na faili zako kwa usimbaji fiche.** Inatumia LUKS, mfumo wa kawaida wa Linux wa usimbaji fiche wa diski. Nenosiri la diski yako hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaosasishwa mfululizo, kwa hiyo marekebisho ya udhaifu wowote wa kiusalama yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: manenosiri yako, ni lini mashine inayaomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha manenosiri yako

Usakinishaji uliosimbwa kwa usimbaji fiche una manenosiri mawili: moja hufungua kiendeshi wakati wa kuwasha, jingine ni la kuingia na `sudo`. Usanidi huifanya yote kuwa sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha yote mawili pamoja, kwa hiyo yanabaki sawa. Inaomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia ili lilingane.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia tu.
- Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena. Inaomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` katika terminal.

## Kushiriki kompyuta

_Setup > Users > Add_ humpa mtu mwingine akaunti kwenye kompyuta yako. Kila mtu huchagua nenosiri lake mwenyewe, na nenosiri hilo ndilo pekee linalotakiwa kusema wewe ni nani: andika lako kompyuta inapoanza na hufungua desktop yako, andika lao na hufungua yao. Skrini ya kuingia hufanya kazi vivyo hivyo.

Kubadilisha mtu, funga skrini na mwache aandike nenosiri lake. Desktop yako inabaki wazi nyuma ya yao, na hurudi kama ulivyoiacha unapofunga yao na kuandika lako. Ikoni ya watu iliyo mwisho wa kulia wa upau wa juu huonyesha ni nani aliyeingia na ni nafasi kiasi gani faili za kila mtu zinachukua; kumchagua mtu hapo hufunga skrini kwa ajili yako. Kuzima au kuwasha upya hukuonya wakati mtu mwingine bado ameingia.

- **Wasimamizi** wanaweza kubadilisha mfumo na kuongeza au kufuta watu. Watumiaji wa **Standard** hawawezi.
- Kila nenosiri lazima liwe tofauti na la kila mtu mwingine. Msimamizi anaweza kuweka jipya kwa mtu yeyote chini ya _Setup > Users_. Watumiaji wa Standard hubadilisha lao wenyewe chini ya _Update > Password_, isipokuwa kompyuta imesimbwa kwa usimbaji fiche, ambapo msimamizi hufanya hivyo.
- Kwenye kompyuta iliyosimbwa kwa usimbaji fiche nenosiri la kila mtu hufungua diski, kwa hiyo diski iko salama tu kama lililo dhaifu zaidi kati yao. Akaunti huwazuia watu kuingia kwenye faili za kila mmoja katika matumizi ya kila siku, lakini mtu anayeweza kufungua diski na anayejua jinsi ya kufanya hivyo anaweza kusoma kila kitu kilicho juu yake, kwa hiyo shiriki kompyuta na watu unaowaamini.
- Disk Lock (hapa chini) hufanya kazi kwa mtu mmoja. Kuongeza wa pili huizima, pamoja na ufunguo wake wa kurejesha.
- Unapomfuta mtu, nenosiri lake huacha kufungua diski. Unaweza kuhifadhi faili zao, ambazo kisha huwa zako.

## Passwordless sudo

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huwasha hilo, na linabaki limewashwa, hata baada ya kuwasha upya, hadi utakapozima. Ikoni ya onyo, nyekundu katika mandhari nyingi, hukaa kando ya viashiria vingine katika upau wa juu wakati wote. Ibofye, au endesha amri tena, ili kuzima passwordless sudo. Kutoka terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri itaripoti hitilafu ya idhini au ya usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi kuwa passwordless sudo imezimwa.

Kuwa macho kuhusu hili: wakati imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu nzima, na pia ndiyo hatari nzima.

## Disk lock

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ hufunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado unandika nenosiri lile lile la diski wakati wa kuanzisha, lakini hufanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nenosiri pekee. Usakinishaji mpya kwa kawaida huwasha hili yenyewe wakati kompyuta inaliunga mkono, lakini huiacha imezimwa kwenye diski iliyosimbwa kwa usimbaji fiche ambayo umeiandaa mwenyewe.

Kuiwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari inao. Uhifadhi katika kidhibiti chako cha manenosiri: huifungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena ili kuizima, jambo ambalo unapaswa kulifanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha motherboard. Katika terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Passwordless login

Baadhi ya mashine zinapaswa kuanza bila mtu yeyote aliyepo kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja ambayo umemkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski kwenye taswira ya kuwasha, kwa hiyo mashine huwashwa moja kwa moja hadi desktop yako. Kuamka kutoka usingizini au kutoka skrini tulivu pia huacha kuomba nenosiri lako, kwa hiyo unaombwa tu wakati ulipofunga skrini mwenyewe. Inabaki imewashwa, na ikoni ya onyo katika upau wa juu, hadi utakapobofya ikoni hiyo au kuiendesha tena ili kuizima, jambo ambalo huondoa ufunguo kutoka diski.

Wakati imewashwa, usimbaji fiche haukingi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri pamoja nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa bila usimamizi wa mashine kama hizo, tazama [unattended installs](06-unattended-installs.md).)

## SSH keys

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake mwenyewe wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au kidokezo, na faili yake haina maana kwenye mashine nyingine yoyote, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia wakati inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote hukubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, ukiwa na kaulisiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na hufungua ukurasa wa GitHub wa kuuonggeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuwezesha `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow Logins_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa peke yake. Kila akaunti imefungwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, sync inakataa badala ya kuruhusu funguo zao kuingia. Baada ya kubadilisha jina la akaunti yako mwenyewe, landanisha jina jipya.

Kustaafisha kompyuta, au kukata moja uliyopoteza, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha landanisha kama katika hatua ya 3. Ukifuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, sync inakataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyolandanishwa tayari una vikwazo vya ndani vya SSH, sync hurekodi kitambulisho chake cha akaunti ya GitHub katika ufafanuzi wa `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa ufafanuzi huo ili kuacha kulandanisha huku ukihifadhi funguo zako zilizozuiliwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itatoweka kwa njia hiyo, na ulandanishaji unaofuata huondoa ufikiaji wake.

## SSH agent

Kwenye kompyuta yenye TPM, Omarchy huendesha SSH agent kuanzia mwanzo: TPM agent, ambayo hushikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwenye agent yenyewe ya OpenSSH nyuma yake, kwa hiyo agent moja huhudumia zote mbili, na unaandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa uliweka agent ya zamani ya gcr hapo awali, Omarchy iliacha peke yake. Chagua _Setup > Security > SSH > Switch to TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa TPM agent na huhifadhi faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye ulinzi wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au hifadhi zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu TPM agent kufikia funguo za 1Password pia.

## The firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa vighairi vichache:

| Allowed in | Why |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) kushiriki faili |
| Multicast DNS (port 5353) | Huruhusu printa na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, and UPnP discovery | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa router yako |
| DNS queries from Docker containers | Hupokelewa tu katika anwani ya daraja la Docker (172.17.0.1), kisuluhishi chenyewe cha kompyuta, kutoka kwenye masafa ya anwani za faragha ambayo Docker huwapa kontena zake |

Mambo mengine mawili yamefungwa ambayo ungetarajia yawe wazi:

- **SSH imezimwa** hadi utakapoiwasha kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na hapo tu hufungua port 22 (yenye kikomo cha kasi dhidi ya mashambulizi ya nguvu ghafi). _Stop Logins_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisifichuliwe.

## Where your software comes from

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina zenyewe za Arch za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe. Visakinishi vilivyojengwa ndani vya kivinjari na kihariri pia hutumia hazina hizi. Bado unaweza kusakinisha programu kutoka AUR kwa kutumia _Install > AUR_.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huiweka inapatikana. Kila kitu kimesainiwa, tazama [signing keys](#signing-keys).

## Passing on a machine you've already used

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na husafisha utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Factory reset si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kile kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa kwenda systemd-boot kwa Secure Boot hurudi kwenye bootloader yake ya awali, kwa hiyo mmiliki wake anayefuata huweka Secure Boot kuanzia mwanzo.

## Signing Keys

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hiyo unaweza kuangalia kwamba ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauo pia, na ndiyo jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kuangalia kwamba bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo inahitaji, kama [Fortnite](23-gaming.md#fortnite).

Inafanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptop za Snapdragon zinazoungwa mkono). Haipatikani kwenye Macs, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lile lile lililofanywa kwa mkono. Kwenye bodi za MSI, pia angalia uwekaji awali wa firmware katika hatua ya 4 ya [Turn on Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hutokea katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Before you start

Jua unachoacha:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshots za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows with BitLocker?** [Suspend BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Up to date?** Endesha `omarchy update` na uwashe upya ikiwa inakuambia ufanye hivyo.
- **TPM 2.0 and IOMMU on?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Can you clear the Secure Boot keys?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, hazuruhusu, na haziwezi kutumia Secure Boot bado.
- **Still on Limine with an MBR disk?** Kabla ya Omarchy kubadili kwenda systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Mabadiliko husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Which bootloader?** Endesha `omarchy boot backend`. Ikisema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako kwenda systemd-boot, bootloader ambayo Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamisho hufuta snapshots zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu yenyewe ya kuwasha ya kompyuta yako inaweza kuanzisha Windows kabla ya kuanza.

### Turn on Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikisema hakuna chochote, uko tayari. Ikiripoti tatizo, lirekebishe (tazama [Troubleshooting](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umehifadhi funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na wasiliana na yeyote anayesimamia funguo hizo. Kuzibadilisha kunaweza kuzuia mfumo mwingine wa uendeshaji kuwashwa. Vinginevyo, washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na ufuate hatua za firmware yako hapa chini ili kuingia Setup Mode. Hifadhi mabadiliko yako ya mwisho na uwashe Omarchy.

3. Ukiwa umerudi katika Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja kwenye mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye mifano mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye bodi za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha limewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwashwa kiotomatiki. Fanya hili kabla ya kuendeleza BitLocker ikiwa uliisitisha. Uwekaji awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha ambavyo vinashindwa ukaguzi wa saini.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [uiwashe tena](#windows-and-bitlocker).

### Clearing Secure Boot keys

Tumia hatua za firmware yako kuingia Setup Mode. Kwenye chapa nyingine, chagua chaguo linalosafisha funguo **zote** za Secure Boot. Chagua **Restore Factory Keys** tu wakati hatua hizo zinahitaji. Epuka **Reset All Keys** na **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya mifano, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kupata chaguo.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode imewashwa. Kwenye mifano yenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Troubleshooting](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuanzisha baadaye kwenye desktop yenye kadi ya michoro, chomeka monitor kwenye motherboard badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya mifano, **Reset to Setup Mode** haisafishi zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > PK Options_: futa tu **Platform Key (PK)**. Acha **Enforce Secure Boot** kama ilivyo wakati wa kufuta PK. Epuka **Erase all Secure Boot Settings**, ambayo inaweza kuficha hali ya Secure Boot kutoka Linux kwenye firmware iliyoathiriwa. Ikiwa tayari ulifuta funguo, zima **Enforce Secure Boot**, chagua **Restore Secure Boot to Factory Settings**, kisha hifadhi na uwashe Omarchy mara moja. Rudi kwenye firmware kufuta PK na uache **Enforce Secure Boot** imezimwa hadi Omarchy itakaposajili funguo zake. Baada ya kusajili na kuwasha upya, washa **Enforce Secure Boot** tena katika UEFI ikiwa Secure Boot inabaki imezimwa. |

### Windows and BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows na BitLocker, isitishe wakati unaweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker inapaswa [kuzimwa kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu yenyewe ya kuwasha ya kompyuta yako na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Turn off Secure Boot

1. Ikiwa unatumia Windows na BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [uiwashe tena](#windows-and-bitlocker).

### Troubleshooting

| Problem | Fix |
|---|---|
| The check mentions DKMS modules | Moduli za DKMS ni viendeshi ambavyo kompyuta yako imejijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachotaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` kuwa kernel yako pekee, na isizuiliwe dhidi ya masasisho. |
| TPM 2.0 is missing | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU is unavailable | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| An `immutable` key error during enrollment | Ufunguo uliopo wa firmware unaweza kuwa unazuia usajili. Ikiwa unaweka na funguo mpya, fuata [instructions for your firmware](#clearing-secure-boot-keys) ili kuingia Setup Mode. |
| Setup keeps asking you to clear the keys, or the UEFI offers only **Audit Mode** | Kwenye firmware ya Dell iliyoathiriwa, safisha funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot unabaki umezimwa wakati firmware iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` after rebooting | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| An `extra signature` error | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikitaa kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Factory reset or snapshot restore refuses to run | [Turn off Secure Boot](#turn-off-secure-boot) kwanza. |
