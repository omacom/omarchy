# Efri stikan

Ræman efst á skjánum þínum er efri stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og fleira, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efri stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, sprettigluggana fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna fær hún þema sem passar fullkomlega við allt annað og þess vegna opnast spjald samstundis í stað þess að nýtt forrit ræsist.

## Hvað er á henni sjálfgefið

Efri stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vísar vinnusvæðanna.
- **Miðja:** stöðu[vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og Omarchy-uppfærslumerki.
- **Hægri:** kerfisbakinn (tákn frá forritum sem eru í gangi), lyklaborðsuppsetningin, agentar, bluetooth, hljóð, net, skjár og orka.

![Vinstri hluti efri stikunnar: Omarchy-merkið og númer vinnusvæðanna](images/top-bar-left.webp)
![Miðhluti efri stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efri stikunnar: bakkinn, síðan agentar, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Sum þeirra birtast aðeins þegar þau hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélagræja birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ græja birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum sérhver græja gerir eitthvað við vinstri, hægri og miðju smell, og nokkrar bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðju hnappurinn er þar sem mikið af því góða felst.

| Græja | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Beina að því vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Sprettigluggi með dagatali | Skipta um snið merkisins | Miðja: tímabeltisval |
| Heimsklukka | Spjald heimsklukku | Endurnýja | Miðja: endurnýja |
| Veður | Sprettigluggi með veðurspá | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Skipta um stöðu sendisins | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Orka | Orkuspjald | Skipta um prósentu rafhlöðunnar | — |
| Fjölmiðlar | Spila/setja á pásu | Sprettigluggi með forsíðumynd | Miðja: næsta · skrun: fyrra/næsta |
| Agentar | Agentaspjald | Ræsa agentinn þinn | Miðja: endurnýja notkun |
| Bakki | Sveifla til að afhjúpa skúffuna | Hægri á örina til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efri stikunni þinni úr kassanum. Fjölmiðlagræjan (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemagræjan eru báðar innbyggðar en sjálfgefið slökktar. Bættu þeim við ef þú vilt þær, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efri stikunni opnar spjald, sem er alvöru sprettigluggi með sleðum, listum og lyklaborðsstjórnun frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Hljóð, Skjár og Orka eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert eins lengi og táknið þess er á stikunni.

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalsleða fyrir hljóðstyrk, val fyrir útgangstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** skannar eftir Wi-Fi, sýnir merkjastyrk, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengja/aftengja og stöðu rafhlöðu. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Orka** sýnir hleðslu, stærð og heilsu rafhlöðunnar þinnar, og hve mikla rafhlöðu síðasti svefn notaði. Hún teiknar síðustu 24 klukkustundir af stöðu rafhlöðu og tíma á rafmagni (sveiflaðu yfir klukkustund til að sjá hvað hún notaði) ásamt skjátíma þínum. Hún takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis toppfyllingu í 100% fyrir ferðalög), og skiptir um orkusnið (hún man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, skala, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum á milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist líka þangað, sem kemur sér vel þegar þú ferðast. Sveiflaðu yfir borg og smelltu á persónuhnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub-auðkenni til að taka andlit þeirra með.

Sérhvert spjald tekur við lyklaborðinu jafnt sem músinni: örvarknapparnir færa, `Return` virkjar, `Tab` stígur til næsta spjalds og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum, sleppir bakkanum þar sem hann hefur ekkert spjald sitt eigið. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tvær græjur í viðbót birtast á efri stikunni aðeins þegar þú setur upp samsvarandi þjónustu frá _Setja upp > Þjónusta_, og báðar gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast á þeim lista).

Það skoðar líka vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn frá útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hve mikið geymslupláss þú hefur notað og listar skrár sem nýlega voru samstilltar.

Að fjarlægja hvora þjónustuna sem er tekur græju hennar aftur af efri stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknum sínum á efri stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langt ýtt á afl- eða Bluetooth-hnapp þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það skannar um leið og það opnast. Ef slökkt er á Bluetooth, kveiktu á því í spjaldinu fyrst.
3. Finndu tækið undir _Í BOÐI_ og ýttu á _Para_.

Það er allt. Tækið færist upp í _TENGT_, og upp frá því tengist það aftur af sjálfu sér þegar kveikt er á því nálægt. Það helst í spjaldinu undir _PARAÐ_ á meðan það er í burtu, þar sem þú getur _Tengt_ það handvirkt, _Aftengt_ það, eða _Gleymt_ því til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast, veldu þau sem útgang í Hljóðspjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóðspjaldið hefur þrjá hluta:

- _ÚTGANGUR_ hefur hljóðstyrkinn, og alla staði sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, líka það sem er þegar að spila. AirPods með hávaðadeyfingu sýna líka rafhlöðu sína og þrjá hlustunarhami hér: _Hávaðalaust_ útilokar heiminn, _Aðlagandi_ aðlagast honum, og _Gegnsætt_ hleypir honum inn.
- _INNTAK_ gerir það sama fyrir hljóðnema.
- _UPPSPRETTUR_ listar hvert forrit sem gefur frá sér hljóð núna með sínum eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar á næsta útgang, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá útstöðinni

| Skipun | Það sem hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort kveikt er á Bluetooth, og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-sendirinn, minntur á milli endurræsinga |
| `omarchy bluetooth scan` | Leita að tækjum nálægt |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hn appar spjaldsins |
| `omarchy audio output switch` | Hoppa á næsta útgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir að virka með öllu, sjá [bilanaleit](50-troubleshooting.md).

## Vísar

Litli klasinn í miðjunni er vísagræjan. Þetta eru stöðutákn fyrir hami sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vöku, auk rauðra viðvarana á meðan lykilorðalaust sudo eða [lykilorðalaus innskráning](49-security.md#passwordless-login) er á. Þau lýsast upp þegar hamurinn er virkur og halda sig annars fyrir utan. Sveiflaðu rétt við hliðina á þeim, þar sem óvirku myndu sitja, og þau dofna inn dauf, svo þú getur smellt á einn til að kveikja á honum án þess að þekkja flýtilykil hans. Að smella á virkan einn slekkur á honum aftur. Einn til viðbótar er aðeins staða: fjarfundur lýsist rauður á meðan einhver er tengdur við þessa vél í gegnum gliff. Hamirnir sjálfir eru fjallaðir um í [rofum](16-toggles-idle-screensaver.md).

Ef þú vilt frekar að þau séu alltaf sýnileg, stilltu `alwaysShow` á `true` á `omarchy.indicators` færslunni í [stillingaskránni](#the-config-file). Og ef þér er aðeins annt um sum þeirra, listaðu þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en eina vísagræju, svo mismunandi hlutar geta sýnt mismunandi undirhópa.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni í kringum miðjuna og dragðu hann að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og sérhver græja aðlagast (lóðréttar stikur falla aftur í þétt form með táknum eingöngu). Smellur-og-halda byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvísmelltu með vinstri á sama tóma rýmið til að skipta bakgrunni stikunnar á milli tærs, glerkennds og ógegnsæs.
- **Færa græju.** Dragðu hvaða græju sem er til að endurraða henni eða kasta henni í annan hluta. Hinar græjurnar renna í sundur til að búa til pláss þar sem hún mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjuð sem einn hópur, og græjurnar sitt hvoru megin við hann hanga af brúnum hans. Á meðan þú dregur græju sýnist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt inn í hann eða við hlið hans. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka græjuna inn.

Græja sem þú vilt hafa nálægt en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hana á bakkann, og skúffan opnast til að taka hana. Hún situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hennar er uppi. Dragðu hana aftur út á stikuna til að setja hana aftur.

Ef þú vilt frekar velja úr valmynd hefur _Útlit > Efri stika_ staðsetninguna, og _Bakgrunnur_ velur hvernig stikan er teiknuð: _Ógegnsæ_, _Glerkennd_ (gegnsæ, með það sem er fyrir aftan hana þokað), eða _Tær_.

Sömu hlutirnir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja græju alfarið, notaðu viðbótarskipanirnar. `omarchy plugin list` prentar sérhverja græju sem skelin þekkir með auðkenni hennar, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnastika eða valmyndastika

Þrjár græjur í viðbót eru innbyggðar og sjálfgefið slökktar, fyrir stiku sem virkar eins og sú á tölvunni sem þú komst frá. Þær sýnast á stiku efst eða neðst.

| Græja | Það sem hún er | Kveikja á henni |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að beina að honum, eða til að lágmarka þann sem þú ert í; miðjusmellur lokar honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndastika | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy-valmyndin er ekki á stikunni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy-útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndastikan koma líka lágmörkuðum gluggum aftur, svo með hvort sem er á geturðu slökkt á bryggjunni og samt lágmarkað.

Omarchy-valmyndin getur borið orð við hlið merkisins síns, svo sem Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Að fela stikuna

`Super + Shift + Space` skiptir stikunni af og á aftur. Spjöld og flýtilyklar virka áfram, þú færð bara punktana aftur. Það er líka í valmyndinni undir _Útlit > Efri stika > Fela_.

## Stillingaskráin

Allt er geymt í `~/.config/omarchy/shell.json`, undir `bar` lyklinum. Hér er stytt útgáfa:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Sérhver græja er ein færsla í einum af fimm uppsetningarfylkjunum, og stillingar hennar sitja innfelldar á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjuð á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga af hvorri hlið kassans, sem er hvernig klukkan helst dauðmiðjuð jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en eina græju í `center` og þær miðjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **þegar þú hefur þína eigin `shell.json`, er það hún sem telur**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur græju, keyrir `omarchy bar`, eða breytir skránni sjálfur, áttu hana. Omarchy sameinar ekki sjálfgefin gildi sín inn í skrána þína, svo nýjar sjálfgefnar græjur í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur uppsetninguna sem fylgdi aftur hvenær sem þú vilt hreint borð.

Sama skrá geymir líka aðgerðaleysistímana þína á efsta stigi, fyrir utan `bar` lykilinn. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
