# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Real Work_ katika _Real World_, ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Moja kwa moja, bila wewe kuhitaji kuisanidi chochote:

- **ISO ya sasa ya Omarchy husimba mfumo na faili zako kwa usimbaji fiche.** Inatumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux. Nywila yako ya diski hulinda faili zako ikiwa kompyuta yako imepotea au imeibwa. Usakinishaji wa zamani huenda ulisanidiwa bila usimbaji fiche.
- **Firewall imewashwa.** Trafiki yote inayoingia imezuiwa isipokuwa kidogo ambayo mtandao wa nyumbani unahitaji. Tazama [firewall](#the-firewall).
- **Marekebisho ya usalama hufika haraka.** Arch, usambazaji ambao Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa, kwa hiyo marekebisho ya athari yoyote hupatikana mara tu yanapofungashwa. Endesha `omarchy update` na utakuwa nayo.
- **Programu zako hutoka katika orodha fupi ya vyanzo.** Tazama [mahali programu zako zinapotoka](#where-your-software-comes-from).

Sehemu iliyobaki ya sura hii ni kile unachoweza kubadilisha: nywila zako, wakati mashine inaziomba, jinsi ya kukabidhi mashine kwa mtu mwingine, na Secure Boot. Kwa kuingia kwa alama ya kidole na FIDO2, tazama [uthibitishaji wa vifaa](38-hardware-authentication.md).

## Kubadilisha nywila zako

Usakinishaji uliosimbwa kwa usimbaji fiche una nywila mbili: moja hufungua kiendeshi wakati wa kuwasha, nyingine ni ya kuingia na `sudo`. Usanidi huzifanya ziwe sawa, na _Update > Password_ katika menyu ya Omarchy (`Super + Space`) hubadilisha zote mbili pamoja, kwa hiyo zinabaki sawa. Inaomba nywila ya sasa ya kiendeshi, kisha mpya, hubadilisha ya kiendeshi, na kisha huweka nywila yako ya kuingia ili ilingane.

- Kwenye mashine isiyo na usimbaji fiche wa kiendeshi, hubadilisha nywila yako ya kuingia pekee.
- Ikiwa mabadiliko yamekatizwa, endesha _Update > Password_ tena. Inaomba nywila inayofungua kiendeshi sasa, humaliza mabadiliko, na kuweka nywila yako ya kuingia kuwa hiyo.
- Kubadilisha nywila ya kiendeshi kingine kilichosimbwa kwa usimbaji fiche, endesha `omarchy drive password` katika terminal.

## Sudo isiyohitaji nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kipindi kirefu cha kazi ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huwasha hilo, na hubaki limewashwa, hata baada ya kuwasha upya, hadi utakapozima. Aikoni ya onyo, nyekundu katika mandhari nyingi, hukaa kando ya viashiria vingine katika upau wa juu wakati wote. Ibofye, au endesha amri tena, ili kuzima sudo isiyohitaji nywila. Kutoka terminal, ni `omarchy security passwordless sudo`.

Ikiwa amri inaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu tena: hitilafu haimaanishi sudo isiyohitaji nywila imezimwa.

Kuwa na macho wazi kuhusu hili: ikiwa imewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hilo ndilo lengo lote, na pia ndilo hatari yote.

## Kifunga Diski

Kwenye kompyuta yenye chipu ya usalama ya TPM 2.0, _Setup > Security > Disk Lock_ hufunga diski yako iliyosimbwa kwa usimbaji fiche kwenye kompyuta hii. Bado unaandika nywila ile ile ya diski wakati wa kuanzisha, lakini inafanya kazi tu pamoja na chipu, kwa hiyo mtu anayetoa diski, au kuinakili, hawezi kuifungua kwa nywila pekee. Usakinishaji mpya kwa kawaida huwasha hili yenyewe wakati kompyuta inaiunga mkono, lakini huiacha imezimwa kwenye diski iliyosimbwa kwa usimbaji fiche ambayo umeiandaa mwenyewe.

Kuiwasha hukupa ufunguo wa urejeshaji, isipokuwa diski tayari ina moja. Ihifadhi katika kidhibiti chako cha nywila: hufungua diski ikiwa chipu itawahi kuwekwa upya au kubadilishwa. Chagua Disk Lock tena ili kuizima, jambo ambalo unapaswa kufanya kabla ya kuhamisha diski kwenye kompyuta nyingine au kubadilisha ubao mama. Katika terminal, `omarchy security tpm` hufanya vivyo hivyo.

## Kuingia kusikohitaji nywila

Baadhi ya mashine zinapaswa kuanza bila mtu yeyote pale wa kuandika nywila ya diski: mashine ya mbali, seva ya nyumbani, au moja ambayo umemkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya taswira ya kuwasha, kwa hiyo mashine huwashwa moja kwa moja hadi kwenye eneo-kazi lako. Kuamka kutoka usingizini au kutoka skrini isiyotumika pia huacha kuomba nywila yako, kwa hiyo unaombwa tu wakati umeifunga skrini mwenyewe. Hubaki imewashwa, ikiwa na aikoni ya onyo katika upau wa juu, hadi utakapobofya aikoni hiyo au kuiendesha tena ili kuizima, jambo ambalo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji. (Kwa usakinishaji usiohitaji uangalizi wa mashine kama hizo, tazama [usakinishaji usiohitaji uangalizi](06-unattended-installs.md).)

## Funguo za SSH

Kila kompyuta yenye TPM, chipu ya usalama iliyojengwa ndani ya laptop nyingi tangu 2016, inaweza kuwa na ufunguo wake wa SSH, uliofungwa kwenye chipu hiyo. Hakuna siri inayowahi kunakiliwa kati ya kompyuta zako, na kupoteza laptop kunamaanisha kuondoa ufunguo mmoja. Endesha `omarchy security ssh key` ili kuona ufunguo wa umma wa kompyuta hii. Mara ya kwanza, huunda moja.

Ufunguo hufanya kazi bila kaulisiri au kidokezo, na faili yake haina maana kwenye mashine yoyote nyingine, kwa hiyo haiwezi kunakiliwa na kutumika kwingine. Programu inayoendeshwa kama wewe kwenye kompyuta hii bado inaweza kuutumia ikiwa inaendeshwa. Funguo za TPM ni ECDSA, si Ed25519, ambazo GitHub na OpenSSH zote huzikubali.

Kompyuta isiyo na TPM, kama vile Apple Silicon Mac, haipati ufunguo kutoka Omarchy. Leta wako mwenyewe, ukiwa na kaulisiri.

Kutumia ufunguo kati ya kompyuta zako, ingia kwa `gh auth login` ili kuonyesha Publish na Revoke katika menyu ya SSH.

1. Chagua _Setup > Security > SSH > Publish Key to GitHub_ kwenye kila kompyuta, au endesha `omarchy security ssh publish`. Huunda ufunguo ikiwa hakuna bado, huunakili, na kufungua ukurasa wa GitHub wa kuuonggeza. Uipe kichwa cha jina la kompyuta, ili uweze kuzitofautisha. Hilo pia ndilo linalokuruhusu `git push` kupitia SSH.
2. Kwenye kompyuta unayotaka kuingia, chagua _Setup > Security > SSH > Allow Logins_ na uchague kuchukua funguo zako kutoka GitHub.
3. Unapoongeza au kustaafisha kompyuta, chagua _Setup > Security > SSH > Sync Keys from GitHub_ (au endesha `omarchy security ssh sync`) kwenye zile unazoingia. Huongeza funguo zilizochapishwa tangu wakati huo na kuondoa zile ulizofuta kutoka GitHub. Funguo ulizoongeza kwa mkono huachwa kama zilivyo. Kila akaunti imefungwa kwenye kitambulisho chake cha akaunti ya GitHub, kwa hiyo ikiwa mtu mwingine atawahi kuchukua jina lako la mtumiaji, ulandanishaji hukataa badala ya kuruhusu funguo zao ziingie. Baada ya kubadilisha jina la akaunti yako mwenyewe, landanisha jina jipya.

Kustaafisha kompyuta, au kuzima moja uliyopoteza, chagua _Setup > Security > SSH > Revoke Key on GitHub_ (au endesha `omarchy security ssh revoke`). Hufungua ukurasa wa GitHub wa funguo zako na kuonyesha alama ya kidole ya kompyuta hii, ili uweze kufuta iliyo sahihi, kisha landanisha kama katika hatua ya 3. Ukifuta ufunguo wa mwisho kwenye akaunti yako ya GitHub, ulandanishaji hukataa badala ya kukufungia nje, kwa hiyo ondoa mstari wake wa `github:` kutoka `~/.ssh/authorized_keys` kwa mkono.

Ikiwa kila ufunguo kwenye akaunti iliyolandanishwa tayari una vizuizi vya ndani vya SSH, ulandanishaji hurekodi kitambulisho chake cha akaunti ya GitHub katika maoni ya `# omarchy-ssh-sync` katika `~/.ssh/authorized_keys`. Ondoa maoni hayo ili kuacha kulandanisha huku ukiweka funguo zako zilizozuiwa.

GitHub huondoa funguo ambazo hazijatumiwa nayo kwa mwaka mmoja. Kompyuta ambayo huingia tu kwenye kompyuta zako nyingine itaanguka kwa njia hiyo, na ulandanishaji unaofuata huondoa ufikiaji wake.

## Wakala wa SSH

Kwenye kompyuta yenye TPM, Omarchy huendesha wakala wa SSH moja kwa moja: wakala wa TPM, ambaye hushikilia ufunguo wa kompyuta hii. Funguo nyingine unazoongeza kwa `ssh-add` huenda kwa wakala wa OpenSSH wenyewe nyuma yake, kwa hiyo wakala mmoja hutumikia zote mbili, na unaandika kaulisiri ya ufunguo mara moja kwa kila kuingia.

Ikiwa ulisanidi wakala wa zamani wa gcr hapo awali, Omarchy aliiacha kama ilivyo. Chagua _Setup > Security > SSH > Switch to TPM_ ili kuhama, kisha toka na uingie tena. Huunda ufunguo wa kompyuta hii, na ikiwa `~/.ssh/config` hutuma ssh kwa gcr, huelekeza mstari huo kwa wakala wa TPM na kuweka faili ya zamani kama `~/.ssh/config.bak`. Endesha `ssh-add path/to/private-key` baada ya kila kuingia ili kufungua ufunguo ambao gcr alikuwa akiufungua kutoka kwenye mkusanyiko wako wa funguo.

Ikiwa unatumia 1Password kwa SSH, mstari wake wa `IdentityAgent` katika `~/.ssh/config` hutuma ssh kupita ufunguo wa kompyuta hii, na `omarchy security ssh key` husema hivyo. Ondoa mstari huo ili kutumia ufunguo wa TPM, au weka zote mbili: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` huonyesha jinsi ya kuruhusu wakala wa TPM kufikia funguo za 1Password pia.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa chache:

| Inachoruhusiwa kuingia | Kwa nini |
| --- | --- |
| Port 53317 | Kushiriki faili kwa [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana. Pia hutangaza jina la kompyuta yako hapo. |
| Ping, DHCP, na ugunduzi wa UPnP | Vibali vya kawaida vya UFW, ikiwa ni pamoja na kupata anwani kutoka kwa ruta yako |
| Maswali ya DNS kutoka kwa vyombo vya Docker | Hupokelewa tu kwenye anwani ya daraja la Docker (172.17.0.1), kisuluhishi cha kompyuta yenyewe, kutoka kwa masafa ya anwani za faragha ambayo Docker huwapa vyombo vyake |

Mambo mengine mawili yamefungwa ambayo huenda ulitarajia yawe wazi:

- **SSH imezimwa** hadi utakapoiwasha kupitia _Setup > Security > SSH > Allow Logins_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nywila, na ndipo tu hufungua port 22 (imepunguzwa kiwango dhidi ya mashambulizi ya nguvu ghafi). _Stop Logins_ katika menyu ile ile huizima tena.
- **Docker haiwezi kufungua milango kwa ulimwengu kwa bahati mbaya.** Omarchy hutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia vyombo vyako visifichuliwe.

## Mahali programu zako zinapotoka

Kwa chaguo-msingi, Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Vifurushi vya Omarchy. Visakinishi vilivyojengwa ndani vya kivinjari na kihariri pia hutumia hazina hizi. Bado unaweza kusakinisha programu kutoka AUR kwa kutumia _Install > AUR_.

Miundombinu ya usambazaji ya Omarchy (ISO, vifurushi vya Omarchy, kioo cha Arch) imepangishwa kwenye CDN ya Cloudflare, nyuma ya ulinzi wake wa DDoS, ambayo huifanya ipatikane. Kila kitu kimetiwa saini, tazama [funguo za kutia saini](#signing-keys).

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, sio lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa kiendeshi ikiwa umeombwa, na uwashe upya.

Hilo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na kufuta utambulisho wa mashine: miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachorudi ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nywila, ambayo pia hufungua kiendeshi ikiwa kimesimbwa kwa usimbaji fiche.

Mambo matatu ya kujua kwanza:

- Inafanya kazi kwa kurejesha [snapshot](48-system-snapshots.md) ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy.
- Uwekaji upya wa kiwandani si ufutaji salama. Kwenye kiendeshi kisichosimbwa kwa usimbaji fiche hufuta faili zako, na kwenye kilichosimbwa hubadilisha nywila bila kusimba upya kwa usimbaji fiche kile kilichokuwepo. Ikiwa data ilikuwa nyeti, tumia utaratibu wa ufutaji salama wa mtengenezaji wa kiendeshi kabla ya kusakinisha upya na kukabidhi mashine.
- Ikiwa uliwasha Secure Boot, [izime](#turn-off-secure-boot) kabla ya kuweka upya. Mashine iliyohamishiwa kwenye systemd-boot kwa Secure Boot hurudi kwenye kipakiaji chake cha awali cha kuwasha, kwa hiyo mmiliki wake anayefuata huisanidi Secure Boot kutoka mwanzo.

## Funguo za Kutia Saini

Kila ISO na kifurushi cha Omarchy kimetiwa saini, kwa hiyo unaweza kuangalia kwamba kile ulichopakua ndicho Omarchy ilichochapisha. Ufunguo wa umma wa saini zote za ISO na vifurushi vya hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([hakiki katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` pia kinauwa nao, na ndicho jinsi mabadiliko yoyote ya baadaye ya ufunguo yanavyofikia mashine yako.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, au `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO za toleo la China huanza na `omarchy-cn` badala yake, kama `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot huifanya kompyuta yako kuangalia kwamba kipakiaji cha kuwasha (programu ndogo inayoanzisha Omarchy) na kernel zimetiwa saini kabla ya kuzianzisha, kwa hiyo hakuna kilichochezewa kinachoweza kupakia wakati wa kuwasha. Huhitaji kwa matumizi ya kila siku, lakini baadhi ya michezo hufanya hivyo, kama [Fortnite](23-gaming.md#fortnite).

Inafanya kazi kwenye PC nyingi za Intel na AMD, na kwenye mashine za UEFI ARM64 zenye TPM 2.0, ARM SMMU, na kernel ya ARM64 iliyotiwa saini (`linux-omarchy-efi-signed`, kama vile laptop zinazoungwa mkono za Snapdragon). Haipatikani kwenye Mac, Raspberry Pi, Steam Deck, au mashine za ARM zisizo na TPM 2.0 au usimamizi wa funguo za UEFI Secure Boot.

Njia rahisi zaidi ya kuisanidi ni _Setup > Security > Secure Boot_ katika menyu ya Omarchy (`Super + Space`), ambayo hukuongoza katika usanidi na kufunguka tena baada ya kila kuwasha upya. Ikiwa kipengee hicho cha menyu hakipo, Secure Boot haipatikani kwenye usakinishaji huu. Hatua zilizo hapa chini ni jambo lile lile lililofanywa kwa mkono. Kwenye bao za MSI, pia angalia uwekaji awali wa programu dhibiti katika hatua ya 4 ya [Washa Secure Boot](#turn-on-secure-boot).

Hatua kadhaa hufanyika katika mipangilio yako ya UEFI, skrini ya usanidi wa programu dhibiti ambayo zamani iliitwa BIOS. `systemctl reboot --firmware-setup` huwasha upya moja kwa moja ndani yake.

### Kabla ya kuanza

Jua unachoacha:

- Hali ya kulala kwa muda mrefu haifanyi kazi wakati Secure Boot imewashwa.
- Baadhi ya snapshot za zamani haziwezi kurejeshwa.

Kisha angalia kila moja ya haya:

- **Windows yenye BitLocker?** [Sitisha BitLocker](#windows-and-bitlocker) kabla ya kubadilisha chochote katika mipangilio yako ya UEFI.
- **Imesasishwa?** Endesha `omarchy update` na uwashe upya ikiwa inakuomba.
- **TPM 2.0 na IOMMU zimewashwa?** Katika mipangilio yako ya UEFI, washa **TPM 2.0**, chipu ya usalama katika kompyuta yako (mara nyingi huitwa Intel PTT au AMD fTPM), na **IOMMU**, ambayo huzuia kile vifaa vinaweza kufikia katika kumbukumbu (Intel VT-d au AMD-Vi).
- **Je, unaweza kufuta funguo za Secure Boot?** Mipangilio yako ya UEFI lazima ikuruhusu. Baadhi ya laptop, kama Razer Blades nyingi, haziruhusu, na haziwezi kutumia Secure Boot bado.
- **Bado uko kwenye Limine yenye diski ya MBR?** Kabla Omarchy haijabadilisha kwenda systemd-boot kwa Secure Boot, diski inayoshikilia kizigeu chako cha mfumo wa EFI lazima itumie GPT. Ubadilishaji husimama kabla ya kufanya mabadiliko ikiwa inapata MBR (`dos`).
- **Kipakiaji gani cha kuwasha?** Endesha `omarchy boot backend`. Ikisema `limine`, lazima utumie menyu badala ya hatua zilizo hapa chini, kwa sababu kwanza huhamisha kompyuta yako hadi systemd-boot, kipakiaji cha kuwasha ambacho Secure Boot inahitaji. Hilo huchukua kuwasha upya mara mbili na haliwezi kutenduliwa. Uhamishaji hufuta snapshot zako za zamani, na Windows huenda ikaanguka kutoka kwenye menyu ya kuwasha, kwa hiyo hakikisha menyu ya kuwasha ya kompyuta yako yenyewe inaweza kuanzisha Windows kabla ya kuanza.

### Washa Secure Boot

1. Angalia kama kompyuta yako iko tayari.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ikichapisha chochote, uko tayari. Ikiripoti tatizo, lirekebishe (tazama [Utatuzi wa matatizo](#troubleshooting)) na uendeshe ukaguzi tena.

2. Ikiwa tayari umeisanidi Omarchy Secure Boot na kuweka funguo zake, au unasimamia funguo zako kwa `sbctl`, ruka hadi hatua ya 3. Ikiwa unategemea funguo nyingine maalum za Secure Boot, simama hapa na uwasiliane na yeyote anayesimamia funguo hizo. Kuzibadilisha kunaweza kuzuia mfumo mwingine wa uendeshaji kuwashwa. Vinginevyo, washa upya ndani ya mipangilio yako ya UEFI kwa `systemctl reboot --firmware-setup` na ufuate hatua za programu dhibiti yako hapa chini ili kuingia katika Setup Mode. Hifadhi mabadiliko yako ya mwisho na uwashe Omarchy.

3. Ukiwa umerudi katika Omarchy, sajili funguo za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kwenye Snapdragon X2 HP OmniBook Ultra 14, washa upya moja kwa moja ndani ya mipangilio ya UEFI kwa `systemctl reboot --firmware-setup` na uweke **Secure Boot** kuwa **Enabled** kabla ya kuwasha Omarchy. Kwenye kuwasha kwa kwanza mara tu baada ya **Clear All Secure Boot Keys**, programu dhibiti ya HP inaweza kufuta funguo mpya zilizosajiliwa mara moja (hata wakati wa kuingia UEFI moja kwa moja); ikiwa UEFI bado inaonyesha **Platform Key: Not Enrolled**, toka bila kuhifadhi, sajili tena mara moja zaidi, kisha washa **Secure Boot** katika UEFI. Kwenye modeli nyingine, washa upya kwa kawaida.

4. Kompyuta nyingi huwasha Secure Boot zenyewe baada ya hili. Ikiwa yako haiwashi, iwasha katika mipangilio yako ya UEFI. Kwenye bao za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**.

   Kwenye bao za MSI, ikiwa mipangilio yako ya UEFI ina chaguo la **Secure Boot Preset**, hakikisha imewekwa kuwa **Maximum Security**, hata ikiwa Secure Boot iliwashwa kiotomatiki. Fanya hili kabla ya kuendeleza BitLocker ikiwa uliisitisha. Uwekaji awali wa **Hardware/OS Compatibility** unaweza kuruhusu vipengele vya kuwasha ambavyo vinashindwa ukaguzi wa saini.

5. Angalia kwamba inafanya kazi. Kila mstari unapaswa kusema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ikiwa ulisitisha BitLocker, washa ndani ya Windows na [uiwashe tena](#windows-and-bitlocker).

### Kufuta funguo za Secure Boot

Tumia hatua za programu dhibiti yako kuingia katika Setup Mode. Kwenye chapa nyingine, chagua chaguo linalofuta funguo **zote** za Secure Boot. Chagua **Restore Factory Keys** tu wakati hatua hizo zinahitaji hivyo. Epuka **Reset All Keys** na **Reset BIOS Defaults**. Majina ya menyu hutofautiana kati ya modeli, kwa hiyo angalia mwongozo wa kompyuta yako ikiwa huwezi kupata chaguo.

| Chapa | Mahali pa kuipata |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: washa **Custom Mode**, kisha **Delete All Keys**. Acha Custom Mode ikiwa imewashwa. Kwenye modeli zenye menyu ya _Security_ ya InsydeH2O (kama vile XPS 13 DX13260), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ washa **Custom Mode** na uweke **Delete all Keys** kuwa **YES**; kubali msimbo wowote wa uthibitishaji unaoonyeshwa wakati wa kuwasha upya. Tazama [Utatuzi wa matatizo](#troubleshooting). Ikiwa skrini inabaki nyeusi wakati wa kuanzisha baadaye kwenye eneo-kazi lenye kadi ya michoro, chomeka kifuatiliaji kwenye ubao mama badala yake. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kwenye baadhi ya modeli, **Reset to Setup Mode** haifuti zote. |
| **ASUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, zima **Provision Factory Default Keys**, kisha _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Reset to Setup Mode_. Jibu hapana ikiwa inatoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: weka **Secure Boot Mode** kuwa **Custom**, kisha _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (au _Boot Options_ kwenye OmniBook): **Clear All Secure Boot Keys**, kisha thibitisha unapowasha upya. |
| **Framework** | _Security > Secure Boot > PK Options_: futa **Platform Key (PK)** pekee. Acha **Enforce Secure Boot** kama ilivyo wakati wa kufuta PK. Epuka **Erase all Secure Boot Settings**, ambayo inaweza kuficha hali ya Secure Boot kutoka Linux kwenye programu dhibiti iliyoathiriwa. Ikiwa tayari ulifuta funguo, zima **Enforce Secure Boot**, chagua **Restore Secure Boot to Factory Settings**, kisha hifadhi na uwashe Omarchy mara moja. Rudi kwenye programu dhibiti ili kufuta PK na uache **Enforce Secure Boot** ikiwa imezimwa hadi Omarchy isajili funguo zake. Baada ya kusajili na kuwasha upya, washa **Enforce Secure Boot** tena katika UEFI ikiwa Secure Boot inabaki imezimwa. |

### Windows na BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na inaweza kudai ufunguo wake wa urejeshaji wakati usanidi wa kuwasha unabadilika. Kwa hiyo ikiwa pia unatumia Windows yenye BitLocker, isitishe wakati unaweka Secure Boot. (Kusitisha kunatosha hapa. Kusakinisha Omarchy kando ya Windows ni tofauti: kwa hilo, BitLocker inapaswa [kuzimwa kabisa](04-dual-boot-install.md#bitlocker).)

Kwanza, hifadhi ufunguo wako wa urejeshaji wa tarakimu 48 mahali pengine si kwenye kompyuta hii. Kisha, kabla ya kubadilisha mipangilio yoyote ya UEFI, fungua terminal kama msimamizi katika Windows na uendesha:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ukiwa tayari kuwasha BitLocker tena, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako yenyewe na uendesha hii katika terminal ya msimamizi.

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
| Ukaguzi unataja moduli za DKMS | Moduli za DKMS ni viendeshi ambavyo kompyuta yako imejijengea yenyewe, na Secure Boot haiwezi kuzipakia. Ondoa kifurushi cha `-dkms` inachokitaja na folda yake iliyobaki katika `/var/lib/dkms`, au kibadilishe na toleo lililotiwa saini la Omarchy, kama vile `linux-omarchy-nvidia-open` kwa `nvidia-open-dkms`. Kwa vidhibiti vya Xbox, endesha `omarchy install gaming xbox-controllers`. Viendeshi vilivyotiwa saini vinahitaji `linux-omarchy` kuwa kernel yako pekee, na isiyozuiwa kupata masasisho. |
| TPM 2.0 haipo | Washa **TPM 2.0** (Intel PTT au AMD fTPM) katika mipangilio yako ya UEFI. Ikiwa kuna mpangilio wa benki ya PCR, chagua **SHA-256**. |
| IOMMU haipatikani | Washa **Intel VT-d** au **AMD-Vi** katika mipangilio yako ya UEFI. |
| `iommu.passthrough=0 missing or overridden` | Endesha `sudo omarchy boot rebuild` na uwashe upya. |
| Hitilafu ya ufunguo wa `immutable` wakati wa usajili | Ufunguo uliopo wa programu dhibiti huenda unazuia usajili. Ikiwa unaweka funguo mpya, fuata [maelekezo ya programu dhibiti yako](#clearing-secure-boot-keys) ili kuingia katika Setup Mode. |
| Usanidi unaendelea kukuomba kufuta funguo, au UEFI inatoa **Audit Mode** pekee | Kwenye programu dhibiti ya Dell iliyoathiriwa, futa funguo zote za Secure Boot na uchague **Audit Mode** katika UEFI. Kwenye programu dhibiti ya XPS 13 DX13260 InsydeH2O (kichupo cha _Security_), weka **Secure Boot** kuwa **Enabled**, **Select Secure Mode** kuwa **Audit Mode**, kisha chini ya _Expert Key Management_ weka **Custom Mode** kuwa **Enabled** na **Delete all Keys** kuwa **YES**, na ukubali msimbo wa uthibitishaji unaoonyeshwa wakati wa kuwasha upya. Utekelezaji wa Secure Boot hubaki umezimwa wakati programu dhibiti iko katika Audit Mode. Washa Omarchy na ufungue _Setup > Security > Secure Boot_. Chagua **Re-enroll Secure Boot keys** ikiwa inatolewa, kisha thibitisha **Enable Secure Boot now?** na ufuate maelekezo ya kuwasha upya ya mchawi. |
| `SecureBoot=0` baada ya kuwasha upya | Washa **Secure Boot** katika mipangilio yako ya UEFI. Kwenye bao za ASUS, pia weka **OS Type** kuwa **Windows UEFI Mode**. |
| Hitilafu ya `extra signature` | Zana nyingine, kama vile `sbctl sign`, imetia saini tena faili za kuwasha za Omarchy. Endesha `sudo omarchy boot secure status` na utumie `sudo sbctl remove-file <path>` kwa kila njia iliyoorodheshwa kwenye mstari wa `sbctl tracking`. Ikiwa hitilafu inataja kernel, isakinishe upya kwa `sudo pacman -S linux-omarchy`. Ikiwa inataja kipakiaji, endesha `sudo pacman -S systemd-boot-omarchy-signed`. Kisha endesha `sudo omarchy boot rebuild`. Usitumie `sbctl sign` kwenye faili za Omarchy. |
| Uwekaji upya wa kiwandani au urejeshaji wa snapshot unakataa kuendeshwa | [Zima Secure Boot](#turn-off-secure-boot) kwanza. |
