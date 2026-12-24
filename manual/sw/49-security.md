# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji unaoweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Moja kwa moja, bila wewe kuhitaji kuweka chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri la diski yako hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda uliwekwa bila usimbaji fiche.
- **Ukuta wa usalama umewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani huhitaji. Tazama [ukuta wa usalama](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, kwa hiyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [mahali programu yako inapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: manenosiri yako, ni lini mashine huomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha manenosiri yako

Usakinishaji uliosimbwa kwa usimbaji fiche una manenosiri mawili: moja hufungua kiendeshi wakati wa kuwasha, jingine ni la kuingia na `sudo`. Usanidi huifanya yafanane, na _Sasisha > Nenosiri_ katika menyu ya Omarchy (`Super + Space`) hubadilisha yote mawili pamoja, kwa hiyo hubaki sawa. Huomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lifanane nalo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia tu.
- Ikiwa mabadiliko yataingiliwa, endesha _Sasisha > Nenosiri_ tena. Huomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo.
- Kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` kwenye terminal.

## Sudo isiyohitaji nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anakufanyia kazi ndefu ya mfumo. _Mipangilio > Usalama > Sudo Isiyohitaji Nenosiri_ huwasha hiyo, na hubaki imewashwa, hata baada ya kuwasha upya, hadi uizime. Aikoni nyekundu ya onyo hukaa kando ya viashiria vingine kwenye upau wa juu wakati wote. Ibofye, au endesha amri tena, kuzima sudo isiyohitaji nenosiri. Kutoka kwenye terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, itatue kabla ya kujaribu tena: hitilafu haimaanishi sudo isiyohitaji nenosiri imezimwa.

Kuwa na macho wazi kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Ndiyo maana yake yote, na pia ndiyo hatari yake yote.

## Kufuli ya diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Mipangilio > Usalama > Kufuli ya Diski_ huifunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado huandika nenosiri lile lile la diski wakati wa kuanza, lakini hufanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nenosiri pekee. Usakinishaji mpya kwa kawaida huwasha hii yenyewe wakati kompyuta inaiunga mkono, lakini huiacha imezimwa kwenye diski iliyosimbwa kwa usimbaji fiche uliyoiandaa mwenyewe.

Kuiwasha hukupa ufunguo wa kurejesha, isipokuwa diski tayari ina mmoja. Uhifadhi kwenye kidhibiti chako cha manenosiri: huifungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Kufuli ya Diski tena kuizima, jambo ambalo unapaswa kulifanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Kwenye terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia bila nenosiri

Baadhi ya mashine hulazimika kuanza bila mtu wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Mipangilio > Usalama > Kuingia Bila Nenosiri_ huweka ufunguo unaofungua diski kwenye picha ya kuwasha, kwa hiyo mashine huwaka moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini huacha pia kuomba nenosiri lako. Hubaki imewashwa, na aikoni nyekundu ya onyo kwenye upau wa juu, hadi ubofye aikoni hiyo au uiendeshe tena kuizima, jambo linaloondoa ufunguo kwenye diski.

Ikiwa imewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji wa mashine kama hizo bila kuhitaji mtu, tazama [usakinishaji usiohitaji msimamizi](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au kuulizwa, na faili yake haina maana kwenye mashine yoyote nyingine, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote huzikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, wenye kaulisiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` kuonyesha Chapisha na Ondoa kwenye menyu ya SSH.

1. Chagua _Mipangilio > Usalama > SSH > Chapisha Ufunguo wa SSH kwenye GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa bado hakuna, huunakili, na hufungua ukurasa wa GitHub wa kuuonggeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hiyo pia ndiyo inayokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Mipangilio > Usalama > SSH > Ruhusu Kuingia kwa SSH_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Mipangilio > Usalama > SSH > Sawazisha Funguo za SSH kutoka GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na huondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imebandikwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, usawazishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, sawazisha jina jipya.

Kustaafisha kompyuta, au kukata moja uliyopoteza, chagua _Mipangilio > Usalama > SSH > Ondoa Ufunguo wa SSH kwenye GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na huonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha sawazisha kama katika hatua ya 3. Ikiwa utafuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, usawazishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyosawazishwa tayari una vizuizi vya ndani vya SSH, usawazishaji hurekodi kitambulisho chake cha akaunti ya GitHub kwenye maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo kuacha kusawazisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itaanguka kwa njia hiyo, na usawazishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH moja kwa moja: wakala wa TPM, unaoshikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwenye wakala wa OpenSSH mwenyewe nyuma yake, kwa hiyo wakala mmoja hutumikia zote mbili, na huandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa uliweka wakala wa zamani wa gcr hapo awali, Omarchy aliiacha. Chagua _Mipangilio > Usalama > SSH > Badilisha SSH Kwenda TPM_ kuhamia, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na huweka faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye mkusanyiko wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kumruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Ukuta wa usalama

Ukuta wa usalama umewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, na vighairi vichache:

| Inaruhusiwa kuingia | Kwa nini |
| --- | --- |
| Bandari 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (bandari 5353) | Huruhusu vichapishaji na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa kipanga njia chako |
| Maswali ya DNS kutoka kwenye makontena ya Docker | Hukubaliwa tu kwenye anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huipa makontena yake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Mipangilio > Usalama > SSH > Ruhusu Kuingia kwa SSH_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na ndipo tu hufungua bandari 22 (yenye kikomo cha kasi dhidi ya majaribio ya nguvu). _Simamisha Kuingia kwa SSH_ katika menyu ile ile huizima tena.
- **Docker haiwezi kufungua bandari kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) kuzuia makontena yako yasiwekwe wazi.

## Mahali programu yako inapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu pakiti kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Pakiti ya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji wa hiari wa wachache tu, kama vivinjari vya wahusika wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, pakiti za Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambao huiweka ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Ondoa > Weka Upya Kiwandani_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ikiwa utaombwa, na uwashe upya.

Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa pakiti zote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na husafisha utambulisho wa mashine: miunganisho ya mtandao, funguo za seva, na vyote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [picha ya mfumo ya papo hapo](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Kuweka upya kiwandani si kufuta kwa usalama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nenosiri bila kusimba upya kwa usimbaji fiche kile kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa kufuta kwa usalama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishwa kwenda systemd-boot kwa Secure Boot hurudi kwenye kipakiaji chake cha awali cha kuwasha, kwa hiyo mmiliki wake anayefuata huweka Secure Boot kuanzia mwanzo.

## Funguo za kusaini

Kila ISO na pakiti ya Omarchy imesainiwa, kwa hiyo unaweza kuangalia kwamba ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na pakiti za hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha kwenye openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiti ya `omarchy/omarchy-keyring` ina ufunguo huo pia, na ndiyo jinsi mabadiliko yoyote ya ufunguo ya baadaye yanavyofika kwenye mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kwamba kipakiaji cha kuwasha (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama [Fortnite](23-gaming.md#fortnite).

Hufanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptop za Snapdragon zinazoungwa mkono). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot. ZBook huhitaji suluhisho la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuiweka ni _Mipangilio > Usalama > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza kupitia usanidi na hufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lile lile lililofanywa kwa mkono. Kwenye bodi za MSI, angalia pia mpangilio wa awali wa firmware katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hutokea katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hali ya hibernation haifanyi kazi ikiwa Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Simamisha BitLocker kwa muda](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia kwenye kumbukumbu (Intel VT-d au AMD-Vi).
- **Unaweza kusafisha funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine na diski ya MBR?** Kabla Omarchy haijabadilisha kwenda systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Kipakiaji gani cha kuwasha?** Endesha `omarchy boot backend`. Ikiwa itasema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako kwenda systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot huhitaji. Hiyo huchukua kuwasha upya mara mbili na haiwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows inaweza kuanguka kutoka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haitoi chochote, uko tayari. Ikiwa itaripoti tatizo, litatue (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeweka Omarchy Secure Boot na umeweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uulize anayesimamia funguo hizo. Kuzisafisha kunaweza kuzuia mfumo mwingine wa uendeshaji kuwaka. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, safisha funguo zote za Secure Boot kama inavyoonyeshwa kwenye jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili tena mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye miundo mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hii. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye bodi za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwaka kiotomatiki. Fanya hivi kabla ya kurejesha BitLocker ikiwa uliisimamisha kwa muda. Mpangilio wa awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha vinavyoshindwa ukaguzi wa saini.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisimamisha BitLocker kwa muda, waka ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kusafisha funguo za Secure Boot

Chagua chaguo linalosafisha funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya miundo, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kulipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode imewashwa. Kwenye miundo yenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini itabaki nyeusi wakati wa kuanza baadaye kwenye eneo-kazi lenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya miundo, **Reset to Setup Mode** haisafishi zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha utakapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isimamishe kwa muda unapoweka Secure Boot. (Kuisimamisha kwa muda kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker lazima [izimwe kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isimamishe kwa muda](#windows-and-bitlocker) kwanza.
2. Washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisimamisha BitLocker kwa muda, waka ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako imejijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa pakiti ya `-dkms` inayotaja na folda yake iliyobaki katika `/var/lib/dkms`, au ibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa huhitaji `linux-omarchy` iwe kernel yako pekee, na isizuiliwe kupata masasisho. |
| TPM 2.0 inakosekana | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Firmware yako huenda imesafisha ufunguo mmoja tu. Ikiwa unaweka na funguo mpya, tumia chaguo linalosafisha funguo **zote** za Secure Boot. |
| Usanidi unaendelea kukuomba usafishe funguo, au UEFI inatoa **Audit Mode** tu | Kwenye firmware ya Dell iliyoathiriwa, safisha funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye firmware ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ uweke **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitisho unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa ikiwa firmware iko katika Audit Mode. Washa Omarchy na ufungue _Mipangilio > Usalama > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa itatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maagizo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu itataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa itataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kuweka upya kiwandani au kurejesha snapshot inakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
