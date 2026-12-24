# Efri stikan

Ræman efst á skjánum þínum er efri stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og fleira, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efri stikan er hluti af Omarchy skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, sprettiglugga fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna fellur hún fullkomlega að öllu öðru og þess vegna opnast spjald samstundis í stað þess að nýtt forrit ræsist.

## Hvað er á henni sjálfgefið

Efri stikan hefur þrjá hluta:

- **Vinstri:** Omarchy merkið (sem opnar Omarchy valmyndina) og vísarnir fyrir vinnusvæði.
- **Miðja:** stöðuvísarnir [vísar](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og merki um Omarchy uppfærslu.
- **Hægri:** kerfisbakinn (tákn frá forritum sem eru í gangi), lyklaborðsuppsetningin, agents, bluetooth, hljóð, net, skjár og orka.

![Vinstri hluti efri stikunnar: Omarchy merkið og númer vinnusvæðanna](images/top-bar-left.webp)
![Miðhluti efri stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efri stikunnar: bakinn, síðan agents, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Nokkrir þeirra birtast aðeins þegar þeir hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur sett upp fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy uppfærsla bíður.
- Myndavélarhluti birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ hluti birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum hver einasti hluti gerir eitthvað við vinstri, hægri og miðjusmell, og nokkrir bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðjuhnappurinn er þar sem mikið af því góða felst.

| Hluti | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy valmynd | Ný skipanalína | — |
| Vinnusvæði | Beina að því vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Sprettigluggi dagatals | Skipta um snið merkingarinnar | Miðja: tímabeltisval |
| Heimsklukka | Spjald heimsklukku | Endurnýja | Miðja: endurnýja |
| Veður | Sprettigluggi veðurspár | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth spjald | Kveikja eða slökkva á útvarpinu | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Orka | Orkuspjald | Skipta um prósentu rafhlöðunnar | — |
| Margmiðlun | Spila/setja á pásu | Sprettigluggi með forsíðumynd | Miðja: næsta · skrun: fyrra/næsta |
| Agents | Agents spjald | Ræsa agentinn þinn | Miðja: endurnýja notkun |
| Bakki | Sveima til að opna skúffuna | Hægri á örinni til að stjórna | — |
| Omarchy uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efri stikunni þinni úr kassanum. Margmiðlunarhlutinn (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemahlutinn eru báðir innbyggðir en slökktir sjálfgefið. Bættu þeim við ef þú vilt þá, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efri stikunni opnar spjald, sem er alvöru sprettigluggi með sleðum, listum og lyklaborðsleiðsögn frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 pixla tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Orka |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Skipta um n-ta spjaldið í hægri hlutanum |

Spjöldin eru ekki bara aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalsleða fyrir hljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** leitar að Wi-Fi, sýnir merkisstyrk, tengist og leyfir þér að velja DNS þjónustu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og rafhlöðustöðu. Pörun nýs tækis er fjallað um undir [hljóði og Bluetooth](#sound-and-bluetooth).
- **Orka** sýnir hleðslu rafhlöðunnar þinnar, stærð og heilsu, og hversu mikla rafhlöðu síðasti svefn notaði. Hún teiknar síðustu 24 klukkustundir rafhlöðustöðu og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt skjátímanum þínum. Hún takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis fyllingu upp í 100% fyrir ferðalög), og skiptir um orkusnið (hún man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, kvörðun, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO vikunúmerum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á manneskju hnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub auðkenni til að koma með andlitin þeirra líka.

Hvert spjald tekur líka við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` stígur í næsta spjald, og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum, og sleppir bakkanum þar sem hann hefur ekkert spjald sjálfur. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tveir hlutir í viðbót birtast á efri stikunni aðeins þegar þú setur upp samsvarandi þjónustu úr _Install > Service_, og báðir gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale** spjaldið tengir og aftengir tailnetið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur exit node, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad svæði birtast í þeim lista).

Það vafrar líka um vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP tölu vélarinnar, `n` nafn hennar og `d` fullt DNS nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hlutur úr skipanalínunni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox** spjaldið sér um innskráningu, sýnir hversu mikið geymslurými þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja aðra hvora þjónustuna tekur hluta hennar aftur af efri stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka úr táknum sínum á efri stikunni.

### Að tengja Bluetooth heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langur þrýstingur á afl- eða Bluetooth hnappinn þess þar til ljós blikkar.
2. Opnaðu Bluetooth spjaldið með `Super + Ctrl + B`. Það leitar um leið og það opnast. Ef Bluetooth er slökkt, kveiktu á því í spjaldinu fyrst.
3. Finndu tækið undir _AVAILABLE_ og ýttu á _Pair_.

Það er það. Tækið færist upp í _CONNECTED_, og upp frá því tengist það aftur af sjálfu sér þegar kveikt er á því nálægt. Það er áfram í spjaldinu undir _PAIRED_ á meðan það er í burtu, þar sem þú getur _Connect_ það handvirkt, _Disconnect_ það, eða _Forget_ það til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast, veldu þau sem úttak í Hljóðspjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóðspjaldið hefur þrjá hluta:

- _OUTPUT_ hefur hljóðstyrkinn, og hvern stað sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth hátalara. Smelltu á einn til að senda allt þangað, þar á meðal það sem er þegar að spila.
- _INPUT_ gerir það sama fyrir hljóðnema.
- _SOURCES_ listar hvert forrit sem er að gefa frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar í næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá skipanalínunni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort Bluetooth er kveikt, og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth útvarpið, munað á milli endurræsinga |
| `omarchy bluetooth scan` | Leita að tækjum nálægt |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa í næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir að virka alveg, sjá [bilanaleit](50-troubleshooting.md).

## Vísar

Litla klasið í miðjunni er vísahlutinn. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminningu](13-reminders.md) í biðröð, virka skjáupptöku og að halda vakandi, auk rauðra viðvarana á meðan lykilorðalaust sudo eða [lykilorðalaus innskráning](49-security.md#passwordless-login) er kveikt. Þau lýsast upp þegar hamurinn er virkur og halda sig annars frá. Sveimaðu rétt við hliðina á þeim, þar sem óvirku myndu sitja, og þau birtast dimmuð, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykilinn þess. Að smella á virkt eitt slekkur á því aftur. Eitt til viðbótar er aðeins staða: fjartenging lýsist rauð á meðan einhver er tengdur við þessa vél í gegnum gliff. Hömunum sjálfum er fjallað um í [rofunum](16-toggles-idle-screensaver.md).

Ef þú vilt frekar að þau séu alltaf sýnileg, settu `alwaysShow` á `true` á `omarchy.indicators` færsluna í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um sum þeirra, listaðu þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en einn vísahluta, svo mismunandi hlutar geta sýnt mismunandi hlutmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni í kringum miðjuna og dragðu hann að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og sérhver hluti aðlagast (lóðréttar stikur falla til baka í þéttar myndir með aðeins táknum). Smellur-og-hald byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvísmelltu með vinstri á sama tóma rýmið til að skipta bakgrunni stikunnar úr gegnsæjum í glerkenndan í ógegnsæjan.
- **Færa hluta.** Dragðu hvaða hluta sem er til að endurraða honum eða kasta honum í annan hluta. Hinir hlutirnir renna í sundur til að gera pláss þar sem hann mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjuð sem einn hópur, og hlutirnir sitt hvoru megin við hann hanga á brúnum hans. Á meðan þú dregur hluta sýnist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka hlutann inn.

Hluta sem þú vilt hafa nálægt en ekki alltaf í augsýn má setja í skúffu bakkans: dragðu hann á bakkann, og skúffan opnast til að taka hann. Hann situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hans er uppi. Dragðu hann aftur út á stikuna til að setja hann til baka.

Ef þú vilt frekar velja úr valmynd, þá hefur _Appearance > Menu Bar_ staðsetninguna, og _Background_ velur hvernig stikan er teiknuð: _Opaque_, _Glassy_ (gegnsæ, með það sem er fyrir aftan þokað), eða _Clear_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja hluta alveg, notaðu plugin skipanirnar. `omarchy plugin list` prentar hvern hluta sem skelin þekkir með auðkenni hans, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Að fela stikuna

`Super + Shift + Space` skiptir stikunni af og aftur á. Spjöld og flýtilyklar virka áfram, þú færð bara pixlana til baka. Það er líka í valmyndinni undir _Appearance > Menu Bar > Hide_.

## Stillingaskráin

Allt þetta er geymt í `~/.config/omarchy/shell.json`, undir `bar` lyklinum. Hér er stytt útgáfa:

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

Sérhver hluti er ein færsla í einum af fimm uppsetningarfylkjunum, og stillingar hans sitja innfelldar á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjuð á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga sitt hvoru megin við kassann, sem er hvernig klukkan helst dauðmiðjuð jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en einn hluta í `center` og þeir eru miðjuðir saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **um leið og þú hefur þína eigin `shell.json`, þá er það hún sem gildir**. Þangað til þú aðlagar eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur hluta, keyrir `omarchy bar`, eða breytir skránni sjálfur, áttu hana. Omarchy blandar ekki sjálfgefnum stillingum sínum inn í skrána þína, svo nýir sjálfgefnir hlutir í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu til baka hvenær sem þú vilt hreint borð.

Sama skrá heldur líka aðgerðaleysis tímunum þínum á efsta stigi, utan `bar` lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
