# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Alvöru vinnu_ í _Alvöru heiminum_. Þar sem það að týna fartölvu getur ekki leitt til öryggisneyðar. Svona gerum við það:

1. *Dulritun á öllum diskinum er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja vernd gagna þinna á tækinu sjálfu. Ef tölvan þín týnist eða henni er stolið eru gögnin að fullu dulrituð með staðlaðri LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er lokuð sjálfgefið, með nokkrum undantekningum: port 53317 fyrir [LocalSend](https://localsend.org/); DNS fyrirspurnir til eigin nafnþjóns tölvunnar á Docker brúarvistfanginu (172.17.0.1), sem samþykktar eru frá einkavistfangsbilunum sem Docker gefur gámum sínum; og multicast DNS (port 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Þar ofan á heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP) og UPnP leit. Jafnvel ssh er slökkt þar til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá port 22 (með hraðatakmörkun gegn brute force árásum). Við lokum meira að segja á Docker aðgang með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámarnir þínir verði óvart opnir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Þetta þýðir að sérhver öryggisgalli sem uppgötvast og er lagfærður í einhverjum pakka verður fljótt tiltækur til uppsetningar með `omarchy-update`. Þannig ertu alltaf að keyra nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy reiðir sig sjálfgefið aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (þeim frá Arch Linux ARM á ARM vélum) og sínu eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðja aðila, sækja frá AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO skrárnar, Omarchy pakkarnir, Arch spegillinn — eru varðir á bak við formidabla DDoS skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir framúrskarandi aðgengi.

## Að breyta lykilorðunum þínum

Þú hefur tvö lykilorð á dulritaðri uppsetningu: það sem opnar drifið við ræsingu og það sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau eins. _Update > Password_ í Omarchy valmyndinni breytir báðum í einu, svo þau haldist eins: það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt til að passa. Án dulritunar drifs breytir það aðeins innskráningarlykilorðinu þínu. Ef breyting er rofin skaltu keyra _Update > Password_ aftur: það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í útstöð.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það og endurræstu. Það þurrkar út sérhvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir eftir uppsetningu og hreinsar auðkenni vélarinnar — nettengingar, host keys og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn sitt eigið nafn og lykilorð, sem opnar einnig drifið ef það er dulritað.

Þetta virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo það er aðeins í boði á vélum sem settar voru upp af Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu í staðinn gera ferska uppsetningu.

## Lykilorðalaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar AI agent er að vinna langt stretch af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur** eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðgangi. Þú getur líka gefið þitt eigið mínútnatal (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Að endurræsa tölvuna lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy lýkur sérhverri tímabundinni heimild áður en stuðningur við rennutíma hennar breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra heimild; villa þýðir ekki að lykilorðalaus aðgangur sé óvirkur.

Vertu með augun opin fyrir þessu: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðalaus innskráning

Sumar vélar verða að ræsa án þess að nokkur sé þar til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur afhent agent. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn í ræsinguarmyndina, svo vélin ræsir beint inn á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar** eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsistjórinn og kjarninn séu undirritaðir áður en hún ræsir þá. Sumir leikir þurfa það, eins og [Fortnite](26-gaming.md#fortnite). Það virkar á flestum Intel og AMD PC tölvum. Macs, Steam Deck og HP ZBook Ultra G3a 16 eru undanskilin. ZBook þarf svefnlausn sem stangast á við Secure Boot.

### Áður en þú byrjar

- Ef þú notar Windows ásamt BitLocker skaltu [stilla BitLocker í bið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI stillingunum þínum.
- Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0** (oft kallað Intel PTT eða AMD fTPM) og **IOMMU** (Intel VT-d eða AMD-Vi).
- Keyrðu `omarchy-boot-backend`. Ef það segir `limine` skaltu fyrst skipta yfir í systemd-boot með _Update > Secure Bootloader_ í Omarchy valmyndinni (`Super + Space`) og endurræsa tvisvar þegar beðið er um það. Að skipta eyðir eldri myndunum þínum og Windows gæti dottið af ræsivalmyndinni (þú getur samt ræst það úr eigin ræsivalmynd tölvunnar). Ef sá valmyndarliður er ekki þar er Secure Boot ekki í boði á þessari uppsetningu.
- UEFI stillingarnar þínar verða að leyfa þér að hreinsa Secure Boot lyklana. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot ennþá.
- Dvali virkar ekki á meðan Secure Boot er virkt og ekki er hægt að endurheimta sumar eldri myndir.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklunum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsist. Annars skaltu endurræsa inn í UEFI stillingarnar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan og síðan vista og hætta.

3. Aftur í Omarchy skaltu kveikja á Secure Boot og endurræsa:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Flestar tölvur kveikja sjálfar á Secure Boot eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stilltir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Haltu Custom Mode virku. Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu í staðinn tengja skjáinn við móðurborðið. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Haltu **Enforce Secure Boot** virku. |

### Windows og BitLocker

Ef þú notar Windows ásamt BitLocker skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Áður en þú breytir einhverjum UEFI stillingum skaltu opna útstöð sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar og keyra þetta í útstöð stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows ásamt BitLocker skaltu [stilla það í bið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stilltir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | Secure Boot getur ekki hlaðið reklum sem tölvan þín byggði sjálf. Fjarlægðu `-dkms` pakkann sem það nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` í stað `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn og ekki haldið aftur af uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki í boði | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy-boot-rebuild` og endurræstu. |
| `immutable` lyklavilla við innritun | Fastbúnaðurinn þinn gæti aðeins hafa hreinsað einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, hefur undirritað ræsiskrár Omarchy aftur. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir sérhverja slóð sem tilgreind er á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir ræsistjórann skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy-boot-rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Verksmiðjuendurstilling eða endurheimt myndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |

## Undirskriftarlyklar

Opinberi lykillinn fyrir allar undirskriftir ISO og pakka Omarchy hugbúnaðarsafnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þennan líka og verður notaður til að koma hugsanlegum uppfærslum út hnökralaust.

Þú getur fundið undirskriftina fyrir sérhverja ISO útgáfu með því að bæta `.sig` við slóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
