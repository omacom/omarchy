# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Mara tu unapoitoa, bila wewe kusanidi chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila yako ya diski hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda ulisanidiwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani huhitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaosasishwa mfululizo, kwa hiyo marekebisho ya udhaifu wowote hupatikana mara tu yanapowekwa kwenye kifurushi. Tekeleza `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sehemu iliyosalia ya sura hii ni kile unachoweza kubadilisha: nywila zako, wakati mashine inapoziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huziweka kuwa sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hiyo hubaki sawa. Inaomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi, na kisha huweka nywila yako ya kuingia ilingane nayo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nywila yako ya kuingia pekee.
- Ikiwa mabadiliko yamekatizwa, tekeleza _Update > Password_ tena. Inaomba nywila inayofungua kiendeshi sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo.
- Kubadilisha nywila ya kiendeshi kingine kilichosimbwa kwa usimbaji fiche, tekeleza `omarchy drive password` kwenye terminal.

## Sudo bila nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kipindi kirefu cha kazi ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huwasha hilo, na hubaki imewashwa, katika kuwasha upya pia, hadi uizime. Ikoni nyekundu ya onyo hukaa kando ya viashiria vingine kwenye upau wa juu muda wote. Ibofye, au tekeleza amri tena, ili kuzima sudo bila nywila. Kutoka kwenye terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri inaripoti hitilafu ya idhini au ya usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi kuwa sudo bila nywila imezimwa.

Kuwa na macho wazi kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo hoja nzima, na hiyo pia ndiyo hatari nzima.

## Kuingia bila nywila

Baadhi ya mashine hulazimika kuanza bila mtu yeyote pale wa kuandika nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski kwenye taswira ya kuwasha, kwa hiyo mashine huwasha moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini pia huacha kuomba nywila yako. Hubaki imewashwa, ikiwa na ikoni nyekundu ya onyo kwenye upau wa juu, hadi ubofye ikoni hiyo au uitekekeze tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji usiohitaji uangalizi wa mashine kama hizo, tazama [usakinishaji usiohitaji uangalizi](06-unattended-installs.md).)

## Vifunguo vya SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake mwenyewe wa SSH, uliofungamanishwa na chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa ufunguo mmoja. Tekeleza `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au ombi, na faili yake haina faida kwenye mashine nyingine yoyote, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Vifunguo vya TPM ni ECDSA, si Ed25519, ambayo GitHub na OpenSSH zote huikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, ukiwa na kaulisiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish SSH Key to GitHub_ kwenye kila kompyuta, au tekeleza `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na hufungua ukurasa wa GitHub wa kuuonngeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow SSH Logins_ na uchague kuchukua vifunguo vyako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync SSH Keys from GitHub_ (au tekeleza `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza vifunguo vilivyochapishwa tangu wakati huo na huondoa vile ulivyovifuta kutoka GitHub. Vifunguo ulivyoongeza kwa mkono huachwa kama vilivyo. Kila akaunti imefungamanishwa na kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, ulandanishaji hukataa badala ya kuruhusu vifunguo vyao viingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, landanisha jina jipya.

