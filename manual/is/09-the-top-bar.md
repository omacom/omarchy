# Efsta sláin

Ræman efst á skjánum þínum er efsta sláin. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og annars, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efsta sláin er hluti af Omarchy skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, spjöldin fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna passar hún fullkomlega við allt annað og þess vegna opnast spjald samstundis í stað þess að ræsa nýtt forrit.

## Hvað er á henni sjálfgefið

Efsta sláin skiptist í þrjá hluta:

- **Vinstri:** Omarchy merkið (sem opnar Omarchy valmyndina) og vinnusvæðavísarnir.
- **Miðja:** stöðu[vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og Omarchy uppfærslumerki.
- **Hægri:** kerfisbakinn (tákn frá forritum sem eru í gangi), lyklaborðsuppsetningin, umboð, bluetooth, hljóð, net, skjár og orka.

![Vinstri hluti efstu slárinnar: Omarchy merkið og vinnusvæðanúmerin](images/top-bar-left.webp)
![Miðhluti efstu slárinnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efstu slárinnar: bakkinn, síðan umboð, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Nokkur þeirra birtast aðeins þegar þau hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt meira en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy uppfærsla bíður.
- Myndavélargræja birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ græja birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum hver græja gerir eitthvað við vinstri, hægri og miðsmell, og nokkrar bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðhnapparnir eru þar sem mikið af því góða felst.

| Græja | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy valmynd | Ný útstöð | — |
| Vinnusvæði | Færa fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalssprettigluggi | Skipta um snið merkisins | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurnýja | Miðja: endurnýja |
| Veður | Veðurspársprettigluggi | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth spjald | Kveikja/slökkva á útvarpinu | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Orka | Orkuspjald | Kveikja/slökkva á rafhlöðuprósentu | — |
| Margmiðlun | Spila / gera hlé | Sprettigluggi með kápumynd | Miðja: næsta · skrun: fyrra/næsta |
| Umboð | Umboðaspjald | Ræsa umboðið þitt | Miðja: endurnýja notkun |
| Bakki | Sveima yfir til að sýna skúffuna | Hægri á örinni til að stjórna | — |
| Omarchy uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efstu slánni þinni úr kassanum. Margmiðlunargræjan (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemagræjan eru báðar innbyggðar en slökktar sjálfgefið. Bættu þeim við ef þú vilt þær, eins og lýst er undir [að endurraða slánni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efstu slánni opnar spjald, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsleiðsögn frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Orka |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Umboð |
| `Super + Ctrl + 1-9` | Kveikja/slökkva á n-ta spjaldinu í hægri hlutanum |

Bluetooth, Audio, Display og Power eru líka í Omarchy valmyndinni undir _Setup > Hardware_, og Wi-Fi undir _Setup > Network_, hvert þeirra á meðan táknið þess er á slánni.

Spjöldin eru ekki bara aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Audio** er með aðalrennu fyrir hljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Network** leitar að Wi-Fi, sýnir merkisstyrk, tengist og lætur þig velja DNS veitu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og rafhlöðustigum. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Power** sýnir hleðslu, stærð og heilsu rafhlöðunnar þinnar og hversu mikla rafhlöðu síðasti svefn notaði. Það teiknar síðustu 24 klukkustundir af rafhlöðustigi og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt tímanum þínum með kveikt á skjánum. Það takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis áfyllingu í 100% fyrir ferðalög), og skiptir um orkusnið (það man sérstakt val fyrir rafhlöðu og AC).
- **Display** sýnir einn skjá í einu, með birtu hans, textastærð, kvörðun, upplausn og endurnýjunartíðni. Með fleiri en einn skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Clock** opnar mánaðarnet með ISO vikunúmerum og skrefum milli mánaða.
- **World clock** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg skaltu smella á hana og segja hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist líka þangað, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á manneskjuhnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub auðkenni til að koma með andlitin þeirra með.

Hvert spjald tekur líka við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` stígur í næsta spjald og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum og sleppir bakkanum þar sem hann hefur ekkert spjald sjálfur. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tvær græjur í viðbót birtast á efstu slánni aðeins þegar þú hefur sett upp samsvarandi þjónustu úr _Install > Service_, og báðar gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale** spjaldið tengir og aftengir tailnetið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem netumferðin þín fer út um (bæði þínar eigin vélar og Mullvad svæði birtast á þeim lista).

Það vafrar líka um vélarnar þínar. Með eina valda sendir `s` skrár til hennar um Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP tölu vélarinnar, `n` nafn hennar og `d` fullt DNS nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn úr útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox** spjaldið sér um innskráningu, sýnir hversu mikið geymslupláss þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja aðra hvora þjónustuna tekur græjuna hennar aftur af efstu slánni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Audio á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknunum sínum á efstu slánni.

### Að tengja Bluetooth heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langur þrýstingur á afl- eða Bluetooth hnappinn þess þar til ljós blikkar.
2. Opnaðu Bluetooth spjaldið með `Super + Ctrl + B`. Það skannar um leið og það opnast. Ef slökkt er á Bluetooth skaltu kveikja á því í spjaldinu fyrst.
3. Finndu tækið undir _AVAILABLE_ og ýttu á _Pair_.

Það er það. Tækið færist upp í _CONNECTED_, og upp frá því tengist það aftur af sjálfu sér þegar kveikt er á því nálægt. Það helst í spjaldinu undir _PAIRED_ á meðan það er í burtu, þar sem þú getur _Connect_ það handvirkt, _Disconnect_ það, eða _Forget_ það til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast skaltu velja þau sem úttak í Audio spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Audio spjaldið skiptist í þrjá hluta:

- _OUTPUT_ er með hljóðstyrkinn og hvern stað sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá um HDMI, Bluetooth hátalara. Smelltu á einn til að senda allt þangað, þar á meðal það sem er þegar að spila. AirPods með hávaðadeyfingu sýna líka rafhlöðuna sína og þrjá hlustunarhami hér: _Noiseless_ lokar heiminum úti, _Adaptive_ aðlagast honum og _Transparent_ hleypir honum inn.
- _INPUT_ gerir það sama fyrir hljóðnema.
- _SOURCES_ listar hvert forrit sem er að gefa frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar í næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Úr útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort kveikt er á Bluetooth og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth útvarpið, munað eftir endurræsingar |
| `omarchy bluetooth scan` | Leita að tækjum nálægt |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa í næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir alveg að virka skaltu sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla klasið í miðjunni er vísagræjan. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vakandi, auk rauðra viðvarana á meðan lykilorðalaust sudo eða [lykilorðalaus innskráning](49-security.md#passwordless-login) er á. Þau lýsast upp þegar hamurinn er virkur og halda sig annars frá. Sveimaðu rétt við hliðina á þeim, þar sem óvirku merkin myndu sitja, og þau birtast dauf, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykilinn þess. Að smella á virkt merki slekkur á því aftur. Eitt til viðbótar er aðeins staða: fjarlotu merki lýsist rautt á meðan einhver er tengdur við þessa vél í gegnum gliff. Fjallað er um hamina sjálfa í [rofar](16-toggles-idle-screensaver.md).

Á meðan [Omarchy Dictation](15-text-extraction-dictation.md) er að hlusta birtist hljóðnemi á slánni. Smelltu á hann til að stöðva upptöku og líma textann.

Ef þú vilt frekar að þau séu alltaf sýnileg skaltu setja `alwaysShow` á `true` á `omarchy.indicators` færslunni í [stillingaskránni](#the-config-file). Og ef þér er aðeins umhugað um sum þeirra skaltu lista þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en eina vísagræju, svo mismunandi hlutar geta sýnt mismunandi undirmengi.

## Að endurraða slánni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa slána.** Gríptu í tóman blett á slánni um miðjuna og dragðu hann að annarri skjábrún, og sláin færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver græja aðlagast (lóðréttar slár falla til baka í þéttar táknmyndir eingöngu). Smellur-og-halda byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvöfaldur vinstri smellur á sama tóma rýmið til að skipta bakgrunni slárinnar úr gegnsæjum í glerkenndan í ógegnsæjan.
- **Færa græju.** Dragðu hvaða græju sem er til að endurraða henni eða kasta henni í annan hluta. Hinar græjurnar renna í sundur til að gera pláss þar sem hún mun lenda.

Miðja slárinnar er kassi: það sem er í honum helst miðjað sem einn hópur, og græjurnar beggja vegna við hann hanga á brúnum hans. Á meðan þú dregur græju sýnist kassinn sem útlína, eða lína þvert yfir slána þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka græjuna inn.

Græja sem þú vilt hafa nálægt en ekki alltaf í augsýn getur farið í skúffu bakkans: dragðu hana á bakkann, og skúffan opnast til að taka hana. Hún situr þar á eftir forritatáknunum, birtist alltaf þegar skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hennar er uppi. Dragðu hana aftur út á slána til að setja hana til baka.

Ef þú vilt frekar velja úr valmynd hefur _Appearance > Menu Bar_ staðsetninguna, og _Background_ velur hvernig sláin er teiknuð: _Opaque_, _Glassy_ (gegnsæ, með það sem er fyrir aftan hana óskýrt), eða _Clear_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja græju alfarið skaltu nota viðbótarskipanirnar. `omarchy plugin list` prentar hverja græju sem skelin þekkir með auðkenni hennar, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnaslá eða valmyndaslá

Þrjár græjur í viðbót eru innbyggðar og slökktar sjálfgefið, fyrir slá sem virkar eins og sú á tölvunni sem þú komst frá. Þær birtast á slá efst eða neðst.

| Græja | Hvað hún er | Kveikja á henni |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að færa fókus á hann, eða til að lágmarka þann sem þú ert í; miðsmellur lokar honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndaslá | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy valmyndin er ekki á slánni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndasláin koma líka lágmörkuðum gluggum til baka. Án hvorugs kemur dokka sem er slökkt út á meðan gluggi er lágmarkaður.

Omarchy valmyndin getur borið orð við hliðina á merkinu sínu, eins og Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Að fela slána

`Super + Shift + Space` kveikir og slekkur á slánni. Spjöld og flýtilyklar halda áfram að virka, þú færð bara punktana til baka. Það er líka í valmyndinni undir _Appearance > Menu Bar > Hide_.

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

Hver græja er ein færsla í einu af fimm uppsetningarfylkjunum, og stillingar hennar sitja innfelldar á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju slárinnar: allt í honum er miðjað á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga á hvorri hlið kassans, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en eina græju í `center` og þær miðjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju slárinnar.

Ein regla sem vert er að tileinka sér: **þegar þú átt þinn eigin `shell.json` er það sá sem telur**. Þar til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur græju, keyrir `omarchy bar`, eða breytir skránni sjálfur, átt þú hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar í skrána þína, svo nýjar sjálfgefnar græjur í framtíðarútgáfum Omarchy munu ekki birtast á slánni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu til baka hvenær sem þú vilt hreint borð.

Sama skrá geymir líka biðtíma þína á efsta stigi, utan `bar` lykilsins. Sjá [biðtíma](16-toggles-idle-screensaver.md#idle).
