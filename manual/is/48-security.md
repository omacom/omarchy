# Öryggi

Omarchy tekur öryggi gífurlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöru vinnu_ í _raunveruleikanum_. Þar sem það að týna fartölvu getur ekki leitt til öryggisneyðarástands. Svona gerum við þetta:

1. *Dulritun alls disksins er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlegt öryggi gagnanna þinna. Ef tölvan þín týnist eða henni er stolið eru gögnin að fullu dulrituð með stöðluðu LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er blokkuð sjálfgefið, með nokkrum undantekningum: gátt 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin nafnþjóns tölvunnar á Docker-brúarvistfanginu (172.17.0.1), sem eru samþykktar frá einkavistfangasviðunum sem Docker úthlutar gámum sínum; og multicast DNS (gátt 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Þar ofan á heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP) og UPnP-leit. Jafnvel ssh er slökkt þar til þú kveikir á því í gegnum _Uppsetning > Öryggi > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningu með lykilorði og opnar aðeins þá gátt 22 (með hraðatakmörkun gegn brute force). Við læsum meira að segja Docker-aðganginum niður með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámarnir þínir verði óvart opnir út í heiminn.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er dreifing sem uppfærist stöðugt. Það þýðir að allir öryggisveikleikar sem uppgötvast og eru lagfærðir í einhverjum pakka verða fljótt fáanlegir til uppsetningar með `omarchy-update`. Þannig ertu alltaf að keyra nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy reiðir sig sjálfgefið eingöngu á pakka úr eigin core/extra/multilib hugbúnaðarsöfnum Arch (hugbúnaðarsöfnum Arch Linux ARM á ARM vélum) og sínu eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðja aðila, sækja úr AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn — eru varðir á bak við öflugan DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir framúrskarandi aðgengi.

## Að breyta lykilorðunum þínum

Þú ert með tvö lykilorð á dulritaðri uppsetningu: eitt sem opnar drifið við ræsingu og eitt sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau eins. _Uppfærsla > Lykilorð_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldast eins: það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt til að passa. Án dulritunar drifs breytir það aðeins innskráningarlykilorðinu þínu. Ef breyting rofnar skaltu keyra _Uppfærsla > Lykilorð_ aftur: það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í skjáhermi.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Fjarlægja > Verksmiðjuendurstilling_ í Omarchy-valmyndinni, skrifaðu `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það og endurræstu. Það þurrkar út alla notandareikninga og allt í `/home`, fleygir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar — nettengingar, host keys og allt. Það sem ræsist aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn sitt eigið nafn og lykilorð, sem opnar einnig drifið ef það er dulritað.

Það virkar með því að endurheimta grunnskyndimyndina sem uppsetningarforritið tekur, svo það er aðeins í boði á vélum sem settar eru upp af Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu í staðinn gera nýja uppsetningu frá grunni. Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Lykilorðalaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Uppsetning > Öryggi > Lykilorðalaust sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur** eða **Til frambúðar**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið upp þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að vakið er úr dvala sem fór yfir tímamörkin. Endurræsing tölvunnar endar hann snemma. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy endar allan tímabundinn aðgang áður en stuðningur hans við að renna út breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja annan aðgang; villa þýðir ekki að lykilorðalaus aðgangur sé óvirkur.

Vertu með augun opin fyrir þessu: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðalaus innskráning

Sumar vélar verða að ræsast án þess að neinn sé til staðar til að slá inn lykilorð disksins: fjarlæg vél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Uppsetning > Öryggi > Lykilorðalaus innskráning_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsist beint inn á skjáborðið þitt, fyrir **næstu ræsingu**, **næstu 3 ræsingar** eða **alltaf**. Þegar vakið er úr svefni hættir hún líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda.

## Secure Boot

Secure Boot fær tölvuna þína til að athuga að ræsiforritið og kjarninn séu undirrituð áður en hún ræsir þau. Sumir leikir þurfa það, eins og [Fortnite](26-gaming.md#fortnite). Það virkar á flestum Intel og AMD PC tölvum. Það er ekki í boði á ARM vélum (RTX Spark fartölvum, DGX Spark, Snapdragon fartölvum, Raspberry Pi), Mac tölvum, Steam Deck eða HP ZBook Ultra G3a 16. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

### Áður en þú byrjar

- Ef þú notar líka Windows með BitLocker skaltu [stöðva BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI stillingunum þínum.
- Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0** (oft kallað Intel PTT eða AMD fTPM) og **IOMMU** (Intel VT-d eða AMD-Vi).
- UEFI stillingarnar þínar verða að leyfa þér að hreinsa Secure Boot lyklana. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot ennþá.
- Auðveldasta leiðin er _Uppsetning > Öryggi > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki í boði á þessari uppsetningu.
- Keyrðu `omarchy-boot-backend` fyrst. Ef það segir `limine` verður þú að nota valmyndina, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri skyndimyndunum þínum og Windows gæti dottið af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.
- Svefndvali virkar ekki á meðan Secure Boot er virkt og sumar eldri skyndimyndir er ekki hægt að endurheimta.

### Að kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert er allt tilbúið. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklunum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsist. Annars skaltu endurræsa inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan, vista síðan og fara út.

3. Til baka í Omarchy skaltu kveikja á Secure Boot og endurræsa:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja aftur á því](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo skoðaðu handbók tölvunnar þinnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Hafðu Custom Mode áfram virkt. Ef skjárinn helst svartur við ræsingu eftir þetta á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hafðu **Enforce Secure Boot** virkt. |

### Windows og BitLocker

Ef þú notar líka Windows með BitLocker skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Áður en þú breytir einhverjum UEFI stillingum skaltu opna skjáhermi sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúin að kveikja aftur á BitLocker skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar þinnar og keyra þetta í skjáhermi stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Að slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Til baka í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja aftur á því](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | Secure Boot getur ekki hlaðið reklum sem tölvan þín byggði sjálf. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem varð eftir í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn og ekki haldið aftur af uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki í boði | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy-boot-rebuild` og endurræstu. |
| Villa um `immutable` lykil við skráningu | Fastbúnaðurinn þinn gæti hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| Villa um `extra signature` | Annað tól, eins og `sbctl sign`, undirritaði ræsiskrár Omarchy aftur. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem talin er upp á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir ræsiforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy-boot-rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Verksmiðjuendurstilling eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO undirritanir og Omarchy repo pakkann er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þennan líka og verður notaður til að koma hugsanlegum uppfærslum út óaðfinnanlega.

Þú getur fundið undirritunina fyrir hvaða ISO útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-skrár kínversku útgáfunnar byrja með `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
