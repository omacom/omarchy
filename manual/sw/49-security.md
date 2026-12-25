# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Mara tu unapoitoa kwenye boksi, bila wewe kuhitaji kusanidi chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri lako la diski hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Ukuta wa ulinzi umewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [ukuta wa ulinzi](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, kwa hivyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sura hii iliyobaki ni kile unachoweza kubadilisha: nywila zako, ni lini mashine inaziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya vidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huzifanya ziwe sawa, na _Sasisha > Nenosiri_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hivyo hubaki sawa. Inaomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lilingane nalo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia tu.
- Ikiwa mabadiliko yataingiliwa, endesha _Sasisha > Nenosiri_ tena. Inaomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` katika terminal.

## Sudo isiyo na nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Sanidi > Usalama > Sudo Isiyo na Nenosiri_ huwasha hiyo, na hubaki imewashwa, hata baada ya kuwasha upya, hadi uizime. Aikoni nyekundu ya onyo hukaa karibu na viashiria vingine katika upau wa juu muda wote. Ibofye, au endesha amri hiyo tena, kuzima sudo isiyo na nenosiri. Kutoka kwenye terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi kuwa sudo isiyo na nenosiri imezimwa.

Kuwa mwangalifu kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hilo ndilo lengo zima, na pia ndilo hatari nzima.

## Kufuli ya diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Sanidi > Usalama > Kufuli ya Diski_ hufunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado unaandika nenosiri lile lile la diski wakati wa kuwasha, lakini hufanya kazi tu pamoja na chipu, kwa hivyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nenosiri pekee. Usakinishaji mpya kwa kawaida huwasha hii yenyewe wakati kompyuta inaiunga mkono, lakini huiacha imezimwa kwenye diski iliyosimbwa kwa usimbaji fiche uliyoiandaa mwenyewe.

Kuiwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari ina mmoja. Uhifadhi katika kidhibiti chako cha nywila: huifungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Kufuli ya Diski tena kuizima, jambo ambalo unapaswa kulifanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Katika terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nenosiri

Baadhi ya mashine zinapaswa kuwasha bila mtu wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Sanidi > Usalama > Kuingia Bila Nenosiri_ huweka ufunguo unaofungua diski katika picha ya kuwasha, kwa hivyo mashine huwasha moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini pia huacha kuomba nenosiri lako. Hubaki imewashwa, ikiwa na aikoni nyekundu ya onyo katika upau wa juu, hadi ubofye aikoni hiyo au uiendeshe tena kuizima, jambo linaloondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa mashine kama hizo bila kuhudhuria, tazama [usakinishaji usiosimamiwa](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop humaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au kidokezo, na faili yake haina maana kwenye mashine nyingine yoyote, kwa hivyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote huzikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, ukiwa na kaulisiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Sanidi > Usalama > SSH > Chapisha Ufunguo kwenye GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa bado hakuna, huunakili, na hufungua ukurasa wa GitHub wa kuuongezia. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hilo pia ndilo linalokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Sanidi > Usalama > SSH > Ruhusu Kuingia_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Sanidi > Usalama > SSH > Sawazisha Funguo kutoka GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imebandikwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hivyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, usawazishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, sawazisha jina jipya.

Kustaafisha kompyuta, au kukata moja uliyoipoteza, chagua _Sanidi > Usalama > SSH > Ondoa Ufunguo kwenye GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha sawazisha kama katika hatua ya 3. Ukifuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, usawazishaji hukataa badala ya kukufungia nje, kwa hivyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyosawazishwa tayari una vizuizi vya ndani vya SSH, usawazishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo kuacha kusawazisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta inayoingia tu kwenye kompyuta zako nyingine itaanguka kwa njia hiyo, na usawazishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH mara tu unapoitoa kwenye boksi: wakala wa TPM, unaoshikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huendelea hadi kwa wakala wa OpenSSH wenyewe nyuma yake, kwa hivyo wakala mmoja huhudumia zote mbili, na unaandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa ulisanidi wakala wa zamani wa gcr hapo awali, Omarchy iliuacha. Chagua _Sanidi > Usalama > SSH > Badilisha hadi TPM_ kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye mkufu wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Ukuta wa ulinzi

Ukuta wa ulinzi umewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, ukiwa na vighairi vichache:

| Inaruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa kipanga njia chako |
| Maswali ya DNS kutoka kwenye kontena za Docker | Hukubaliwa tu katika anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huzipa kontena zake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Sanidi > Usalama > SSH > Ruhusu Kuingia_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na ndipo tu hufungua port 22 (imepunguzwa kiwango dhidi ya nguvu ya kikatili). _Acha Kuingia_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) kuzuia kontena zako zisiwekwe wazi.

## Mahali programu yako inapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake ya Vifurushi ya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji wa hiari michache tu, kama vivinjari vya wahusika wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, unaoiweka ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Ondoa > Weka Upya wa Kiwanda_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na kufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za seva pangishi, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [picha ya hali](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Kuweka upya wa kiwanda si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa hadi systemd-boot kwa Secure Boot hurudi kwenye kipakiaji chake cha awali cha kuwasha, kwa hivyo mmiliki wake anayefuata huweka Secure Boot kuanzia mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hivyo unaweza kuangalia kuwa ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa sahihi zote za ISO na vifurushi vya repo ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinauweka pia, na ndiyo jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofika kwenye mashine yako.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kuangalia kuwa kipakiaji cha kuwasha (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama laptop za Snapdragon zinazoungwa mkono). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Sanidi > Usalama > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lile lile lililofanywa kwa mkono. Kwenye bodi za MSI, pia angalia uwekaji wa awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo ilikuwa ikiitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja hadi humo.

### Kabla ya kuanza

Jua unachoacha:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Simamisha BitLocker kwa muda](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa inakuomba kufanya hivyo.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Je, unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine ukiwa na diski ya MBR?** Kabla Omarchy haijabadilisha hadi systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Kipakiaji gani cha kuwasha?** Endesha `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamisho hufuta snapshot zako za zamani, na Windows inaweza kutoweka kwenye menyu ya kuwasha, kwa hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa inaripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uhakikishe na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja hadi kwenye mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye modeli nyingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwashe katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye bodi za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwashwa kiotomatiki. Fanya hili kabla ya kurejesha BitLocker ikiwa uliisimamisha kwa muda. Uwekaji wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha vinavyoshindwa ukaguzi wa sahihi.

