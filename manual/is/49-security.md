# Öryggi

Omarchy tekur öryggi mjög alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöruvinnu_ í _raunheiminum_, þar sem að tapa fartölvu getur ekki leitt til öryggisneyðar. Beint úr kassanum, án þess að þú þurfir að setja nokkuð upp:

- **Núverandi Omarchy ISO dulritar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða diskdulritun Linux. Diskalykilorðið þitt verndar skrárnar þínar ef tölvan þín tapast eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulritunar.
- **Eldveggurinn er kveiktur.** Öll umferð inn er lokuð nema það litla sem heimilisnet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggislagfæringar berast hratt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo lagfæring fyrir sérhvern veikleika er fáanleg um leið og hún er pökkuð. Keyrðu `omarchy update` og þú hefur hana.
- **Hugbúnaðurinn þinn kemur frá stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla er það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram og Secure Boot. Fyrir fingrafara- og FIDO2-innskráningu, sjá [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetning gerir þau eins, og _Update > Password_ í Omarchy valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldist eins. Það biður um núverandi diskalykilorð, síðan það nýja, breytir lykilorði drifsins og stillir síðan innskráningarlykilorðið þitt til að passa.

- Á vél án drifdulritunar breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting er rofin skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy drive password` í útstöð.

## sudo án lykilorðs

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarfulltrúi vinnur langa lotu kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ kveikir á því, og það helst kveikt, líka í gegnum endurræsingar, þar til þú slekkur á því. Viðvörunartákn, rautt í flestum þemum, situr við hliðina á hinum vísunum í efstu stikunni allan tímann. Smelltu á það, eða keyrðu skipunina aftur, til að slökkva á sudo án lykilorðs. Frá útstöð er það `omarchy security passwordless sudo`.

Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á sudo án lykilorðs.

Vertu raunsær varðandi þetta: á meðan þetta er kveikt getur allt sem keyrir sem notandinn þinn gert allt sem rótarnotandi án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Diskalás

Á tölvu með TPM 2.0 öryggiskubb bindur _Setup > Security > Disk Lock_ dulritaða diskinn þinn við þessa tölvu. Þú slærð samt inn sama diskalykilorð við ræsingu, en það virkar aðeins ásamt kubbnum, svo einhver sem tekur diskinn út, eða afritar hann, getur ekki opnað hann með lykilorðinu einu. Ný uppsetning kveikir venjulega á þessu sjálf þegar tölvan styður það, en lætur það vera slökkt á dulrituðum diski sem þú útbjóst sjálfur.

Að kveikja á því gefur þér endurheimtarlykil, nema diskurinn hafi þegar einn. Vistaðu hann í lykilorðastjóranum þínum: hann opnar diskinn ef kubburinn er nokkurn tíma endurstilltur eða honum skipt út. Veldu Disk Lock aftur til að slökkva á því, sem þú ættir að gera áður en þú færir diskinn í aðra tölvu eða skiptir um móðurborð. Í útstöð gerir `omarchy security tpm` það sama.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa þegar enginn er til staðar til að slá inn diskalykilorðið: fjarvél, heimilisþjónn eða vél sem þú hefur afhent fulltrúa. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Það helst kveikt, með viðvörunartákn í efstu stikunni, þar til þú smellir á það tákn eða keyrir það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er kveikt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn fylgir henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda. (Fyrir uppsetningar slíkra véla án viðveru, sjá [uppsetningar án viðveru](06-unattended-installs.md).)

## SSH lyklar

Sérhver tölva með TPM, öryggiskubbinn sem er innbyggður í flestar fartölvur síðan 2016, getur haft eigin SSH lykil, bundinn við þann kubb. Ekkert leynilegt er nokkurn tíma afritað á milli tölva þinna, og að tapa fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það til einn.

Lykillinn virkar án aðgangsorðasamsetningar eða kvaðningar, og skrá hans er gagnslaus á sérhverri annarri vél, svo ekki er hægt að afrita hann af henni og nota hann annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eigin, með aðgangsorðasamsetningu.

Til að nota lykilinn á milli tölva þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH valmyndinni.

1. Veldu _Setup > Security > SSH > Publish Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar, svo þú getir greint þær í sundur. Það er líka það sem lætur þig `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow Logins_ og velja að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir með tölvu skaltu velja _Setup > Security > SSH > Sync Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklum sem birtir hafa verið síðan þá og fjarlægir þá sem þú hefur eytt af GitHub. Lyklum sem þú bættir við handvirkt er haldið óbreyttum. Hver reikningur er festur við GitHub reikningsauðkenni sitt, svo ef einhver annar tekur nokkurn tíma yfir notendanafnið þitt neitar samstilling að hleypa lyklum viðkomandi inn í stað þess. Eftir að þú endurnefnir eigin reikning skaltu samstilla nýja nafnið.

Til að hætta með tölvu, eða loka á eina sem þú hefur tapað, skaltu velja _Setup > Security > SSH > Revoke Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt rétta, síðan samstilltu eins og í skrefi 3. Ef þú eyðir síðasta lykli GitHub reiknings þíns neitar samstilling frekar en að læsa þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` handvirkt.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH takmarkanir skráir samstilling GitHub reikningsauðkenni sitt í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu um leið og þú heldur takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í ár. Tölva sem aðeins skráir sig nokkurn tíma inn á aðrar tölvur þínar dettur út með þeim hætti, og næsta samstilling fjarlægir aðgang hennar.

## SSH fulltrúi

Á tölvu með TPM keyrir Omarchy SSH fulltrúa beint úr kassanum: TPM fulltrúann, sem heldur lykli þessarar tölvu. Öðrum lyklum sem þú bætir við með `ssh-add` fer áfram til eigin fulltrúa OpenSSH á bak við hann, svo einn fulltrúi þjónar báðum, og þú slærð inn aðgangsorðasamsetningu lykils einu sinni fyrir hverja innskráningu.

Ef þú settir upp eldri gcr fulltrúann áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch to TPM_ til að færa þig yfir, skráðu þig síðan út og inn aftur. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr beinir það þeirri línu að TPM fulltrúanum og heldur gömlu skránni sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr opnaði áður úr lyklakippu þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan þess í `~/.ssh/config` ssh framhjá lykli þessarar tölvu, og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að láta TPM fulltrúann ná líka í lykla 1Password.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og lokar allri umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Gátt 53317 | [LocalSend](https://localsend.org/) skráamiðlun |
| Fjölvarps DNS (gátt 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP uppgötvun | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS fyrirspurnir frá Docker ílátum | Samþykktar aðeins á Docker brúarvistfangi (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangabilum sem Docker gefur ílátum sínum |

Tveir hlutir til viðbótar eru læstir sem þú gætir búist við að væru opnir:

- **SSH er slökkt** þar til þú kveikir á því í gegnum _Setup > Security > SSH > Allow Logins_, sem heimilar SSH lykilinn þinn, slekkur á lykilorðainnskráningum og opnar aðeins þá gátt 22 (hraðatakmarkað gegn þvingunartilraunum). _Stop Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað gáttir út í heiminn fyrir slyśni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (þeim frá Arch Linux ARM á ARM vélum) og eigin Omarchy Package Repository. Innbyggðu vafra- og ritilinnsetningarforritin nota líka þessi söfn. Þú getur samt sett upp hugbúnað frá AUR með _Install > AUR_.

Dreifingarinnviðir Omarchy (ISO skrárnar, Omarchy pakkarnir, Arch spegillinn) eru hýstir á CDN Cloudflare, á bak við DDoS vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn drifdulritunarlykilorðið þitt ef beðið er um það, og endurræstu.

Það þurrkar út sérhvern notendareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar: nettingingar, hýsillykla og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn eigið nafn og lykilorð, sem opnar líka drifið ef það er dulritað.

Þrjá hluti þarf að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimyndina](48-system-snapshots.md) sem innsetningarforritið tekur, svo það er aðeins fáanlegt á vélum sem settar voru upp frá Omarchy ISO.
- Verksmiðjuendurstilling er ekki örugg eyðing. Á ódulrituðum drifi eyðir hún skrám þínum, og á dulrituðu breytir hún lykilorðinu án þess að endurdulrita það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð drifframleiðandans áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhver Omarchy ISO og pakki er undirritaður, svo þú getur athugað að það sem þú sóttir er það sem Omarchy birti. Opinberi lykillinn fyrir allar ISO undirritanir og pakka Omarchy safnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og er hvernig sérhver framtíðarlyklabreyting nær til vélarinnar þinnar.

Þú getur fundið undirritunina fyrir sérhverja ISO útgáfu með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO skrár kínversku útgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki fyrir daglega notkun, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC tölvum, og á UEFI ARM64 vélum með TPM 2.0, ARM SMMU og undirrituðum ARM64 kjarna (`linux-omarchy-efi-signed`, eins og studdum Snapdragon fartölvum). Það er ekki fáanlegt á Mac, Raspberry Pi, Steam Deck eða ARM vélum án TPM 2.0 eða lykilstjórnunar UEFI Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy valmyndinni (`Super + Space`), sem leiðir þig í gegnum uppsetningu og opnar aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki fáanlegt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert handvirkt. Á MSI borðum skaltu einnig athuga forstillingu fastbúnaðar í skrefi 4 í [Kveikja á Secure Boot](#turn-on-secure-boot).

Nokkur skref gerast í UEFI stillingum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Veitu hvað þú gefur eftir:

- Dvala virkar ekki á meðan Secure Boot er kveikt.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir nokkru í UEFI stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU kveikt?** Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbnum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð í í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot lyklana?** UEFI stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margir Razer Blades, gera það ekki, og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem heldur EFI kerfisskiptingu þinni að nota GPT. Skiptingin stoppar áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Flutningurinn eyðir eldri skyndimyndum þínum, og Windows gæti dottið af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín er tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef hún prentar ekkert ertu tilbúinn. Ef hún tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, slepptu í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Að breyta þeim getur stöðvað annað stýrikerfi frá því að ræsa. Annars endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og fylgdu skrefunum fyrir fastbúnaðinn þinn hér að neðan til að fara í Setup Mode. Vistaðu lokabreytingarnar þínar og ræstu Omarchy.

3. Aftur í Omarchy skaltu skrá Secure Boot lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI stillingar með `systemctl reboot --firmware-setup` og stilla **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP fastbúnaður þurrkað út nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni til viðbótar, síðan virkja **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja sjálfar á Secure Boot eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu einnig stilla **OS Type** á **Windows UEFI Mode**.

   Á MSI borðum, ef UEFI stillingarnar þínar hafa valkostinn **Secure Boot Preset**, vertu viss um að hann sé stilltur á **Maximum Security**, jafnvel þótt Secure Boot hafi kveikt sjálfkrafa. Gerðu þetta áður en þú heldur áfram með BitLocker ef þú stöðvaðir hann tímabundið. Forstillingin **Hardware/OS Compatibility** getur leyft ræsihluta sem standast ekki undirritunarathuganir.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á honum aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Notaðu skrefin fyrir fastbúnaðinn þinn til að fara í Setup Mode. Á öðrum vörumerkjum skaltu velja valkostinn sem hreinsar **alla** Secure Boot lykla. Veldu **Restore Factory Keys** aðeins þegar þessi skref kalla eftir því. Forðastu **Reset All Keys** og **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi á milli gerða, svo athugaðu handbók tölvunnar ef þú finnur ekki valkostinn.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Haltu Custom Mode kveiktu. Á gerðum með InsydeH2O _Security_ valmynd (eins og XPS 13 DX13260) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ virkja **Custom Mode** og stilla **Delete all Keys** á **YES**; samþykktu sérhvern staðfestingarkóða sem sýndur er við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu stinga skjánum í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > PK Options_: eyddu aðeins **Platform Key (PK)**. Haltu **Enforce Secure Boot** eins og það er á meðan þú eyðir PK. Forðastu **Erase all Secure Boot Settings**, sem getur falið Secure Boot ástandið fyrir Linux á viðkomandi fastbúnaði. Ef þú eyttir lyklunum þegar skaltu slökkva á **Enforce Secure Boot**, velja **Restore Secure Boot to Factory Settings**, síðan vista og ræsa Omarchy einu sinni. Farðu aftur í fastbúnað til að eyða PK og haltu **Enforce Secure Boot** slökktu þar til Omarchy skráir lykla sína. Eftir skráningu og endurræsingu skaltu kveikja aftur á **Enforce Secure Boot** í UEFI ef Secure Boot helst slökkt. |

### Windows og BitLocker

BitLocker er diskdulritun Windows, og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Að stöðva tímabundið er nóg hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það þarf að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Vistaðu fyrst 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir nokkrum UEFI stillingum, opnaðu útstöð sem stjórnandi í Windows og keyrðu:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows frá eigin ræsivalmynd tölvunnar og keyra þetta í stjórnendaútstöð.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á honum aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | DKMS einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppu hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa `linux-omarchy` að vera eini kjarninn þinn, og ekki haldið aftur af uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki fáanlegt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Núverandi fastbúnaðarlykill kann að loka á skráningu. Ef þú setur upp með nýjum lyklum skaltu fylgja [leiðbeiningunum fyrir fastbúnaðinn þinn](#clearing-secure-boot-keys) til að fara í Setup Mode. |
| Uppsetning heldur áfram að biðja þig um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á viðkomandi Dell fastbúnaði skaltu hreinsa alla Secure Boot lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O fastbúnaði (_Security_ flipanum) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ stilla **Custom Mode** á **Enabled** og **Delete all Keys** á **YES**, og samþykkja staðfestingarkóðann sem sýndur er við endurræsingu. Secure Boot framfylging helst slökkt á meðan fastbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er boðið, staðfestu síðan **Enable Secure Boot now?** og fylgdu endurræsingarleiðbeiningum hjálparinnar. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu einnig stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, endurundirritaði ræsiskrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem talin er upp á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Verksmiðjuendurstilling eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
