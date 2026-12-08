# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _raunverulega vinnu_ í _raunverulegum heimi_, þar sem það getur ekki leitt til öryggisneyðar að týna fartölvu. Strax úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulkóðar kerfið þitt og skrárnar þínar.** Það notar LUKS, staðlaða diskadulkóðun Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulkóðunar.
- **Eldveggurinn er á.** Öll umferð inn er stöðvuð nema það litla sem heimanet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo leiðrétting við hvaða veikleika sem er er fáanleg um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur frá stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins og _Update > Password_ í Omarchy valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og setur síðan innskráningarlykilorðið þitt eins.

- Á vél án diskadulkóðunar breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breytingunni er slitið skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og setur innskráningarlykilorðið þitt eins og það.
- Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy drive password` í skel.

## Sudo án lykilorðs

Stundum vilt þú að `sudo` hætti að spyrja, oftast þegar AI-fulltrúi er að vinna langt stretch af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að heimila aðgang: **15 minutes**, **1 Hour**, **1 Day** eða **Permanently**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy security passwordless sudo 30`, eða notað `omarchy security passwordless sudo permanent`.

Tímabundinn aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Að endurræsa tölvuna lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Omarchy uppfærsla getur lokið tímabundnum aðgangi fyrr. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að aðgangur án lykilorðs sé óvirkur.

Vertu með augun opin fyrir þessu: á meðan þetta er á getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að neinn sé þar til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur afhent fulltrúa. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Next boot**, **Next 3 boots** eða **Always**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er á verndar dulkóðunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda. (Um uppsetningar slíkra véla án handa, sjá [uppsetningar án eftirlits](06-unattended-installs.md).)

## SSH-fulltrúi

Ef SSH-lykillinn þinn hefur aðgangsorð ert þú beðinn um það í hvert sinn sem þú notar `ssh` eða `git push`. SSH-fulltrúi geymir opnaða lykilinn fyrir þig, svo þú slærð aðgangsorðið inn einu sinni. Omarchy keyrir engan slíkan úr kassanum, en það er eitt skref að kveikja á honum:

1. Veldu _Setup > Security > SSH Agent_ í Omarchy valmyndinni.
2. Skráðu þig út og inn aftur, svo hvert forrit viti af honum.

Í fyrsta sinn sem þú notar lykil með aðgangsorði biður gluggi um það, með möguleika á að muna það í lyklakippunni þinni svo þú sért ekki spurður aftur.

Til að slökkva á honum skaltu velja _Remove > Services > SSH Agent_ og skrá þig út og inn aftur.

Ef þú notar 1Password fyrir SSH-lyklana þína þarftu þetta ekki. 1Password hefur sinn eigin fulltrúa.

## Eldveggurinn

Eldveggurinn er á sjálfgefið og stöðvar alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) skráadeiling |
| Multicast DNS (port 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þangað. |
| Ping, DHCP og UPnP discovery | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS fyrirspurnir frá Docker ílátum | Tekið við aðeins á Docker brúarvistfanginu (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangabilunum sem Docker gefur ílátum sínum |

Tveir hlutir í viðbót eru læstir sem þú gætir búist við að væru opnir:

- **SSH er óvirkt** þar til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá port 22 (hraðatakmarkað gegn brute force).
- **Docker getur ekki opnað port út í heiminn fyrir slysni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka frá eigin core/extra/multilib geymslum Arch (Arch Linux ARM á ARM vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðja aðila, sækja í AUR.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy pakkarnir, Arch spegillinn) eru hýstir á CDN frá Cloudflare, á bak við DDoS vörn þess, sem heldur þeim aðgengilegum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulkóðunarlykilorð drifsins ef beðið er um það og endurræstu.

Það þurrkar út hvern notandaaðgang og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar: nettengingar, host keys og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn eigið nafn og lykilorð, sem opnar líka drifið ef það er dulkóðað.

Þrír hlutir sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunnlínu [snapshot](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins fáanlegt á vélum sem settar eru upp frá Omarchy ISO.
- Factory reset er ekki örugg eyðing. Á ódulkóðuðu drifi eyðir það skrám þínum og á dulkóðuðu drifi breytir það lykilorðinu án þess að endurdulkóða það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Hvert Omarchy ISO og pakki er undirritað, svo þú getur athugað að það sem þú sóttir er það sem Omarchy gaf út. Opinberi lykillinn fyrir allar ISO undirritanir og pakka úr Omarchy geymslunni er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka og er leiðin sem hugsanleg breyting á lykli í framtíðinni nær til vélarinnar þinnar eftir.

Þú getur fundið undirritunina fyrir hvaða ISO útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO Kínaútgáfunnar byrja í staðinn á `omarchy-cn`, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki til daglegrar notkunar, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC tölvum og á UEFI ARM64 vélum með TPM 2.0, ARM SMMU og undirritaða ARM64 kjarnanum (`linux-omarchy-efi-signed`, eins og studdar Snapdragon fartölvur). Það er ekki fáanlegt á Mac tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eða ARM vélum án TPM 2.0 eða lykastjórnunar UEFI Secure Boot. ZBook þarf svefnlausn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki fáanlegt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert í höndunum.

Nokkur skref gerast í UEFI stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vitaðu hvað þú gefur upp:

- Dvala virkar ekki á meðan Secure Boot er á.
- Sum eldri snapshots er ekki hægt að endurheimta.

Athugaðu síðan hvert af þessum:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir neinu í UEFI stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU á?** Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbinum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð í minni (Intel VT-d eða AMD-Vi).
- **Getur þú hreinsað Secure Boot lyklana?** UEFI stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot ennþá.
- **Enn á Limine með MBR disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir EFI kerfisskiptinguna þína að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri snapshots þínum og Windows kann að falla af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar þinnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, slepptu í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot lykla skaltu stöðva hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur stöðvað annað stýrikerfi frá að ræsa. Annars skaltu endurræsa inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan, vista síðan og fara út.

3. Aftur í Omarchy skaltu skrá Secure Boot lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI stillingar með `systemctl reboot --firmware-setup` og setja **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax á eftir **Clear All Secure Boot Keys** getur HP fastbúnaður þurrkað nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu fara út án þess að vista, skrá einu sinni enn og virkja síðan **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot af sjálfu sér eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Hver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo farðu í handbók tölvunnar þinnar ef þú finnur það ekki.

| Merki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Láttu Custom Mode vera á. Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu stinga skjánum í samband við móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Láttu **Enforce Secure Boot** vera á. |

### Windows og BitLocker

BitLocker er diskadulkóðun Windows og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Að stöðva tímabundið er nóg hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það þarf að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Vistaðu fyrst 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI stillingum, opnaðu skel sem stjórnandi í Windows og keyrðu:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja á BitLocker aftur skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar þinnar og keyra þetta í stjórnandaskel.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og settu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lausn |
|---|---|
| Athugunin nefnir DKMS einingar | DKMS einingar eru reklar sem tölvan þín byggði sjálf og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn og ekki haldið aftur frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki fáanlegt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fastbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, endurundirritaði ræsis skrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem talin er upp á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Factory reset eða endurheimt snapshot neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
