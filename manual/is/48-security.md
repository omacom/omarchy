# Öryggi

Omarchy tekur öryggi mjög alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _raunverulega vinnu_ í _raunverulegum heimi_. Þar sem það að týna fartölvu getur ekki leitt til öryggisneyðarástands. Svo hér er það sem við gerum:

1. *Dulritun alls disksins er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagna þinna. Ef tölvan þín týnist eða henni er stolið eru gögnin að fullu dulrituð með staðlaða LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er sjálfgefið lokuð, með nokkrum undantekningum: port 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin nafnþjóns tölvunnar á Docker-brúarvistfanginu (172.17.0.1), sem eru samþykktar frá einkavistfangabilunum sem Docker gefur gámum sínum; og multicast DNS (port 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Ofan á það heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, fyrir að fá vistfang frá beininum þínum (DHCP), og fyrir UPnP-uppgötvun. Jafnvel SSH er slökkt þar til þú kveikir á því í gegnum _Uppsetning > Öryggi > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði, og opnar aðeins þá port 22 (með hraðatakmörkun gegn þjófkeyrslutilraunum). Við læsum meira að segja Docker-aðgangi með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámar þínir verði óvart afhjúpaðir fyrir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Þetta þýðir að allar öryggisveiklur sem uppgötvast og eru lagfærðar í einhverjum pakka verða fljótt tiltækar til uppsetningar með `omarchy-update`. Þannig keyrir þú alltaf nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy reiðir sig sjálfgefið aðeins á pakka úr eigin core/extra/multilib geymslum Arch (Arch Linux ARM á ARM-vélum) og eigin Omarchy-pakkageymslu. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðju aðilum, sækja frá AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn — eru varin á bak við formennsku DDoS-hlíf Cloudflare og hýst á CDN þeirra. Þetta veitir framúrskarandi tiltækileika.

## Að breyta lykilorðunum þínum

Þú hefur tvö lykilorð á dulritaðri uppsetningu: það sem opnar drifið við ræsingu, og það sem þú notar til að skrá þig inn og með `sudo`. Uppsetningin gerir þau eins. _Uppfærsla > Lykilorð_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldist eins: hún spyr um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorði drifsins og stillir síðan innskráningarlykilorðið þitt þannig að það stemmi. Án dulritunar drifs breytir hún aðeins innskráningarlykilorðinu þínu. Ef breyting er rofin skaltu keyra _Uppfærsla > Lykilorð_ aftur: hún spyr um lykilorðið sem opnar drifið núna, klárar breytinguna og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í skel.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Fjarlægja > Núllstilling_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það, og endurræstu. Það þurrkar út alla notendareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar — nettengingar, host-lykla og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn sitt eigið nafn og lykilorð, sem einnig opnar drifið ef það er dulritað.

Þetta virkar með því að endurheimta grunnskyndimyndina sem uppsetningarforritið tekur, svo þetta er aðeins tiltækt á vélum sem settar eru upp af Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er núllstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu í staðinn gera ferska uppsetningu.

## sudo án lykilorðs

Stundum vilt þú að `sudo` hætti að spyrja, oftast þegar AI-umboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Uppsetning > Öryggi > sudo án lykilorðs_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur**, eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á öðrum vísunum á valmyndastikunni á meðan aðgangurinn er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur einnig gefið upp þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Að endurræsa tölvuna lýkur honum snemma. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy lýkur öllum tímabundnum veitingum áður en stuðningur við rennslutíma þeirra breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra veitingu; villa þýðir ekki að aðgangur án lykilorðs sé óvirkur.

Vertu með augun opin fyrir þessu: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar verða að ræsa án þess að nokkur sé til staðar til að slá inn lykilorð disksins: fjarvél, heimaþjónn, eða vél sem þú hefur afhent umboðsmanni. _Uppsetning > Öryggi > Innskráning án lykilorðs_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint inn á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar**, eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda.

## Secure Boot

Omarchy býður upp á valfrjálst UEFI Secure Boot á x86_64 með ræsihleðsluforritum og kjörnum sem Omarchy hefur undirritað. Þú býrð ekki til, geymir eða endurnýjar undirritunarlykla fyrir kjarna á vélinni þinni: Omarchy undirritar ræsihleðsluforritið og kjarnann miðlægt, og `omarchy-boot-secure` skráir opinberan Root CA frá Omarchy við hlið lykla Microsoft.

Áður en þú virkjar Secure Boot skaltu staðfesta að vélin þín uppfylli þessar kröfur:

- **x86_64 UEFI-fastbúnaður** með **TPM 2.0** og **vélbúnaðar IOMMU** (Intel VT-d eða AMD-Vi) virkt í UEFI-stillingum. BIOS/eldri ræsing, Intel- og T2-Mac-tölvur, Steam Deck, HP ZBook Ultra G3a 16, og ARM (`aarch64`) eru ekki studdar í dag.
- **`systemd-boot` virkt:** athugaðu með `omarchy-boot-backend`. Ef vélin þín notar Limine skaltu fyrst skipta með _Uppfærsla > Secure Bootloader_ (`omarchy-update-secure-bootloader`), sem krefst tveggja árangursríkra ræsinga til að ljúka, og staðfesta `Switch: active` með `omarchy-boot-switch status`. Skiptingin fjarlægir skyndimyndir Limine og getur fjarlægt aðrar OS-færslur úr ræsivalmyndinni.
- **Engar virkar DKMS-einingar:** við læsingu kjarna geta staðbundið byggðar óundirritaðar DKMS-einingar ekki hlaðist inn. Fjarlægðu alla `*-dkms` pakka og leifar af trjám undir `/var/lib/dkms`, eða skiptu yfir í forbyggða reklapakka frá Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (eða þegar til staðar `sbctl` lyklar):** fastbúnaðurinn þinn verður að leyfa þér að hreinsa Secure Boot lykla í Setup Mode svo `omarchy-boot-secure` geti skráð Root CA frá Omarchy. Fartölvur þar sem fastbúnaðurinn felur stjórnun Secure Boot lykla (eins og margar gerðir af Razer Blade) geta ekki skráð sérsniðna CA þar til Omarchy sendir frá sér shim undirritað af Microsoft.
- **Málamiðlun varðandi dvala:** læsing kjarna kemur í veg fyrir að halda áfram úr óstaðfestum dvalamyndum, svo dvali er ekki tiltækur á meðan Secure Boot er virkt.

### Að virkja Secure Boot

1. Keyrðu `omarchy update` og endurræstu ef nýr kjarni var settur upp.

2. Settu upp uppsetningartólið og athugaðu vélina þína áður en þú snertir UEFI-stillingar:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ef þú ræsir líka Windows með **BitLocker** skaltu stöðva BitLocker tímabundið í Windows PowerShell með hækkuðum réttindum **áður** en þú breytir einhverjum Secure Boot lyklum eða stillingum (þar með talið uppfærslum á lyklum í User Mode), og hafðu 48 stafa endurheimtarlykil BitLocker við höndina:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Farðu í UEFI Setup Mode (eitt skipti í BIOS).** Slepptu þessu skrefi ef þú stjórnar þegar lyklum með `sbctl` í User Mode eða ef Root CA frá Omarchy er þegar skráð. Taktu öryggisafrit af öllum sérsniðnum lyklum sem þú vilt halda, endurræstu í UEFI-stillingar með `systemctl reboot --firmware-setup`, og hreinsaðu **alla** Secure Boot lykla (veldu ekki _Restore Factory Keys_, _Reset All Keys_ frá Dell, eða _Reset BIOS Defaults_):

   | Fastbúnaður / Söluaðili | Hvar á að fara í Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (hafðu _Enforce Secure Boot_ virkt). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Hafðu _Custom Mode_ virkt og forðastu _Reset All Keys_. Á borðtölvum Dell XPS með sérstökum GPU (eins og XPS 8950/8960) skaltu skipta skjánum yfir á innbyggða skjáúttakið ef POST verður autt eftir að lyklum hefur verið eytt. |
   | **ThinkPad / Lenovo** | Notaðu gerðarsértæka valkostinn undir _Security > Secure Boot_ sem hreinsar **alla** Secure Boot lykla. Ef aðeins `PK` er hreinsað getur það skilið `KEK` og `db` eftir óbreytanleg. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, borðtölvur)** | _Security_ eða _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (eða _Delete all Secure Boot variables_). |

