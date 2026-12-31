# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Moja kwa moja, bila wewe kuhitaji kuweka chochote:

- **ISO ya sasa ya Omarchy husimba mfumo wako na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri la diski yako hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea, kwa hivyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [programu yako hutoka wapi](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: manenosiri yako, ni lini mashine huomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa uthibitishaji wa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha manenosiri yako

Usakinishaji uliosimbwa kwa usimbaji fiche una manenosiri mawili: moja hufungua kiendeshi wakati wa kuwasha, jingine ni la kuingia na `sudo`. Usanidi huziweka sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hivyo hubaki sawa. Huomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lililingane.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia tu.
- Ikiwa mabadiliko yamekatizwa, endesha _Update > Password_ tena. Huomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Kubadilisha nenosiri la kiendeshi kingine kilichosimbwa, endesha `omarchy drive password` katika terminal.

## sudo bila nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Setup > Security > Passwordless Sudo_ huwasha hilo, na hubaki limewashwa, hata baada ya kuwasha upya pia, hadi ulizime. Ikoni ya onyo, nyekundu katika mandhari nyingi, hukaa kando ya viashiria vingine katika upau wa juu wakati wote. Ibofye, au endesha amri tena, kuzima sudo bila nenosiri. Kutoka terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri inaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi sudo bila nenosiri imezimwa.

Kuwa mwangalifu kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hiyo ndiyo sababu yote, na pia ndiyo hatari yote.

## Kufuli la diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ hufunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado unaandika nenosiri lile lile la diski wakati wa kuwasha, lakini hufanya kazi tu pamoja na chipu, kwa hivyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nenosiri pekee. Usakinishaji mpya kwa kawaida huwasha hili lenyewe wakati kompyuta inaliunga mkono, lakini huliziacha limezimwa kwenye diski iliyosimbwa uliyoiandaa mwenyewe.

Kuliwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari ina mmoja. Uhifadhi katika kidhibiti chako cha manenosiri: hufungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena kulizima, jambo ambalo unapaswa kufanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Katika terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nenosiri

Baadhi ya mashine zinapaswa kuwaka bila mtu yeyote hapo wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski kwenye picha ya kuwasha, kwa hivyo mashine huwaka moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini pia huacha kuomba nenosiri lako. Hubaki limewashwa, na ikoni ya onyo katika upau wa juu, hadi ubofye ikoni hiyo au uendeshe tena kulizima, jambo ambalo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji usiosimamiwa wa mashine kama hizo, tazama [usakinishaji usiosimamiwa](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa katika laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop humaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila passphrase au kidokezo, na faili yake haina faida kwenye mashine nyingine yoyote, kwa hivyo hauwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote hukubali.

Kompyuta isiyo na TPM, kama vile Mac ya Apple Silicon, hapati ufunguo kutoka Omarchy. Leta yako, yenye passphrase.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa bado haupo, huunakili, na hufungua ukurasa wa GitHub wa kuuonngeza. Upe jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow Logins_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa pekee. Kila akaunti imefungwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hivyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, usawazishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, sawazisha jina jipya.

Kustaafisha kompyuta, au kukata ile uliyopoteza, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha sawazisha kama katika hatua ya 3. Ikiwa utafuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, usawazishaji hukataa badala ya kukufungia nje, kwa hivyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyosawazishwa tayari una vizuizi vya ndani vya SSH, usawazishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo kuacha kusawazisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itaanguka kwa njia hiyo, na usawazishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH moja kwa moja: wakala wa TPM, ambao hushikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH mwenyewe nyuma yake, kwa hivyo wakala mmoja huhudumia zote mbili, na unaandika passphrase ya ufunguo mara moja kwa kila kuingia.

Ikiwa uliweka wakala wa zamani wa gcr awali, Omarchy iliuacha pekee. Chagua _Setup > Security > SSH > Switch to TPM_ kubadilisha, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili la zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye keyring yako.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Firewall

Firewall imewashwa kwa chaguomsingi na huzuia trafiki yote inayoingia, na vighairi vichache:

| Inaruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa router yako |
| Maswali ya DNS kutoka kwenye kontena za Docker | Hupokelewa tu katika anwani ya daraja ya Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye safu za anwani za faragha ambazo Docker huipa kontena zake |

Mambo mawili zaidi yamefungwa ambayo unaweza kutarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na hapo ndipo hufungua port 22 (imepunguzwa kasi dhidi ya mashambulizi ya kubahatisha). _Stop Logins_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua port kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) kuzuia kontena zako zisiwekwe wazi.

## Programu yako hutoka wapi

Kwa chaguomsingi, Omarchy hutegemea tu vifurushi kutoka kwenye hifadhi za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hifadhi yake ya Vifurushi ya Omarchy. Visakinishi vilivyojengwa ndani vya kivinjari na kihariri pia hutumia hifadhi hizi. Bado unaweza kusakinisha programu kutoka AUR kwa kutumia _Install > AUR_.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambayo huifanya ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ikiwa utaulizwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na husafisha utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Factory reset si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kile kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa hadi systemd-boot kwa Secure Boot hurudi kwa bootloader yake ya asili, kwa hivyo mmiliki wake anayefuata huweka Secure Boot kutoka mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hivyo unaweza kuangalia kwamba ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hifadhi ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauweka pia, na ndicho jinsi mabadiliko yoyote ya ufunguo ya baadaye yanavyokufikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kuangalia kwamba bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuziwasha, kwa hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo huhitaji, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama laptop za Snapdragon zinazoungwa mkono). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo wa UEFI Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo chini ni jambo lile lile lililofanywa kwa mkono. Kwenye ubao wa MSI, pia angalia mpangilio wa awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachopoteza:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo hufunga kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blade nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine na diski ya MBR?** Kabla ya Omarchy kubadilisha hadi systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa utapata MBR (`dos`).
- **Bootloader gani?** Endesha `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, bootloader ambayo Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows inaweza kuondoka kwenye menyu ya kuwasha, kwa hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuwasha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa inaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uulize anayezisimamia funguo hizo. Kuzibadilisha kunaweza kuzuia mfumo mwingine wa uendeshaji kuwaka. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na ufuate hatua za firmware yako hapo chini kuingia Setup Mode. Hifadhi mabadiliko yako ya mwisho na uwasha Omarchy.

3. Ukiwa umerudi Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili upya mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye miundo mingine, washa upya kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye ubao wa ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye ubao wa MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot ilijiwasha yenyewe. Fanya hivi kabla ya kuendeleza BitLocker ikiwa uliisitisha. Mpangilio wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha ambavyo vinashindwa ukaguzi wa saini.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Tumia hatua za firmware yako kuingia Setup Mode. Kwenye chapa nyingine, chagua chaguo linalofuta funguo **zote** za Secure Boot. Chagua **Restore Factory Keys** tu wakati hatua hizo zinahitaji. Epuka **Reset All Keys** na **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, kwa hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kupata chaguo.

| Chapa | Wapi kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode imewashwa. Kwenye miundo yenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa inatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > PK Options_: futa tu **Platform Key (PK)**. Acha **Enforce Secure Boot** kama ilivyo wakati wa kufuta PK. Epuka **Erase all Secure Boot Settings**, ambayo inaweza kuficha hali ya Secure Boot kutoka Linux kwenye firmware iliyoathiriwa. Ikiwa tayari ulifuta funguo, zima **Enforce Secure Boot**, chagua **Restore Secure Boot to Factory Settings**, kisha hifadhi na uwashe Omarchy mara moja. Rudi kwenye firmware kufuta PK na uache **Enforce Secure Boot** imezimwa hadi Omarchy isajili funguo zake. Baada ya kusajili na kuwasha upya, washa **Enforce Secure Boot** tena katika UEFI ikiwa Secure Boot inabaki imezimwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hivyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unaweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine isipokuwa kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, washa Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isitisha](#windows-and-bitlocker) kwanza.
2. Washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachotaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa huhitaji `linux-omarchy` kuwa kernel yako pekee, na isizuiliwe kupata masasiho. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Ufunguo uliopo wa firmware unaweza kuwa unazuia usajili. Ikiwa unaweka na funguo mpya, fuata [maagizo ya firmware yako](#clearing-secure-boot-keys) kuingia Setup Mode. |
| Usanidi unaendelea kukuomba kufuta funguo, au UEFI inatoa **Audit Mode** pekee | Kwenye firmware ya Dell iliyoathiriwa, futa funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot unabaki umezimwa wakati firmware iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi wa usanidi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye ubao wa ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Uwekaji upya wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
