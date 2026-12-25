# Usalama

Omarchy inauchukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza kompyuta ndogo hakuwezi kusababisha dharura ya usalama. Mara tu unapoitumia, bila chochote cha kuwekwa na wewe:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa njia fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila yako ya diski hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Ngome imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani huhitaji. Tazama [ngome](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea, kwa hiyo marekebisho ya udhaifu wowote hupatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inakotoka](#where-your-software-comes-from).

Sura hii iliyobaki ni kile unachoweza kubadilisha: nywila zako, ni wakati gani mashine huziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa uthibitishaji kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa maunzi](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa njia fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huzifanya ziwe sawa, na _Update > Password_ kwenye menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hiyo hubaki sawa. Huomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi, na kisha huweka nywila yako ya kuingia ili ilingane nayo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nywila yako ya kuingia tu.
- Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena. Huomba nywila inayofungua kiendeshi sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo.
- Kubadilisha nywila ya kiendeshi kingine kilichosimbwa kwa njia fiche, endesha `omarchy drive password` kwenye terminal.

## sudo isiyo na nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huwasha hiyo, na hubaki imewashwa, hata baada ya kuwasha upya, hadi uizime. Ikoni nyekundu ya onyo hukaa karibu na viashiria vingine kwenye upau wa juu wakati wote. Ibofye, au endesha amri tena, ili kuzima sudo isiyo na nywila. Kutoka kwenye terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri itaripoti hitilafu ya idhini au ya kusafisha, itatue kabla ya kujaribu tena: hitilafu haimaanishi kuwa sudo isiyo na nywila imezimwa.

Kuwa macho kuhusu hii: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu yote, na hiyo pia ndiyo hatari yote.

## Kufuli ya diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ hufunga diski yako iliyosimbwa kwa njia fiche kwenye kompyuta hii. Bado huandika nywila ile ile ya diski wakati wa kuanza, lakini hufanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nywila pekee. Usakinishaji mpya kwa kawaida huwasha hii yenyewe wakati kompyuta inaiunga mkono, lakini huiacha imezimwa kwenye diski iliyosimbwa kwa njia fiche uliyoiandaa mwenyewe.

Kuiwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari ina mmoja. Uhifadhi kwenye kidhibiti chako cha nywila: hufungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena ili kuizima, jambo unalopaswa kufanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Kwenye terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nywila

Baadhi ya mashine hulazimika kuanza bila mtu yeyote wa kuandika nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski kwenye picha ya kuwasha, kwa hiyo mashine huwasha moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini huacha pia kuomba nywila yako. Hubaki imewashwa, ikiwa na ikoni nyekundu ya onyo kwenye upau wa juu, hadi ubofye ikoni hiyo au uiendeshe tena ili kuizima, jambo linaloondoa ufunguo kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa mashine kama hizo bila uangalizi, tazama [usakinishaji usio na uangalizi](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya kompyuta ndogo nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza kompyuta ndogo humaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila nenosiri au kidokezo, na faili yake haina faida kwenye mashine nyingine yoyote, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote hukubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta yako, ikiwa na nenosiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke kwenye menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na hufungua ukurasa wa GitHub wa kuuonngeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow Logins_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imefungwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, ulandanishaji hukataa badala ya kuruhusu funguo zake ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, landanisha jina jipya.

Kustaafisha kompyuta, au kukata moja uliyopoteza, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha landanisha kama katika hatua ya 3. Ukifuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, ulandanishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyolandanishwa tayari una vizuizi vya ndani vya SSH, ulandanishaji hurekodi kitambulisho chake cha akaunti ya GitHub kwenye maoni ya `# omarchy-ssh-sync` kwenye `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kulandanisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumika nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itatoweka hivyo, na ulandanishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH mara tu unapoitumia: wakala wa TPM, ambaye hushikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH yenyewe nyuma yake, kwa hiyo wakala mmoja huhudumia zote mbili, na huandika nenosiri la ufunguo mara moja kwa kila kuingia.

Ikiwa uliweka wakala wa zamani wa gcr hapo awali, Omarchy iliuacha. Chagua _Setup > Security > SSH > Switch to TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili la zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye mkusanyiko wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` kwenye `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Ngome

Ngome imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Kinachoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na ugunduzi wa UPnP | Ruhusa za kawaida za UFW, ikiwa ni pamoja na kupata anwani kutoka kwa kipanga njia chako |
| Maswali ya DNS kutoka kwenye vyombo vya Docker | Hukubaliwa tu kwenye anwani ya daraja ya Docker (172.17.0.1), kitatuzi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huwapa vyombo vyake |

Mambo mawili zaidi yamefungwa ambayo unaweza kutarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nywila, na ndipo tu hufungua port 22 (iliyowekewa kikomo cha kiwango dhidi ya majaribio ya nguvu). _Stop Logins_ kwenye menyu ile ile huizima tena.
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia vyombo vyako visifichuliwe.

## Mahali programu yako inakotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na hazina yake yenyewe ya Omarchy Package Repository. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji wa hiari michache tu, kama vivinjari vya wahusika wengine, huchukua kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huifanya ipatikane. Kila kitu kimetiwa sahihi, tazama [funguo za kutia sahihi](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe tena. Endesha _Remove > Factory Reset_ kwenye menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ukiombwa, na uwakishe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho kwenye `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na husafisha utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na vyote. Kinachojitokeza ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimesimbwa kwa njia fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo hupatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Kuweka upya kwa kiwandani si kufuta kwa usalama. Kwenye kiendeshi kisichosimbwa kwa njia fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nywila bila kusimba tena kwa njia fiche kile kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa kufuta kwa usalama wa mtengenezaji wa kiendeshi kabla ya kusakinisha tena na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishiwa systemd-boot kwa ajili ya Secure Boot hurudi kwenye bootloader yake ya asili, kwa hiyo mmiliki wake anayefuata huweka Secure Boot kutoka mwanzo.

## Funguo za Kutia Sahihi

Kila ISO na kifurushi cha Omarchy kimetiwa sahihi, kwa hiyo unaweza kuangalia kuwa kile ulichopakua ni kile Omarchy ilichochapisha. Ufunguo wa umma wa sahihi zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([hakiki kwenye openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauo pia, na ndiyo jinsi mabadiliko yoyote ya ufunguo ya baadaye yanavyokufikia kwenye mashine yako.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kuwa bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimetiwa sahihi kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo huhitaji, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyotiwa sahihi (`linux-omarchy-efi-signed`, kama kompyuta ndogo za Snapdragon zinazoungwa mkono). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo wa UEFI Secure Boot. ZBook huhitaji njia ya kutatua usingizi ambayo hugongana na Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ kwenye menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lile lile linalofanywa kwa mkono. Kwenye mbao za MSI, angalia pia mpangilio wa awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hutokea kwenye mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo ilikuwa ikiitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachopoteza:

- Hibernation haifanyi kazi ikiwa Secure Boot imewashwa.
- Baadhi ya snapshots za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote kwenye mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwakishe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Kwenye mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama kwenye kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia kwenye kumbukumbu (Intel VT-d au AMD-Vi).
- **Je, unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya kompyuta ndogo, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine na diski ya MBR?** Kabla ya Omarchy kubadilisha kwenda systemd-boot kwa ajili ya Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Bootloader gani?** Endesha `omarchy boot backend`. Ikiwa itasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako kwenda systemd-boot, bootloader ambayo Secure Boot huhitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshots zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa Matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uangalie na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa kwenye jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa tena kwenye Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja kwenye mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado huonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili tena mara moja zaidi, kisha washa **Secure Boot** kwenye UEFI. Kwenye modeli nyingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwasha kwenye mipangilio yako ya UEFI. Kwenye mbao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye mbao za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwashwa kiotomatiki. Fanya hii kabla ya kuendeleza BitLocker ikiwa uliisitisha. Mpangilio wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha ambavyo vinashindwa ukaguzi wa sahihi.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [iwasha tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Kwenye modeli zenye menyu ya InsydeH2O _Security_ (kama XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa Matatizo](#troubleshooting). Ikiwa skrini hubaki nyeusi wakati wa kuanza baadaye kwenye eneo-kazi lenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isitishe unapoweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy karibu na Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi kwenye Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii kwenye terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa tena kwenye Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa kwenye Windows na [iwasha tena](#windows-and-bitlocker).

### Utatuzi wa Matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachotaja na folda yake iliyobaki kwenye `/var/lib/dkms`, au kibadilishe na toleo lililotiwa sahihi la Omarchy, kama `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyotiwa sahihi huhitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe na masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) kwenye mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** kwenye mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwakishe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Firmware yako huenda ilifuta ufunguo mmoja tu. Ikiwa unaweka na funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| Usanidi huendelea kukuomba ufute funguo, au UEFI hutoa **Audit Mode** tu | Kwenye firmware ya Dell iliyoathiriwa, futa funguo zote za Secure Boot na uchague **Audit Mode** kwenye UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa ikiwa firmware iko kwenye Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa itatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** kwenye mipangilio yako ya UEFI. Kwenye mbao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama `sbctl sign`, ilitia sahihi tena faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe tena kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kuweka upya kwa kiwandani au kurejesha snapshot hukataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
