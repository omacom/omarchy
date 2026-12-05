# Öryggi

Omarchy tekur öryggi gífurlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöru vinnu_ í _alvöru heiminum_, þar sem það getur ekki leitt til öryggisneyðar að týna fartölvu. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulritar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða dulritun diska í Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulritunar.
- **Kveikt er á eldveggnum.** Öll umferð inn er stöðvuð nema það litla sem heimanet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo leiðrétting við hvaða veikleika sem er er fáanleg um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur af stuttum lista yfir lindir.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að láta öðrum vél eftir, og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [vélbúnaðarsannvottun](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Uppsetning með dulritun hefur tvö lykilorð: annað opnar drifið í ræsingu, hitt er fyrir innskráningu og `sudo`. Við uppsetningu eru þau gerð eins, og _Uppfærsla > Lykilorð_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldist eins. Það biður um núverandi lykilorð disksins, síðan það nýja, breytir lykilorði disksins og stillir síðan innskráningarlykilorðið þitt til að passa við það.

- Á vél án dulritunar disks breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting er rofin skaltu keyra _Uppfærsla > Lykilorð_ aftur. Það biður um lykilorðið sem opnar diskinn núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulritaðs disks skaltu keyra `omarchy drive password` í útstöð.

## Sudo án lykilorðs

Stundum viltu að `sudo` hætti að spyrja, oftast þegar AI-umboðsmaður er að vinna langa lotu kerfisvinnu fyrir þig. _Uppsetning > Öryggi > Sudo án lykilorðs_ spyr hversu lengi eigi að heimila aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur** eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið þitt eigið mínútnatal (frá 1 til 1440) með `omarchy sudo passwordless 30`, eða notað `omarchy sudo passwordless permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Að endurræsa tölvuna lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Omarchy-uppfærsla getur lokið tímabundnum aðgangi fyrr. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á aðgangi án lykilorðs.

Hafðu augun opin varðandi þetta: á meðan kveikt er á þessu getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að nokkur sé viðstaddur til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur látið umboðsmanni eftir. _Uppsetning > Öryggi > Innskráning án lykilorðs_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar** eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan kveikt er á þessu verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn fylgir henni á ferðinni. Kveiktu aðeins á þessu eins lengi og þú þarft á því að halda. (Um uppsetningar á slíkum vélum án viðveru, sjá [uppsetningar án viðveru](06-unattended-installs.md).)

## SSH agent

Ef SSH-lykillinn þinn hefur lykilfrasa ertu beðin um hann í hvert sinn sem þú notar `ssh` eða `git push`. SSH agent geymir opnaða lykilinn fyrir þig, svo þú slærð lykilfrasann inn einu sinni. Omarchy keyrir engan sjálfgefið, en það er eitt skref að kveikja á honum:

1. Veldu _Uppsetning > Öryggi > SSH Agent_ í Omarchy-valmyndinni.
2. Skráðu þig út og inn aftur, svo öll forrit viti af honum.

Í fyrsta sinn sem þú notar lykil með lykilfrasa spyr gluggi um hann, með valkostinum að muna hann í lyklakippunni þinni svo ekki verði spurt aftur.

Til að slökkva á honum skaltu velja _Fjarlægja > Þjónustur > SSH Agent_ og skrá þig út og inn aftur.

Ef þú notar 1Password fyrir SSH-lyklana þína þarftu þetta ekki. 1Password er með sinn eigin agent.

## Eldveggurinn

Kveikt er á eldveggnum sjálfgefið og hann stöðvar alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Af hverju |
| --- | --- |
| Gátt 53317 | [LocalSend](https://localsend.org/) skráadeiling |
| Multicast DNS (gátt 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það auglýsir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP uppgötvun | Venjulegar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS fyrirspurnir frá Docker ílátum | Tekið við aðeins á Docker brúarvistfanginu (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangasviðunum sem Docker gefur ílátum sínum |

Tvö atriði í viðbót eru læst sem þú gætir búist við að væru opin:

- **SSH er slökkt** þar til þú kveikir á því með _Uppsetning > Öryggi > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (með takmörkun á tíðni gegn brute force).
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar uppsetninguna [ufw-docker](https://github.com/chaifeng/ufw-docker) til að koma í veg fyrir að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið reiðir Omarchy sig aðeins á pakka úr eigin core/extra/multilib hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað úr AUR, en grunuppsetningin gerir það ekki. Aðeins fáir valfrjálsir uppsetningarvalkostir, eins og vafrarnir frá þriðja aðila, sækja í AUR.

Innviðir Omarchy fyrir dreifingu (ISO skrárnar, Omarchy pakkarnir, Arch spegillinn) eru hýstir á CDN Cloudflare, á bak við DDoS vörn þess, sem heldur þeim aðgengilegum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að láta öðrum eftir vél sem þú hefur þegar notað

Ef þú ert að láta einhverjum öðrum vélina þína eftir þarftu ekki að setja hana upp aftur. Keyrðu _Fjarlægja > Verksmiðjuendurstilling_ í Omarchy-valmyndinni, sláðu inn `reset` til staðfestingar, sláðu inn lykilorð dulritunar disksins ef beðið er um það, og endurræstu.

Það þurrkar út hvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir eftir uppsetningu, og hreinsar auðkenni vélarinnar: nettengingar, host-lykla og allt saman. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýjan eiganda að slá inn eigið nafn og lykilorð, sem einnig opnar diskinn ef hann er dulritaður.

Þrennt sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimynd](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins fáanlegt á vélum sem settar voru upp af Omarchy ISO.
- Verksmiðjuendurstilling er ekki örugg eyðing. Á ódulrituðum diski eyðir hún skrám þínum, og á dulrituðum breytir hún lykilorðinu án þess að dulrita upp á nýtt það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda disksins áður en þú setur upp aftur og lætur vélina öðrum eftir.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhver Omarchy ISO og pakki er undirritaður, svo þú getur athugað að það sem þú sóttir er það sem Omarchy gaf út. Opinberi lykillinn fyrir allar ISO undirritanir og pakka Omarchy hugbúnaðarsafnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og þannig berst hvers konar lykilbreyting í framtíðinni til vélarinnar þinnar.

Þú getur fundið undirritunina fyrir hvaða ISO útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO skrár kínversku útgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fær tölvuna þína til að athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við geti hlaðist við ræsingu. Þú þarft þess ekki til daglegra nota, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC tölvum. Það er ekki fáanlegt á ARM vélum (RTX Spark fartölvum, DGX Spark, Snapdragon fartölvum, Raspberry Pi), Mac tölvum, Steam Deck, eða HP ZBook Ultra G3a 16. ZBook þarfnast svefnlausnar sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Uppsetning > Öryggi > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki fáanlegt á þessari uppsetningu. Skrefin hér að neðan eru sama hluturinn gerður í höndunum.

Nokkur skref gerast í UEFI stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vitaðu hvað þú lætur eftir:

- Dvala virkar ekki á meðan kveikt er á Secure Boot.
- Sumar eldri skyndimyndir er ekki hægt að endurheimta.

Athugaðu síðan hvert af þessum:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir nokkru í UEFI stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **Kveikt á TPM 2.0 og IOMMU?** Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbinum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð til í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot lykla?** UEFI stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki, og geta ekki notað Secure Boot ennþá.
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því það færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Flutningurinn eyðir eldri skyndimyndunum þínum, og Windows kann að detta út af rævivalmyndinni, svo vertu viss um að eigin rævivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Að kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert er allt tilbúið. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklunum þess, eða þú hefur umsjón með lyklunum þínum með `sbctl`, slepptu í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot lykla skaltu stoppa hér og hafa samband við þann sem hefur umsjón með þessum lyklum. Að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsi. Annars skaltu endurræsa inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan, vista síðan og fara út.

3. Aftur í Omarchy skaltu kveikja á Secure Boot og endurræsa:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Flestar tölvur kveikja sjálfar á Secure Boot eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo farðu í handbók tölvunnar þinnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Haltu Custom Mode á. Ef skjárinn helst svartur við ræsingu eftir þetta á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu nei ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Haltu **Enforce Secure Boot** á. |

### Windows og BitLocker

BitLocker er dulritun disksins í Windows, og það getur krafist endurheimtarlykils síns þegar uppsetning ræsingar breytist. Svo ef þú notar líka Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Að stöðva tímabundið er nóg hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það þarf að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir einhverjum UEFI stillingum, skaltu opna útstöð sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows úr eigin rævivalmynd tölvunnar og keyra þetta í stjórnandaútstöð.

```powershell
manage-bde -protectors -enable C:
```

### Að slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | DKMS einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem það nefnir og afgangsmöppuna hans í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn, og að uppfærslum hans sé ekki haldið aftur. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki fáanlegt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lykilvilla við skráningu | Fastbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, hefur undirritað ræsiskrár Omarchy aftur. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem tilgreind er á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir loaderinn skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Verksmiðjuendurstilling eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
