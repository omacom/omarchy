# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Mara moja, bila chochote unachohitaji kusanidi:

- **ISO ya sasa ya Omarchy inasimbisha mfumo wako na faili zako kwa njia fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nenosiri lako la diski hulinda faili zako ikiwa kompyuta yako itapotea au kuibiwa. Usakinishaji wa zamani huenda ulisanidiwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, hivyo marekebisho ya udhaifu wowote yanapatikana mara tu yanapofungashwa. Endesha `omarchy update` na unayo.
- **Programu yako hutoka kwenye orodha fupi ya vyanzo.** Tazama [programu yako inatoka wapi](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: manenosiri yako, ni lini mashine inayaomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa maunzi](38-hardware-authentication.md).

## Kubadilisha manenosiri yako

Usakinishaji uliosimbishwa kwa njia fiche una manenosiri mawili: moja hufungua kiendeshi wakati wa kuwasha, jingine ni la kuingia na `sudo`. Usanidi huwayafanya yafanane, na _Sasisha > Nenosiri_ katika menyu ya Omarchy (`Super + Space`) hubadilisha yote mawili pamoja, hivyo hubaki yakifanana. Inaomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi, na kisha huweka nenosiri lako la kuingia lifanane nalo.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nenosiri lako la kuingia pekee.
- Ikiwa mabadiliko yataingiliwa, endesha _Sasisha > Nenosiri_ tena. Inaomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na kuweka nenosiri lako la kuingia kuwa hilo.
- Ili kubadilisha nenosiri la kiendeshi kingine kilichosimbishwa kwa njia fiche, endesha `omarchy drive password` katika terminal.

## Sudo bila nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kipindi kirefu cha kazi ya mfumo kwa ajili yako. _Sanidi > Usalama > Sudo Bila Nenosiri_ huuliza ni kwa muda gani wa kuruhusu ufikiaji: **Dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Aikoni nyekundu ya onyo huonekana kando ya viashiria vingine katika upau wa juu wakati ufikiaji unaendelea. Bofya au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy security passwordless sudo 30`, au tumia `omarchy security passwordless sudo permanent`.

Ufikiaji wa muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuendelea kutoka kusimamishwa kulikopita tarehe ya mwisho. Kuanzisha upya kompyuta humaliza mapema. Ufikiaji wa kudumu hubaki baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Sasisho la Omarchy linaweza kumaliza ufikiaji wa muda mapema. Na ikiwa amri itaripoti hitilafu ya idhini au usafishaji, itatue kabla ya kujaribu tena: hitilafu haimaanishi ufikiaji bila nenosiri umezimwa.

Kuwa na macho wazi kuhusu hili: wakati umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hilo ndilo lengo lote, na pia ndiyo hatari yote.

## Kuingia bila nenosiri