5. Angalia kuwa inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisimamisha BitLocker kwa muda, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Brand | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Kwenye modeli zenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini itabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itakupa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hivyo ikiwa pia unatumia Windows yenye BitLocker, isimamishe kwa muda unapoweka Secure Boot. (Kusimamisha kwa muda kunatosha hapa. Kusakinisha Omarchy karibu na Windows ni tofauti: kwa hilo, BitLocker inapaswa [kuzimwa kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wenye tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Unapokuwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isimamishe kwa muda](#windows-and-bitlocker) kwanza.
2. Washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisimamisha BitLocker kwa muda, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako imejijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` iwe kernel yako pekee, na isizuiwe kusasishwa. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Firmware yako huenda ilifuta ufunguo mmoja tu. Ikiwa unaweka kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| Usanidi unaendelea kukuomba ufute funguo, au UEFI inatoa **Audit Mode** tu | Kwenye firmware ya Dell iliyoathiriwa, futa funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa wakati firmware iko katika Audit Mode. Washa Omarchy na ufungue _Sanidi > Usalama > Secure Boot_. Chagua **Sajili upya funguo za Secure Boot** ikiwa inatolewa, kisha thibitisha **Washa Secure Boot sasa?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kuweka upya wa kiwanda au kurejesha snapshot inakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
