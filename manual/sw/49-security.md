# Usalama

Omarchy inachukulia usalama kwa uzito wa hali ya juu. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Moja kwa moja, bila wewe kusanidi chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila ya diski yako hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda ulisanidiwa bila usimbaji fiche.
- **Ngome imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [ngome](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaosasishwa mfululizo, kwa hiyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na utakuwa nayo.
- **Programu zako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu zako zinapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: nywila zako, ni lini mashine inakuomba hizo, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua diski wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huziweka kuwa sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hiyo zinabaki sawa. Inakuomba nywila ya sasa ya diski, kisha mpya, hubadilisha ya diski, na kisha huweka nywila yako ya kuingia ili ilingane.

- Kwenye mashine isiyo na usimbaji fiche wa diski, hubadilisha nywila yako ya kuingia tu.
- Ikiwa mabadiliko yamekatizwa, endesha _Update > Password_ tena. Inakuomba nywila inayofungua diski sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo.
- Kubadilisha nywila ya diski nyingine iliyosimbwa kwa usimbaji fiche, endesha `omarchy drive password` katika terminal.

## Sudo bila nywila

Wakati mwingine unataka `sudo` iache kukuomba, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huwasha hilo, na linabaki limewashwa, hata baada ya kuwasha upya, hadi utakapozima. Ikoni ya onyo, nyekundu katika mandhari nyingi, hukaa kando ya viashiria vingine kwenye upau wa juu muda wote. Bofya hiyo, au endesha amri tena, ili kuzima sudo bila nywila. Kutoka terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri inaripoti hitilafu ya idhini au ya usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi sudo bila nywila imezimwa.

Kuwa macho wazi kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Ndiyo maana yake yote, na ndiyo pia hatari yake yote.

## Kufunga diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ huifunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado unachapa nywila ile ile ya diski wakati wa kuwasha, lakini inafanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nywila pekee. Usakinishaji mpya kwa kawaida huwasha hili lenyewe wakati kompyuta inaliunga mkono, lakini huliziacha limezimwa kwenye diski iliyosimbwa kwa usimbaji fiche uliyoiandaa mwenyewe.

Kuiwasha hukupa funguo ya kurejesha, isipokuwa diski tayari ina moja. Ihifadhi katika kidhibiti nywila chako: hufungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena ili kuizima, jambo unalopaswa kufanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Katika terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nywila

Mashine nyingine lazima ziwake bila mtu wa kuchapa nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja uliyoikabidhi kwa wakala. _Setup > Security > Passwordless Login_ huweka funguo inayofungua diski kwenye taswira ya kuwasha, kwa hiyo mashine huwaka moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini huacha pia kukuomba nywila yako. Inabaki imewashwa, na ikoni ya onyo kwenye upau wa juu, hadi utakapobofya ikoni hiyo au kuiendesha tena ili kuizima, jambo linaloondoa funguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: funguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa mashine kama hizo bila mtu, tazama [usakinishaji usiosimamiwa](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na funguo yake ya SSH, imefungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa funguo moja. Endesha `omarchy security ssh key` kuona funguo ya umma ya kompyuta hii. Mara ya kwanza, huunda moja.

Funguo hufanya kazi bila kaulisiri au kidukizo, na faili yake haina maana kwenye mashine nyingine yoyote, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuitumia wakati inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote hukubali.

Kompyuta isiyo na TPM, kama vile Mac ya Apple Silicon, haipati funguo kutoka Omarchy. Leta yako, yenye kaulisiri.

Kutumia funguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda funguo ikiwa bado hakuna, huinakili, na hufungua ukurasa wa GitHub wa kuiongeza. Ipe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia ndani yake, chagua _Setup > Security > SSH > Allow Logins_ na uchague kunyakua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia ndani yake. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imebandikwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, usawazishaji hukataa badala ya kuruhusu funguo zake ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, sawazisha jina jipya.

Kustaafisha kompyuta, au kuzuia iliyopotea, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha sawazisha kama katika hatua ya 3. Ikiwa utafuta funguo ya mwisho kwenye akaunti yako ya GitHub, usawazishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila funguo kwenye akaunti iliyosawazishwa tayari ina vizuizi vya ndani vya SSH, usawazishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kusawazisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itaanguka kwa njia hiyo, na usawazishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH moja kwa moja: wakala wa TPM, ambaye hushikilia funguo ya kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH mwenyewe nyuma yake, kwa hiyo wakala mmoja hutumikia zote mbili, na unachapa kaulisiri ya funguo mara moja kwa kila kuingia.

Ikiwa ulisanidi wakala wa zamani wa gcr awali, Omarchy iliuacha. Chagua _Setup > Security > SSH > Switch to TPM_ ili kuhama, kisha toka na uingie tena. Huunda funguo ya kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua funguo ambayo gcr alikuwa akiifungua kutoka kwenye mkufu wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita funguo ya kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia funguo ya TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Ngome

Ngome imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Zinazoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, and UPnP discovery | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa ruta yako |
| Maswali ya DNS kutoka kwa kontena za Docker | Hukubaliwa tu katika anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta chenyewe, kutoka kwa masafa ya anwani za faragha ambayo Docker huipa kontena zake |

Vitu viwili zaidi vimefungwa ambavyo huenda ungetarajia viko wazi:

- **SSH imezimwa** hadi utakapoiwasha kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha funguo yako ya SSH, huzima kuingia kwa nywila, na ndipo tu hufungua port 22 (imepunguzwa kasi dhidi ya mashambulizi ya nguvu). _Stop Logins_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua port kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi.

## Mahali programu zako zinapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake ya Vifurushi ya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji michache tu ya hiari, kama vivinjari vya watu wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huifanya ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima kuisakinisha upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, chapa `reset` kuthibitisha, ingiza nywila yako ya usimbaji fiche wa diski ukiombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za seva pangishi, na vyote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake na nywila, ambayo pia hufungua diski ikiwa imesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Uwekaji upya wa kiwandani si ufutaji salama. Kwenye diski isiyosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye iliyosimbwa hubadilisha nywila bila kusimba upya kwa usimbaji fiche kile kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa diski kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa hadi systemd-boot kwa Secure Boot hurudi kwa kipakiaji chake cha asili cha kuwasha, kwa hiyo mmiliki wake anayefuata husanidi Secure Boot kutoka mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, kwa hiyo unaweza kuangalia kwamba ulichopakua ndicho Omarchy ilichochapisha. Funguo ya umma ya sahihi zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinayo pia, na ndiyo jinsi mabadiliko yoyote ya funguo ya baadaye yanavyofika kwenye mashine yako.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kuangalia kwamba kipakiaji cha kuwasha (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya, kama [Fortnite](23-gaming.md#fortnite).

Inafanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama laptop za Snapdragon zinazoungwa mkono). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot.

Njia rahisi zaidi ya kuisanidi ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo chini ni kitu kile kile kinachofanywa kwa mkono. Kwenye ubao za MSI, angalia pia mpangilio wa awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hali ya hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Simamisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa inakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo hufunga kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine na diski ya MBR?** Kabla Omarchy haijabadilisha hadi systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Kipakiaji gani cha kuwasha?** Endesha `omarchy boot backend`. Ikiwa inasema `limine`, lazima utumie menyu badala ya hatua zilizo chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot inahitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows inaweza kuanguka kutoka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa inaripoti tatizo, lirekebishe (tazama [Utatuzi wa Matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umesanidi Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uangalie na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwaka. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo chini, kisha hifadhi na utoke.

3. Ukiwa umerudi katika Omarchy, andikisha funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizondikishwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, andikisha mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye modeli nyingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye ubao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye ubao za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha limewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwaka kiotomatiki. Fanya hili kabla ya kurejesha BitLocker ikiwa uliisimamisha. Mpangilio wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha vinavyoshindwa ukaguzi wa sahihi.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisimamisha BitLocker, waka ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Chapa | Wapi kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Kwenye modeli zenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali nambari yoyote ya uthibitisho inayoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa Matatizo](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuwasha baadaye kwenye desktop yenye kadi ya michoro, chomeka kifuatilishi kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa inatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha utakapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai funguo yake ya kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isimamishe wakati unaposanidi Secure Boot. (Kusimamisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi funguo yako ya kurejesha yenye tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hili katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isimamishe](#windows-and-bitlocker) kwanza.
2. Washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi katika Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisimamisha BitLocker, waka ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa Matatizo

| Tatizo | Suluhisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshaji ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshaji vilivyosainiwa huhitaji `linux-omarchy` kuwa kernel yako pekee, na isizuiliwe kupata masasisho. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya funguo ya `immutable` wakati wa uandikishaji | Firmware yako huenda ilifuta funguo moja tu. Ikiwa unasanidi kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| Usanidi unaendelea kukuomba ufute funguo, au UEFI inatoa **Audit Mode** tu | Kwenye firmware ya Dell iliyoathirika, futa funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali nambari ya uthibitisho inayoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa wakati firmware iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye ubao za ASUS, weka pia **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Uwekaji upya wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
