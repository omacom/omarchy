# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii imekusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Real Work_ katika _Real World_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Kwa hiyo hivi ndivyo tunavyofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda data yako kimwili. Kompyuta yako ikipotea au kuibiwa, data imesimbwa kwa fiche kikamilifu kwa kutumia LUKS (Linux Unified Key Setup) ya kawaida.
2. *Firewall imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: port 53317 kwa [LocalSend](https://localsend.org/); maswali ya DNS kwenda kwenye kisuluhishi cha kompyuta yenyewe katika anwani ya Docker bridge (172.17.0.1), inayokubaliwa kutoka katika masafa ya anwani za faragha ambayo Docker huwapa containers zake; na multicast DNS (port 5353), ambayo huruhusu printers na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hizo, firewall huhifadhi ruhusa za kawaida za UFW kwa ping, kupata anwani kutoka kwa router yako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi uiwashie kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nenosiri, na ndipo tu hufungua port 22 (imepunguzwa kasi dhidi ya brute force). Hata tunafunga ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia containers zako zisionyeshwe kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi karibuni kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni rolling distribution. Hii inamaanisha kuwa udhaifu wowote wa kiusalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi karibuni na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hutunza vifurushi na mirror yake yenyewe*: Omarchy hutegemea tu vifurushi kutoka katika repositories za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji chache tu wa hiari, kama browsers za wahusika wengine, ndizo huchota kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, mirror ya Arch — inalindwa nyuma ya ngao kubwa ya DDoS ya Cloudflare na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora sana.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliosimbwa kwa fiche: ile inayofungua drive wakati wa kuwasha, na ile unayotumia kuingia na `sudo`. Setup huzifanya ziwe sawa. _Update > Password_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, ili ziendelee kuwa sawa: huomba nenosiri la sasa la drive, kisha jipya, hubadilisha la drive kisha huweka nenosiri lako la kuingia lifanane nalo. Bila usimbaji fiche wa drive hubadilisha nenosiri lako la kuingia tu. Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena: huomba nenosiri linalofungua drive sasa, humalizia mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo. Kubadilisha nenosiri la drive nyingine iliyosimbwa kwa fiche, endesha `omarchy-drive-password` katika terminal.

## Kupitisha mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa drive ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, host keys, na yote. Kinachorudi ni setup wizard kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua drive ikiwa imesimbwa kwa fiche.

Inafanya kazi kwa kurejesha baseline snapshot ambayo installer huichukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka Omarchy ISO. Na kwenye drive iliyosakinishwa bila usimbaji fiche, kama installers za zamani zilivyuruhusu, reset ni ufutaji badala ya secure erase, kwa hiyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## Sudo isiyohitaji nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati AI agent inakufanyia kipindi kirefu cha kazi ya mfumo. _Setup > Security > Passwordless Sudo_ huuliza ni kwa muda gani wa kuruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya menu bar wakati ufikiaji unaendelea. Bofya hiyo au endesha amri tena kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au tumia `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda humalizika kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuendelea kutoka suspend iliyovuka tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu huendelea baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruhusa yoyote ya muda kabla ya usaidizi wake wa kuisha muda kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, itatue kabla ya kujaribu kuwasha ruhusa nyingine; hitilafu haimaanishi kuwa ufikiaji usiohitaji nenosiri hauko hai.

Kuwa macho wazi kuhusu hili: ukiwa umewashwa, kitu chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo sababu nzima, na hiyo pia ndiyo hatari nzima.

## Kuingia bila nenosiri

Mashine fulani hulazimika kuanza bila mtu yeyote pale wa kuandika nenosiri la diski: mashine ya mbali, home server, au moja uliyokabidhi kwa agent. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya boot image, ili mashine iwake moja kwa moja hadi desktop yako, kwa **Kuwasha kunakofuata**, **Miwasho 3 inayofuata**, au **Daima**. Kuamka kutoka usingizini huacha pia kuomba nenosiri lako. Iendeshe tena kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ukiwa umewashwa, usimbaji fiche hauilindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashe tu kwa muda unaoihitaji.

## Secure Boot

Omarchy hutoa UEFI Secure Boot ya kuchagua kwenye x86_64 yenye bootloaders na kernels zilizosainiwa na Omarchy. Hutengenezi, huhifadhi, wala hubadilishi kernel signing keys kwenye mashine yako: Omarchy husaini bootloader na kernel kati, na `omarchy-boot-secure` huandikisha Root CA ya umma ya Omarchy pamoja na funguo za Microsoft.

Kabla ya kuwasha Secure Boot, hakikisha mashine yako inakidhi mahitaji haya:

- **x86_64 UEFI firmware** yenye **TPM 2.0** na **hardware IOMMU** (Intel VT-d au AMD-Vi) iliyowashwa katika mipangilio ya UEFI. BIOS/legacy boot, Intel na T2 Macs, Steam Deck, HP ZBook Ultra G3a 16, na ARM (`aarch64`) hazitumiki leo.
- **`systemd-boot` active:** angalia kwa `omarchy-boot-backend`. Ikiwa mashine yako hutumia Limine, badili kwanza kwa _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), ambayo inahitaji kuwasha kwa mafanikio mara mbili kukamilika, na hakikisha `Switch: active` kwa `omarchy-boot-switch status`. Kubadili huondoa Limine snapshots na kunaweza kuondoa maingizo ya OS nyingine kutoka boot menu.
- **Hakuna DKMS modules zinazoendelea:** chini ya kernel lockdown, DKMS modules zilizojengwa ndani ya nchi ambazo hazijasainiwa haziwezi kupakia. Ondoa vifurushi vyovyote vya `*-dkms` na miti iliyobaki chini ya `/var/lib/dkms`, au badili kwenda vifurushi vya dereva vya Omarchy vilivyojengwa awali (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (au `sbctl` keys zilizopo):** firmware yako lazima ikuruhusu kufuta Secure Boot keys katika Setup Mode ili `omarchy-boot-secure` iweze kuandikisha Root CA ya Omarchy. Laptops ambazo firmware yao huficha usimamizi wa Secure Boot key (kama modeli nyingi za Razer Blade) haziwezi kuandikisha CAs maalum hadi Omarchy itakapotoa shim iliyosainiwa na Microsoft.
- **Kubadilishana kwa hibernation:** kernel lockdown huzuia kuendelea na hibernation images ambazo hazijathibitishwa, kwa hiyo hibernation haipatikani wakati Secure Boot imewashwa.

### Kuwasha Secure Boot

1. Endesha `omarchy update` na uwashe upya ikiwa kernel mpya ilisakinishwa.

2. Sakinisha zana ya setup na angalia mashine yako kabla ya kugusa mipangilio ya UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ikiwa una dual-boot Windows na **BitLocker**, sitisha BitLocker katika Windows PowerShell iliyoinuliwa **kabla** ya kubadilisha Secure Boot keys au mipangilio yoyote (ikiwa ni pamoja na masasisho ya ufunguo ya User Mode), na uweke ufunguo wako wa uokoaji wa BitLocker wa tarakimu 48 karibu:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Ingia UEFI Setup Mode (hatua ya BIOS ya mara moja).** Ruka hatua hii ikiwa tayari unasimamia funguo kwa `sbctl` katika User Mode au ikiwa Root CA ya Omarchy tayari imeandikishwa. Hifadhi nakala ya funguo zozote maalum unazotaka kuziweka, washa upya hadi mipangilio ya UEFI kwa `systemctl reboot --firmware-setup`, na ufute funguo **zote** za Secure Boot (usichague _Restore Factory Keys_, _Reset All Keys_ ya Dell, au _Reset BIOS Defaults_):

   | Firmware / Mtengenezaji | Mahali pa kuingia Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (weka _Enforce Secure Boot_ ikiwa imewashwa). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Acha _Custom Mode_ ikiwa imewashwa na epuka _Reset All Keys_. Kwenye Dell XPS desktops zenye discrete GPUs (kama XPS 8950/8960), badili monitor kwenda integrated display output ikiwa POST itakuwa tupu baada ya kufuta funguo. |
   | **ThinkPad / Lenovo** | Tumia chaguo mahususi la modeli chini ya _Security > Secure Boot_ linalofuta funguo **zote** za Secure Boot. Kufuta `PK` pekee kunaweza kuacha `KEK` na `db` visiweze kubadilika. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ au _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (au _Delete all Secure Boot variables_). |

5. Washa tena hadi Omarchy na uwashe Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Washa upya. Bodi nyingi huwasha Secure Boot kiotomatiki baada ya kuandikisha; ikiwa yako itaiacha imezimwa, fungua mipangilio ya UEFI na uweke **Secure Boot** kuwa **Enabled**. Baada ya kuwasha tena hadi Omarchy, hakikisha ukaguzi wote 14 unapita:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ikiwa una dual-boot Windows, washa Windows kupitia firmware boot menu yako kuthibitisha inaanza kwa usafi. Ikiwa BitLocker ilisitishwa katika hatua ya 3, hakikisha `Confirm-SecureBootUEFI` inarudisha `True` katika PowerShell iliyoinuliwa na uendeleze BitLocker ili ifunge upya dhidi ya hifadhidata iliyosasishwa ya Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Kamwe usiendeshe `sbctl sign` kwenye kernel ya Omarchy au `systemd-boot` — zote mbili hufika zikiwa zimesainiwa awali na Omarchy, na `omarchy-boot-secure` hukataa nakala zilizosainiwa upya ndani ya nchi.

### Kuzima Secure Boot

1. Ikiwa una dual-boot Windows na BitLocker, sitisha BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) kabla ya kubadilisha mipangilio ya UEFI Secure Boot au kurejesha factory keys.
2. Washa upya hadi mipangilio ya firmware ya UEFI na uweke **Secure Boot** kuwa **Disabled**.
3. Washa tena hadi Omarchy na uendeshe:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` hukataa wakati firmware bado inaripoti Secure Boot imewashwa ili usiache mashine yako kwa bahati mbaya isiweze kuwashwa. Ukishazima, unaweza kwa hiari kurejesha factory keys katika BIOS kisha uwashe Windows kuendeleza BitLocker.

### Utatuzi wa matatizo

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Ondoa kifurushi cha `*-dkms` kilichoorodheshwa na saraka iliyobaki chini ya `/var/lib/dkms`, au badili kwenda kifurushi kilichosainiwa kilichojengwa awali kama `linux-omarchy-nvidia-open` au `linux-omarchy-nvidia-580xx`, kisha endesha tena `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` au `db-...`:** `PK` pekee ndiyo iliyofutwa. Tumia chaguo la firmware linalofuta funguo **zote** za Secure Boot, washa upya, na ujaribu tena `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` au `Signed systemd-boot loader has an extra signature`:** Acha kufuatilia njia iliyoripotiwa kwa `sudo sbctl remove-file <path>`, sakinisha upya `linux-omarchy` au `systemd-boot-omarchy-signed`, endesha `sudo omarchy-boot-rebuild`, na ujaribu tena.
- **`Omarchy Secure Boot is enabled` wakati wa factory reset au urejeshaji wa snapshot ya zamani:** Zima Secure Boot katika firmware na uendeshe `sudo omarchy-boot-secure disable` kwanza.

## Funguo za kusaini

Ufunguo wa umma wa saini zote za ISO na kifurushi cha Omarchy repo ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kina huu pia na kitatumiwa kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata saini ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
