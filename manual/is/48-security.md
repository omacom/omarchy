# Öryggi

Omarchy tekur öryggi gríðarlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _raunverulega vinnu_ í _raunverulega heiminum_. Þar sem týnd fartölva getur ekki leitt til öryggisneyðarástands. Svo hér er það sem við gerum:

1. *Dulritun á öllum diskinum er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagna þinna. Ef tölvunni þinni er týnt eða stolið eru gögnin að fullu dulrituð með stöðluðu LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er stöðvuð sjálfgefið, með nokkrum undantekningum: gátt 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin nafnamiðlara tölvunnar á Docker-brúarvistfanginu (172.17.0.1), sem eru samþykktar frá einkavistfangssviðunum sem Docker gefur gáma sínum; og fjölvarps-DNS (gátt 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Til viðbótar við þetta heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP) og UPnP-leit. Jafnvel ssh er slökkt þar til þú kveikir á því í gegnum _Uppsetning > Öryggi > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningu með lykilorði og opnar aðeins þá gátt 22 (með hraðatakmörkun gegn árásum með hráum krafti). Við læsum meira að segja Docker-aðgangi með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámar þínir verði óvart útsettir fyrir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Þetta þýðir að öll öryggisveila sem uppgötvast og er lagfærð í einhverjum pakka verður fljótt tiltæk til uppsetningar með `omarchy-update`. Þannig ertu alltaf að keyra nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur eigin pökkum og spegli*: Omarchy reiðir sig aðeins sjálfgefið á pakka frá eigin core/extra/multilib-geymslum Arch (Arch Linux ARM á ARM-vélum) og eigin Omarchy-pakkageymslu. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðju aðilum, sækja í AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO-in, Omarchy-pakkarnir, Arch-spegillinn — eru varinir á bak við öflugan DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir frábært aðgengi.

## Að breyta lykilorðunum þínum

Þú ert með tvö lykilorð á dulritaðri uppsetningu: það sem opnar drifið við ræsingu og það sem þú skráir þig inn með og notar `sudo` með. Uppsetningin gerir þau eins. _Uppfærsla > Lykilorð_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldast eins: hún biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt til að passa. Án dulritunar drifsins breytir hún aðeins innskráningarlykilorðinu þínu. Ef breyting er trufluð skaltu keyra _Uppfærsla > Lykilorð_ aftur: hún biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í útstöð.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Fjarlægja > Endurstilling í verksmiðjustillingu_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það, og endurræstu. Það þurrkar út alla notandareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar — nettengingar, hýsillykla og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýjan eiganda sinn til að slá inn eigið nafn og lykilorð, sem einnig opnar drifið ef það er dulritað.

Það virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo það er aðeins tiltækt á vélum sem settar eru upp frá Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu gera ferska uppsetningu í staðinn.

## Lykilorðslaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Uppsetning > Öryggi > Lykilorðslaust sudo_ spyr hversu lengi eigi að heimila aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur** eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á öðrum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðgangi. Þú getur líka sent inn þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Endurræsing tölvunnar lýkur honum snemma. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Uppfærsla eða fjarlæging á stillingapakka Omarchy lýkur öllum tímabundnum heimildum áður en stuðningur við fyrningu þeirra breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra heimild; villa þýðir ekki að lykilorðslaus aðgangur sé óvirkur.

Vertu raunsær varðandi þetta: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðslaus innskráning

Sumar vélar þurfa að ræsa án þess að nokkur sé þar til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Uppsetning > Öryggi > Lykilorðslaus innskráning_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar** eða **Alltaf**. Vakning úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið og kjarninn séu undirrituð áður en hún ræsir þau. Sumir leikir þurfa það, eins og [Fortnite](26-gaming.md#fortnite). Það virkar á flestum Intel- og AMD-tölvum. Mac-tölvur, Steam Deck og HP ZBook Ultra G3a 16 eru undanskilin. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

### Áður en þú byrjar

- Ef þú notar líka Windows með BitLocker skaltu [stöðva BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI-stillingunum þínum.
- Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- Í UEFI-stillingunum þínum skaltu kveikja á **TPM 2.0** (oft kallað Intel PTT eða AMD fTPM) og **IOMMU** (Intel VT-d eða AMD-Vi).
- UEFI-stillingarnar þínar verða að leyfa þér að hreinsa Secure Boot-lyklana. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot ennþá.
- Keyrðu `omarchy-boot-backend`. Ef það segir `limine` skaltu nota _Uppsetning > Öryggi > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`) í stað skrefanna hér að neðan. Það færir tölvuna þína fyrst yfir á systemd-boot, ræsiforritið sem Secure Boot þarf, sem tekur tvær endurræsingar og er ekki hægt að afturkalla, og leiðir þig síðan í gegnum að kveikja á Secure Boot. Flutningurinn eyðir eldri skyndimyndum þínum og Windows gæti dottið út af ræsimyndinni, svo vertu viss um að eigin ræsimynd tölvunnar geti ræst Windows áður en þú byrjar. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt á þessari uppsetningu.
- Dvali virkar ekki á meðan Secure Boot er virkt og sumar eldri skyndimyndir er ekki hægt að endurheimta.

### Að kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot-lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsist. Annars skaltu endurræsa í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot-lykla eins og sýnt er í töflunni hér að neðan, og vista síðan og fara út.

3. Til baka í Omarchy skaltu kveikja á Secure Boot og endurræsa:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo skoðaðu handbók tölvunnar þinnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Hafðu Custom Mode áfram virkt. Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu stinga skjánum í samband við móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hafðu **Enforce Secure Boot** áfram virkt. |

### Windows og BitLocker

Ef þú notar líka Windows með BitLocker skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Áður en þú breytir einhverjum UEFI-stillingum skaltu opna útstöð sem kerfisstjóri í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn til að kveikja á BitLocker aftur skaltu ræsa Windows úr eigin ræsimynd tölvunnar þinnar og keyra þetta í útstöð kerfisstjóra.

```powershell
manage-bde -protectors -enable C:
```

### Að slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Til baka í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lausn |
|---|---|
| Athugunin nefnir DKMS-einingar | Secure Boot getur ekki hlaðið rekla sem tölvan þín byggði sjálf. Fjarlægðu `-dkms`-pakkann sem hún nefnir og afgangsmöppuna í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, svo sem `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stjórnborð skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa `linux-omarchy` að vera eini kjarninn þinn og ekki haldið aftur af uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy-boot-rebuild` og endurræstu. |
| Villa um `immutable`-lykil við skráningu | Fastbúnaðurinn þinn gæti hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot-lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| Villa um `extra signature` | Annað tól, svo sem `sbctl sign`, endurundirritaði ræsisrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem tilgreind er á `sbctl tracking`-línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy-boot-rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingu eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO-undirritanir og Omarchy-geymslupakka er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka og verður notaður til að koma hugsanlegum uppfærslum út snurðulaust.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
