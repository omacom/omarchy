# Öryggi

Omarchy tekur öryggi ákaflega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að stunda _Raunverulega vinnu_ í _Raunheimum_, þar sem það að týna fartölvu getur ekki orðið að öryggisneyð. Óbreytt, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulkóðar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða diskadulkóðun Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan þín týnist eða henni er stolið. Eldri uppsetningar gætu hafa verið settar upp án dulkóðunar.
- **Eldveggurinn er kveiktur.** Öll umferð inn er stöðvuð nema það litla sem heimilisnet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo leiðrétting við hvaða veikleika sem er er fáanleg um leið og hún er pökkuð. Keyrðu `omarchy update` og þú hefur hana.
- **Hugbúnaðurinn þinn kemur af stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Það sem eftir stendur af þessum kafla er það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram og Secure Boot. Um fingrafara- og FIDO2-innskráningu, sjá [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetning gerir þau eins og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð disksins, síðan það nýja, breytir lykilorði disksins og stillir síðan innskráningarlykilorðið þitt til að passa við.

- Á vél án diskadulkóðunar breytir það bara innskráningarlykilorðinu þínu.
- Ef breytingunni er truflað skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy drive password` í skjáhermi.

## Lykilorðalaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langt teygi af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 minutes**, **1 Hour**, **1 Day** eða **Permanently**. Rauð viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðgangi. Þú getur einnig gefið eigin mínútufjölda (frá 1 til 1440) með `omarchy security passwordless sudo 30`, eða notað `omarchy security passwordless sudo permanent`.

Tímatakmarkaður aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Endurræsing tölvunnar lýkur því snemma. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Uppfærsla á Omarchy getur lokið tímatakmörkuðum aðgangi snemma. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að aðgangur án lykilorðs sé slökktur.

Hafðu augun opin varðandi þetta: á meðan það er kveikt getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðalaus innskráning

Sumar vélar verða að ræsa þegar enginn er til staðar til að slá inn lykilorð disksins: fjartengd vél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint inn á skjáborðið þitt, fyrir **Next boot**, **Next 3 boots** eða **Always**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan það er kveikt verndar dulkóðunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda. (Um uppsetningar án viðveru á slíkum vélum, sjá [uppsetningar án viðveru](06-unattended-installs.md).)

## SSH-umboðsmaður

Ef SSH-lykillinn þinn hefur lykilsetningu ertu beðinn um hana í hvert skipti sem þú notar `ssh` eða `git push`. SSH-umboðsmaður geymir upplæsta lykilinn fyrir þig, svo þú slærð lykilsetninguna inn einu sinni. Omarchy keyrir engan óbreytt, en það er eitt skref að kveikja á honum:

1. Veldu _Setup > Security > SSH Agent_ í Omarchy-valmyndinni.
2. Skráðu þig út og inn aftur, svo hvert forrit viti af honum.

Í fyrsta skipti sem þú notar lykil með lykilsetningu biður gluggi um hana, með möguleika á að muna hana í lyklakippunni þinni svo þú sért ekki spurður aftur.

Til að slökkva á honum skaltu velja _Remove > Services > SSH Agent_ og skrá þig út og inn aftur.

Ef þú notar 1Password fyrir SSH-lyklana þína þarftu þetta ekki. 1Password hefur sinn eigin umboðsmann.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og stöðvar alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) skráadeiling |
| Multicast DNS (port 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það tilkynnir einnig nafn tölvunnar þinnar þar. |
| Ping, DHCP, and UPnP discovery | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS queries from Docker containers | Samþykkt aðeins við Docker bridge address (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangasviðunum sem Docker gefur ílátum sínum |

Tvö atriði í viðbót eru læst sem þú gætir búist við að væru opin:

- **SSH er slökkt** þar til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (hraðtakmarkað gegn brute force).
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið reiðir Omarchy sig aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins fáar valfrjálsar uppsetningar, eins og vafrar frá þriðja aðila, sækja frá AUR.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy-pakkarnir, Arch-spegillinn) eru hýstir á CDN Cloudflare, á bak við DDoS-vörn þess, sem heldur því aðgengilegu. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til staðfestingar, sláðu inn lykilorð diskadulkóðunar ef beðið er um það og endurræstu.

Það þurrkar út hvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar: nettengingar, host keys og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn eigið nafn og lykilorð, sem einnig opnar drifið ef það er dulkóðað.

Þrjú atriði að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimyndina](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins fáanlegt á vélum sem settar voru upp frá Omarchy ISO.
- Endurstilling í verksmiðjustillingar er ekki örugg eyðing. Á ódulkóðuðu drifi eyðir það skrám þínum og á dulkóðuðu breytir það lykilorðinu án þess að endurdulkóða það sem var þar. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upphaflegt ræsiforrit sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Hvert Omarchy ISO og pakki er undirritað, svo þú getir athugað að það sem þú hlóðst niður sé það sem Omarchy gaf út. Opinberi lykillinn fyrir allar ISO-undirritanir og pakka Omarchy-safnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann einnig og er það hvernig framtíðarlyklabreyting nær til vélarinnar þinnar.

Þú getur fundið undirritun fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð þess, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO Kínaútgáfunnar byrja með `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við geti hlaðist við ræsingu. Þú þarft þess ekki fyrir daglega notkun, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC-tölvum og á UEFI ARM64-vélum með TPM 2.0, ARM SMMU og undirritaða ARM64-kjarnanum (`linux-omarchy-efi-signed`, svo sem studdar Snapdragon-fartölvur). Það er ekki fáanlegt á Mac-tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eða ARM-vélum án TPM 2.0 eða lyklastjórnunar UEFI Secure Boot. ZBook þarf svefnalausn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef þessi valmyndarliður er ekki til staðar er Secure Boot ekki fáanlegt á þessari uppsetningu. Skrefin hér að neðan eru sami hluturinn gerður í höndunum.

Nokkur skref gerast í UEFI-stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vitaðu hvað þú gefur eftir:

- Dvala virkar ekki á meðan Secure Boot er kveikt.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessum:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir neinu í UEFI-stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU kveikt?** Í UEFI-stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbnum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af hvað tæki geta náð í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot-lyklana?** UEFI-stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot ennþá.
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því það færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Flutningurinn eyðir eldri skyndimyndunum þínum og Windows gæti dottið út af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot-lykla skaltu hætta hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur stöðvað annað stýrikerfi frá því að ræsa. Annars skaltu endurræsa inn í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot-lykla eins og sýnt er í töflunni hér að neðan, vista síðan og fara út.

3. Aftur í Omarchy skaltu skrá Secure Boot-lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI-stillingar með `systemctl reboot --firmware-setup` og stilla **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Á fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP-fastbúnaður þurrkað nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu fara út án þess að vista, skrá einu sinni enn og kveikja síðan á **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum þínum. Á ASUS-borðum skaltu einnig stilla **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Hver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar þinnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Hafðu Custom Mode áfram kveikt. Ef skjárinn helst svartur við ræsingu eftir á á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hafðu **Enforce Secure Boot** kveikt. |

### Windows og BitLocker

BitLocker er diskadulkóðun Windows og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar einnig Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Það er nóg að stöðva það tímabundið hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: til þess verður að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI-stillingum, skaltu opna skjáhermi sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows frá eigin ræsivalmynd tölvunnar þinnar og keyra þetta í stjórnandaskjáhermi.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI-stillingar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lausn |
|---|---|
| Athugunin nefnir DKMS-einingar | DKMS-einingar eru reklar sem tölvan þín byggði sjálf og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem það nefnir og afgangsmöppu þess í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn og ekki haldið frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki fáanlegt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fastbúnaðurinn þinn gæti hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot-lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu einnig stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, endurundirritaði ræsiskrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem skráð er á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingar eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