5. Ræstu aftur inn í Omarchy og virkjaðu Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Endurræstu. Mörg móðurborð kveikja sjálfkrafa á Secure Boot eftir skráningu; ef þitt skilur það eftir slökkt skaltu opna UEFI-stillingar og stilla **Secure Boot** á **Enabled**. Eftir að þú hefur ræst aftur inn í Omarchy skaltu staðfesta að allar 14 athuganirnar standist:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ef þú ræsir líka Windows skaltu ræsa Windows í gegnum ræsivalmynd fastbúnaðarins til að staðfesta að það ræsist vandræðalaust. Ef BitLocker var stöðvað tímabundið í skrefi 3 skaltu staðfesta að `Confirm-SecureBootUEFI` skili `True` í PowerShell með hækkuðum réttindum og halda áfram með BitLocker svo það innsiglist aftur gegn uppfærða Secure Boot gagnagrunninum:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Keyrðu aldrei `sbctl sign` á kjarna Omarchy eða `systemd-boot` — bæði berast forundirrituð af Omarchy, og `omarchy-boot-secure` hafnar staðbundið endurundirrituðum afritum.

### Að slökkva á Secure Boot

1. Ef þú ræsir líka Windows með BitLocker skaltu stöðva BitLocker tímabundið (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) áður en þú breytir UEFI Secure Boot stillingum eða endurheimtir verksmiðjulykla.
2. Endurræstu í stillingar UEFI-fastbúnaðarins og stilltu **Secure Boot** á **Disabled**.
3. Ræstu aftur inn í Omarchy og keyrðu:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` hafnar því á meðan fastbúnaðurinn tilkynnir enn að Secure Boot sé virkt svo þú getir ekki óvart skilið vélina þína eftir óræsanlega. Þegar slökkt hefur verið á því geturðu valfrjálst endurheimt verksmiðjulykla í BIOS og síðan ræst Windows til að halda áfram með BitLocker.

### Úrræðaleit

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Fjarlægðu tilgreinda `*-dkms` pakkann og möppuleifarnar undir `/var/lib/dkms`, eða skiptu yfir í forbyggðan undirritaðan pakka eins og `linux-omarchy-nvidia-open` eða `linux-omarchy-nvidia-580xx`, keyrðu síðan aftur `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` eða `db-...`:** Aðeins `PK` var hreinsað. Notaðu fastbúnaðarvalkostinn sem hreinsar **alla** Secure Boot lykla, endurræstu, og reyndu aftur `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` eða `Signed systemd-boot loader has an extra signature`:** Hættu að rekja tilgreinda slóðina með `sudo sbctl remove-file <path>`, settu aftur upp `linux-omarchy` eða `systemd-boot-omarchy-signed`, keyrðu `sudo omarchy-boot-rebuild`, og reyndu aftur.
- **`Omarchy Secure Boot is enabled` við núllstillingu eða endurheimt gamallar skyndimyndar:** Slökktu á Secure Boot í fastbúnaðinum og keyrðu fyrst `sudo omarchy-boot-secure disable`.

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO-undirritanir og Omarchy-repo pakkann er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þetta líka og verður notaður til að koma öllum mögulegum uppfærslum út á óaðfinnanlegan hátt.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við URL hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