Kustaafisha kompyuta, au kukata moja uliyopoteza, chagua _Setup > Security > SSH > Revoke SSH Key on GitHub_ (au tekeleza `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa vifunguo vyako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta ulio sahihi, kisha landanisha kama katika hatua ya 3. Ukifuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, ulandanishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyolandanishwa tayari una vizuizi vya ndani vya SSH, ulandanishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kulandanisha huku ukiweka vifunguo vyako vilivyozuiliwa.

GitHub huondoa vifunguo ambavyo havijatumika nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itatoweka kwa njia hiyo, na ulandanishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH mara tu unapoitoa: wakala wa TPM, ambaye hushikilia ufunguo wa kompyuta hii. Vifunguo vingine unavyoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH mwenyewe nyuma yake, kwa hiyo wakala mmoja huhudumia zote mbili, na unaandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa ulisanidi wakala wa zamani wa gcr kabla, Omarchy iliuacha kama ulivyo. Chagua _Setup > Security > SSH > Switch SSH to TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili ya zamani kama `~/.ssh/config.bak`. Tekeleza `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye mfuko wako wa vifunguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kumruhusu wakala wa TPM kufikia vifunguo vya 1Password pia.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, ikiwa na vighairi vichache:

| Kinachoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu printa na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa router yako |
| Maswali ya DNS kutoka kwa vyombo vya Docker | Hukubaliwa tu kwenye anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huwapa vyombo vyake |

Mambo mengine mawili yamefungwa ambayo huenda ungetarajia yawe wazi:

- **SSH imezimwa** hadi uiwasha kupitia _Setup > Security > SSH > Allow SSH Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nywila, na ndipo tu hufungua port 22 (ikiwa na kikomo cha kiwango dhidi ya mashambulizi ya nguvu ghafi). _Stop SSH Logins_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua port kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia vyombo vyako visifichuliwe.

## Mahali programu yako inapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji wa hiari michache tu, kama vile vivinjari vya wahusika wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huiweka ipatikane. Kila kitu kimesainiwa, tazama [vifunguo vya kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Tekeleza _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ikiwa umeombwa, na uwasha upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine: miunganisho ya mtandao, vifunguo vya mwenyeji, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Factory reset si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nywila bila kusimba upya kwa usimbaji fiche kile kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishiwa systemd-boot kwa ajili ya Secure Boot hurudi kwenye bootloader yake ya awali, kwa hiyo mmiliki wake anayefuata husanidi Secure Boot kutoka mwanzo.

## Vifunguo vya Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hiyo unaweza kuangalia kuwa kile ulichopakua ni kile Omarchy ilichochapisha. Ufunguo wa umma wa sahihi zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauweka pia, na ndicho jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofika kwenye mashine yako.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kuwa bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo huihitaji, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptop za Snapdragon zinazotumika). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa vifunguo vya UEFI Secure Boot. ZBook huhitaji suluhisho la muda la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuisanidi ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni kitu hicho hicho kinachofanywa kwa mkono. Kwenye bodi za MSI, angalia pia mpangilio wa awali wa firmware katika hatua ya 4 ya [Kuwasha Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hutokea katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo ilikuwa ikiitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hali ya kulala kwa kina haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa hadi sasa?** Tekeleza `omarchy update` na uwasha upya ikiwa inakuomba ufanye hivyo.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta vifunguo vya Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine ukiwa na diski ya MBR?** Kabla Omarchy haijabadilisha kwenda systemd-boot kwa ajili ya Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa inapata MBR (`dos`).
- **Bootloader gani?** Tekeleza `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako kwenda systemd-boot, bootloader ambayo Secure Boot huhitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Kuwasha Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa inaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na utekeleze ukaguzi tena.

2. Ikiwa tayari umesanidi Omarchy Secure Boot na umeweka vifunguo vyake, au unasimamia vifunguo vyako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea vifunguo vingine maalum vya Secure Boot, simama hapa na uangalie na yeyote anayesimamia vifunguo hivyo. Kuvifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa vifunguo vyote vya Secure Boot kama inavyoonyeshwa kwenye jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi Omarchy, sajili vifunguo vya Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta vifunguo vipya vilivyosajiliwa mara moja (hata unapoingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye miundo mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haifanyi hivyo, iwashe katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye bodi za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata kama Secure Boot iliwashwa kiotomatiki. Fanya hili kabla ya kurejesha BitLocker ikiwa uliisitisha. Mpangilio wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha vinavyoshindwa ukaguzi wa sahihi.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta vifunguo vya Secure Boot

Chagua chaguo linalofuta vifunguo **vyote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode imewashwa. Kwenye miundo yenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuanza baadaye kwenye eneo-kazi lenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa inatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa urejeshaji wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unaposanidi Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa urejeshaji wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na utekeleze:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na utekeleze hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Kuzima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, tekeleza:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyosalia katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa ajili ya `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, tekeleza `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa huhitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe dhidi ya masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Tekeleza `sudo omarchy boot rebuild` na uwasha upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Firmware yako huenda ilifuta ufunguo mmoja tu. Ikiwa unasanidi ukiwa na vifunguo vipya, tumia chaguo linalofuta vifunguo **vyote** vya Secure Boot. |
| Usanidi unaendelea kukuomba ufute vifunguo, au UEFI inatoa **Audit Mode** pekee | Kwenye firmware ya Dell iliyoathiriwa, futa vifunguo vyote vya Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa wakati firmware iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Tekeleza `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, tekeleza `sudo pacman -S systemd-boot-omarchy-signed`. Kisha tekeleza `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Factory reset au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
