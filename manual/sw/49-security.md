# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Mfumo huu umekusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptopu hakuwezi kusababisha dharura ya usalama. Moja kwa moja, bila wewe kuhitaji kuweka chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila yako ya diski hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Ukuta wa moto umewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [ukuta wa moto](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, kwa hiyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka katika orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: nywila zako, ni lini mashine inaziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa ajili ya kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Mpangilio wa awali huzifanya ziwe sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hiyo zinabaki sawa. Inaomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi, na kisha huweka nywila yako ya kuingia ili ilingane.

- Katika mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nywila yako ya kuingia tu.
- Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena. Inaomba nywila ambayo hufungua kiendeshi sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo.
- Ili kubadilisha nywila ya kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` katika terminali.

## Sudo isiyo na nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huwasha hiyo, na inabaki imewashwa, hata baada ya kuwasha upya pia, hadi uizime. Aikoni ya onyo, nyekundu katika mandhari nyingi, hukaa kando ya viashiria vingine katika upau wa juu wakati wote. Ibofye, au endesha amri tena, ili kuzima sudo isiyo na nywila. Kutoka katika terminali, ni `omarchy security passwordless sudo`.

Ikiwa amri itaripoti hitilafu ya idhini au ya kusafisha, itatue kabla ya kujaribu tena: hitilafu haimaanishi kuwa sudo isiyo na nywila imezimwa.

Kuwa na macho wazi kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu nzima, na pia ni hatari nzima.

## Kufunga diski

Katika kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ hufungamanisha diski yako iliyosimbwa kwa usimbaji fiche na kompyuta hii. Bado unaandika nywila ile ile ya diski wakati wa kuwasha, lakini inafanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nywila pekee. Usakinishaji mpya kwa kawaida huwasha hii yenyewe wakati kompyuta inaiunga mkono, lakini huiacha imezimwa katika diski iliyosimbwa kwa usimbaji fiche ambayo ulijiandalia mwenyewe.

Kuiwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari ina mmoja. Uhifadhi katika kidhibiti chako cha nywila: hufungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena ili kuizima, ambayo unapaswa kufanya kabla ya kuhamisha diski hadi kompyuta nyingine au kubadilisha ubao mama. Katika terminali, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nywila

Baadhi ya mashine zinapaswa kuwasha bila mtu yeyote wa kuandika nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja ambayo umemkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski katika taswira ya kuwasha, kwa hiyo mashine huwasha moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini pia huacha kuomba nywila yako. Inabaki imewashwa, ikiwa na aikoni ya onyo katika upau wa juu, hadi ubofye aikoni hiyo au uiendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa ajili ya usakinishaji usiohitaji uangalizi wa mashine kama hizo, tazama [usakinishaji usiohitaji uangalizi](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptopu nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungamanishwa na chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptopu kunamaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au kidokezo, na faili yake haina maana katika mashine nyingine yoyote, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe katika kompyuta hii bado inaweza kuutumia ikiwa inaendelea. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote huzikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, wenye kaulisiri.

Ili kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ katika kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na hufungua ukurasa wa GitHub wa kuuongeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Katika kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow Logins_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) katika zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imebandikwa kwa GitHub account ID yake, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, ulandanishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, landanisha jina jipya.

Ili kustaafisha kompyuta, au kuzima moja uliyopoteza, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha landanisha kama katika hatua ya 3. Ikiwa utafuta ufunguo wa mwisho katika akaunti yako ya GitHub, ulandanishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo katika akaunti iliyolandanishwa tayari una vizuizi vya ndani vya SSH, ulandanishaji hurekodi GitHub account ID yake katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kulandanisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu katika kompyuta zako nyingine itatoweka kwa njia hiyo, na ulandanishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Katika kompyuta yenye TPM, Omarchy huendesha wakala wa SSH moja kwa moja: wakala wa TPM, ambaye hushikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH mwenyewe nyuma yake, kwa hiyo wakala mmoja huhudumia zote mbili, na unaandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa uliweka wakala wa zamani wa gcr hapo awali, Omarchy iliiacha. Chagua _Setup > Security > SSH > Switch to TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huonyesha mstari huo kwa wakala wa TPM na huweka faili la zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr uliufungua kutoka kwenye mfuko wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Ukuta wa moto

Ukuta wa moto umewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inayoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Ushirikishaji wa faili wa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na UPnP discovery | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa kipanga njia chako |
| Maswali ya DNS kutoka kwa kontena za Docker | Hukubaliwa tu katika anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwa masafa ya anwani za faragha ambayo Docker huwapa kontena zake |

Mambo mengine mawili yamefungwa ambayo huenda ungetarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nywila, na ndipo tu hufungua port 22 (iliyozuiwa kwa kiwango dhidi ya mashambulizi ya nguvu). _Stop Logins_ katika menyu ile ile huizima tena.
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia mpangilio wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi.

## Mahali programu yako inapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM katika mashine za ARM) na Omarchy Package Repository yake yenyewe. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji michache tu ya hiari, kama vile vivinjari vya wahusika wengine, hutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imehifadhiwa katika CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huiweka ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, huhitaji kuisakinisha tena. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ikiwa utaombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na husafisha utambulisho wa mashine: miunganisho ya mtandao, funguo za seva pangishi, na yote. Kinachojitokeza ni mchawi wa mpangilio kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Inafanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu katika mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Uwekaji upya wa kiwanda si ufutaji salama. Katika kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na katika kilichosimbwa hubadilisha nywila bila kusimba tena kwa usimbaji fiche kile kilichokuwa hapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha tena na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa hadi systemd-boot kwa ajili ya Secure Boot hurudi kwa bootloader yake ya awali, kwa hiyo mmiliki wake anayefuata huweka Secure Boot kutoka mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hiyo unaweza kukagua kwamba kile ulichopakua ni kile Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauweka pia, na ndiyo jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofika kwenye mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kukagua kwamba bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama vile [Fortnite](23-gaming.md#fortnite).

Inafanya kazi katika PC nyingi za Intel na AMD, na katika mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptopu za Snapdragon zinazoungwa mkono). Haipatikani katika Mac, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia mpangilio na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani katika usakinishaji huu. Hatua zilizo hapa chini ni kitu kile kile kilichofanywa kwa mkono. Katika bao za MSI, angalia pia uwekaji awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya mpangilio wa firmware ambayo ilikuwa ikiitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachopoteza:

- Hibernation haifanyi kazi ikiwa Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptopu, kama Razer Blades nyingi, haziwezi, na haziwezi kutumia Secure Boot bado.
- **Bado uko Limine na diski ya MBR?** Kabla Omarchy haijabadilisha hadi systemd-boot kwa ajili ya Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Bootloader gani?** Endesha `omarchy boot backend`. Ikiwa itasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, bootloader ambayo Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamisho hufuta snapshot zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yenyewe inaweza kuwasha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uangalie na yeyote anayesimamia funguo hizo. Kuzibadilisha kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya katika mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na ufuate hatua za firmware yako hapa chini ili kuingia Setup Mode. Hifadhi mabadiliko yako ya mwisho na uwashe Omarchy.

3. Ukiwa umerudi Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Katika Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja katika mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Katika kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo zilizosajiliwa upya mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Katika miundo mingine, washa upya kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haifanyi hivyo, iwashe katika mipangilio yako ya UEFI. Katika bao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**.

   Katika bao za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha limewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot ilijiwasha yenyewe. Fanya hii kabla ya kurejesha BitLocker ikiwa uliisitisha. Uwekaji awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha ambavyo vinashindwa ukaguzi wa saini.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa katika Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Tumia hatua za firmware yako ili kuingia Setup Mode. Katika chapa nyingine, chagua chaguo linalofuta funguo **zote** za Secure Boot. Chagua **Restore Factory Keys** tu wakati hatua hizo zinahitaji hivyo. Epuka **Reset All Keys** na **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kupata chaguo.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Katika miundo yenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitishaji unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuwasha baadaye katika eneo-kazi lenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Katika baadhi ya miundo, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ katika OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha utakapowasha upya. |
| **Framework** | _Security > Secure Boot > PK Options_: futa **Platform Key (PK)** tu. Acha **Enforce Secure Boot** kama ilivyo wakati wa kufuta PK. Epuka **Erase all Secure Boot Settings**, ambayo inaweza kuficha hali ya Secure Boot kutoka Linux katika firmware iliyoathiriwa. Ikiwa tayari ulifuta funguo, zima **Enforce Secure Boot**, chagua **Restore Secure Boot to Factory Settings**, kisha hifadhi na uwashe Omarchy mara moja. Rudi kwenye firmware ili kufuta PK na uache **Enforce Secure Boot** ikiwa imezimwa hadi Omarchy isajili funguo zake. Baada ya kusajili na kuwasha upya, washa **Enforce Secure Boot** tena katika UEFI ikiwa Secure Boot inabaki imezimwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati mpangilio wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isitishe unapoweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine si katika kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminali kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe na uendeshe hii katika terminali ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya katika mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa katika Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` kinachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa ajili ya vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` kuwa kernel yako pekee, na isiyozuiwa na masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Ufunguo uliopo wa firmware unaweza kuwa unazuia usajili. Ikiwa unaweka kwa funguo mpya, fuata [maagizo ya firmware yako](#clearing-secure-boot-keys) ili kuingia Setup Mode. |
| Mpangilio unaendelea kukuomba ufute funguo, au UEFI inatoa **Audit Mode** tu | Katika firmware ya Dell iliyoathiriwa, futa funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Katika firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitishaji unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot unabaki umezimwa ikiwa firmware iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Katika bao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini tena faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa katika mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe tena kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` katika faili za Omarchy. |
| Uwekaji upya wa kiwanda au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