Baadhi ya mashine zinapaswa kuanza bila mtu yeyote wa kuchapa nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja ambayo umemkabidhi wakala. _Sanidi > Usalama > Kuingia Bila Nenosiri_ huweka ufunguo unaofungua diski kwenye picha ya kuwasha, hivyo mashine huwasha moja kwa moja hadi kwenye desktop yako, kwa **Kuwasha kunakofuata**, **Kuwasha 3 kunakofuata**, au **Daima**. Kuamka kutoka usingizini huacha pia kuomba nenosiri lako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Wakati imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashi tu kwa muda unaoihitaji. (Kwa usakinishaji usiohitaji uangalizi wa mashine kama hizo, tazama [usakinishaji usiohitaji uangalizi](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake mwenyewe wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda mmoja.

Ufunguo hufanya kazi bila kaulisiri au kidokezo, na faili yake haina maana kwenye mashine nyingine yoyote, hivyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia wakati inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote huzikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, wenye kaulisiri.

Ili kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Chapisha na Batilisha katika menyu ya SSH.

1. Chagua _Sanidi > Usalama > SSH > Chapisha Ufunguo wa SSH kwenye GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na kufungua ukurasa wa GitHub wa kuuongeza. Upe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hilo pia ndilo linalokuwezesha `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Sanidi > Usalama > SSH > Ruhusu Kuingia kwa SSH_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Sanidi > Usalama > SSH > Sawazisha Funguo za SSH kutoka GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na kuondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa. Kila akaunti imefungwa kwenye kitambulisho chake cha akaunti ya GitHub, hivyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, usawazishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, sawazisha jina jipya.

Ili kustaafisha kompyuta, au kukata moja uliyopoteza, chagua _Sanidi > Usalama > SSH > Batilisha Ufunguo wa SSH kwenye GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na kuonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha sawazisha kama katika hatua ya 3. Ikiwa utafuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, usawazishaji hukataa badala ya kukufungia nje, hivyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyosawazishwa tayari una vizuizi vya ndani vya SSH, usawazishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kusawazisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako zingine itaanguka kwa njia hiyo, na usawazishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH mara moja: wakala wa TPM, ambaye hushikilia ufunguo wa kompyuta hii. Funguo zingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH mwenyewe nyuma yake, hivyo wakala mmoja huhudumia zote mbili, na unachapa kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa ulisanidi wakala wa zamani wa gcr hapo awali, Omarchy iliiacha. Chagua _Sanidi > Usalama > SSH > Hamisha SSH hadi TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na kuweka faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr ilikuwa ikiufungua kutoka kwenye mkusanyiko wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kumruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inayoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huwezesha printa na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako huko. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa router yako |
| Maswali ya DNS kutoka kwenye kontena za Docker | Hukubaliwa tu kwenye anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwenye masafa ya anwani za faragha ambayo Docker huipa kontena zake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi uiwashe kupitia _Sanidi > Usalama > SSH > Ruhusu Kuingia kwa SSH_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na hapo tu ndipo hufungua port 22 (yenye kikomo cha kiwango dhidi ya majaribio ya nguvu). _Sitisha Kuingia kwa SSH_ katika menyu hiyo hiyo huizima tena.
- **Docker haiwezi kufungua port kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisionekane hadharani.

## Programu yako inatoka wapi

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake mwenyewe ya Vifurushi ya Omarchy. Unaweza kusakinisha programu kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo. Usakinishaji chache tu wa hiari, kama vile vivinjari vya watu wengine, huvuta kutoka AUR.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambayo huifanya ipatikane. Kila kitu kimesainiwa, tazama [funguo za kusaini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, huna budi kuisakinisha upya. Endesha _Ondoa > Rudisha Hali ya Kiwandani_ katika menyu ya Omarchy, chapa `reset` ili kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ikiwa utaombwa, na uwashe upya.

Hilo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na kufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimesimbishwa kwa njia fiche.

Mambo matatu ya kujua kwanza:

- Hufanya kazi kwa kurejesha [picha ya mfumo](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Kurudisha hali ya kiwandani si ufutaji salama. Kwenye kiendeshi kisichosimbishwa kwa njia fiche hufuta faili zako, na kwenye kilichosimbishwa hubadilisha nenosiri bila kusimbisha upya kile kilichokuwapo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kurudisha. Mashine iliyohamishwa hadi systemd-boot kwa Secure Boot hurudi kwenye bootloader yake ya awali, hivyo mmiliki wake anayefuata husanidi Secure Boot tangu mwanzo.

## Funguo za Kusaini

Kila ISO na kifurushi cha Omarchy kimesainiwa, hivyo unaweza kuangalia kwamba ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa sahihi zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kinao pia, na ndiyo jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofika kwenye mashine yako.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako iangalie kwamba bootloader (programu ndogo inayoanzisha Omarchy) na kernel zimesainiwa kabla ya kuzianzisha, hivyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama [Fortnite](23-gaming.md#fortnite).

Inafanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyosainiwa (`linux-omarchy-efi-signed`, kama vile laptop zinazotumika za Snapdragon). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot. ZBook inahitaji suluhisho la usingizi linalokinzana na Secure Boot.

Njia rahisi zaidi ya kuisanidi ni _Sanidi > Usalama > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukupitisha katika yote yaliyo hapa chini na hujifungua tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni kitu hicho hicho kinachofanywa kwa mkono.

Hatua kadhaa hutokea katika mipangilio yako ya UEFI, skrini ya usanidi wa firmware ambayo ilikuwa ikiitwa BIOS. `systemctl reboot --firmware-setup` huanzisha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hibernation haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya picha za mfumo za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Simamisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa itakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Je, unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine yenye diski ya MBR?** Kabla Omarchy haijabadilisha hadi systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa itapata MBR (`dos`).
- **Bootloader gani?** Endesha `omarchy boot backend`. Ikiwa itasema `limine`, unapaswa kutumia menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, bootloader ambayo Secure Boot inahitaji. Hilo huchukua kuwasha upya mara mbili na haliwezi kutenduliwa. Uhamishaji hufuta picha zako za mfumo za zamani, na Windows inaweza kuanguka kutoka kwenye menyu ya kuwasha, hivyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikiwa haichapishi chochote, uko tayari. Ikiwa itaripoti tatizo, lirekebishe (tazama [Utatuzi wa Matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umesanidi Omarchy Secure Boot na kuweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo zingine maalum za Secure Boot, simama hapa na wasiliana na yeyote anayesimamia funguo hizo. Kuzifuta kunaweza kuzuia mfumo mwingine wa uendeshaji kuwasha. Vinginevyo, washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup`, futa funguo zote za Secure Boot kama inavyoonyeshwa katika jedwali lililo hapa chini, kisha hifadhi na utoke.

3. Ukiwa umerudi Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja hadi kwenye mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, firmware ya HP inaweza kufuta funguo zilizosajiliwa upya mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye mifano mingine, washa upya kama kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haifanyi hivyo, iwashi katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisimamisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Chagua chaguo linalofuta funguo **zote**. Usichague **Restore Factory Keys**, **Reset All Keys**, au **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya mifano, hivyo angalia mwongozo wa kompyuta yako ikiwa huwezi kuipata.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Ikiwa skrini hubaki nyeusi wakati wa kuanzisha baadaye kwenye desktop yenye kadi ya michoro, chomeka monitor kwenye motherboard badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya mifano, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa itatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Acha **Enforce Secure Boot** ikiwa imewashwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa kurejesha wakati usanidi wa kuwasha unabadilika. Hivyo ikiwa pia unatumia Windows yenye BitLocker, isimamishe wakati unasanidi Secure Boot. (Kusimamisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker inapaswa [kuzimwa kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa kurejesha wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendeshe:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Unapokuwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendeshe hii katika terminal ya msimamizi.

```powershell
manage-bde -protectors -enable C:
```

### Zima Secure Boot

1. Ikiwa unatumia Windows yenye BitLocker, [isimamishe](#windows-and-bitlocker) kwanza.
2. Washa upya hadi kwenye mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Disabled**.
3. Ukiwa umerudi Omarchy, endesha:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ikiwa ulisimamisha BitLocker, washa hadi Windows na [uiwashe tena](#windows-and-bitlocker).

### Utatuzi wa Matatizo

| Tatizo | Marekebisho |
|---|---|
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako ilijijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililosainiwa la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyosainiwa vinahitaji `linux-omarchy` kuwa kernel yako pekee, na isiyozuiwa kusasishwa. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Firmware yako huenda ilifuta ufunguo mmoja tu. Ikiwa unasanidi kwa funguo mpya, tumia chaguo linalofuta funguo **zote** za Secure Boot. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bodi za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imesaini upya faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Kurudisha hali ya kiwandani au kurejesha picha ya mfumo kunakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
