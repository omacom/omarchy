# Efsta stikan

Röndin meðfram efsta hluta skjásins þíns er efsta stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og fleira, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Þetta er eini hluti skjáborðsins sem er alltaf á skjánum, svo það er þess virði að vita hvað öll þessi litlu tákn gera.

Efsta stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, spjöldin fyrir hljóðstyrk og birtustig og læsiskjáinn. Þess vegna fellur hún fullkomlega að öllu öðru og þess vegna opnast spjald samstundis í stað þess að ræsa nýtt forrit.

## Hvað er á henni sjálfgefið

Efsta stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vísarnir fyrir vinnusvæði.
- **Miðja:** stöðuvísarnir [vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og merki fyrir Omarchy-uppfærslu.
- **Hægri:** kerfisbakki (tákn frá forritum sem eru í gangi), lyklaborðsuppsetningin, umboðsmenn, bluetooth, hljóð, net, skjár og orka.

![Vinstri hluti efstu stikunnar: Omarchy-merkið og númer vinnusvæðanna](images/top-bar-left.webp)
![Miðhluti efstu stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efstu stikunnar: bakki, síðan umboðsmenn, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Nokkur þeirra birtast aðeins þegar þau hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt meira en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélargræja birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ græja birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum hver græja gerir eitthvað við vinstri, hægri og miðsmell, og nokkrar bregðast við skrun. Þetta er hlutinn sem fólk missir af: hægri og miðhnapparnir eru þar sem mikið af því góða felst.

| Græja | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný skel | — |
| Vinnusvæði | Færa fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalsspjald | Skipta um snið merkingar | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurnýja | Miðja: endurnýja |
| Veður | Veðurspásapjald | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Kveikja/slökkva á útvarpinu | — |
| Skjár | Skjáspjald | — | Skrun: birtustig |
| Orka | Orkusjald | Kveikja/slökkva á prósentu rafhlöðu | — |
| Miðlar | Spila/setja á pásu | Spjald fyrir kápu | Miðja: næsta · skrun: fyrra/næsta |
| Umboðsmenn | Umboðsmannaspjald | Ræsa umboðsmanninn þinn | Miðja: endurnýja notkun |
| Bakki | Sveima til að sýna skúffuna | Hægri á örin til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efstu stikunni þinni úr kassanum. Miðlagræjan (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemagræjan eru báðar innbyggðar en slökktar sjálfgefið. Bættu þeim við ef þú vilt þær, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efstu stikunni opnar spjald, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsleiðsögn frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Orka |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Umboðsmenn |
| `Super + Ctrl + 1-9` | Kveikja/slökkva á n-ta spjaldinu í hægri hlutanum |

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalrennu fyrir hljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** leitar að Wi-Fi, sýnir merkjastyrk, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og rafhlöðustigum. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Orka** sýnir hleðslu rafhlöðunnar þinnar, stærð og heilsu, og hversu mikla rafhlöðu síðasti svefn notaði. Það teiknar síðustu 24 klukkustundir rafhlöðustigs og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt skjátímanum þínum. Það takmarkar líka hleðslu til að hlífa rafhlöðunni (með einnar skiptis uppfyllingu í 100% fyrir þegar þú ferðast), og skiptir um orkusnið (það man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtustigi hans, textastærð, kvarða, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu einhvers staðar á öðru tímabelti og kerfisklukkan færist líka þangað, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á persónuhnappinn til að segja hver býr þar: venjuleg nöfn, eða `@` GitHub-auðkenni til að koma með andlitin þeirra.

Hvert spjald tekur líka við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` stígur í næsta spjald, og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum, og sleppir bakkanum þar sem hann hefur ekkert spjald sitt eigið. Svo númerið samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tvær græjur til viðbótar birtast á efstu stikunni aðeins þegar þú setur upp samsvarandi þjónustu frá _Install > Service_, og báðar gera meira en að tilkynna stöðu. Sjá [verslunarforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast í þeim lista).

Það skoðar líka vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn frá skelinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hversu mikið geymslupláss þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja hvora þjónustuna tekur græju hennar aftur af efstu stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknum sínum á efstu stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er yfirleitt langur þrýstingur á afl- eða Bluetooth-hnappinn þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það leitar um leið og það opnast. Ef Bluetooth er slökkt, kveiktu á því í spjaldinu fyrst.
3. Finndu tækið undir _AVAILABLE_ og ýttu á _Pair_.

Það er það. Tækið færist upp í _CONNECTED_, og upp frá því tengist það aftur sjálft þegar kveikt er á því í nágrenninu. Það er áfram í spjaldinu undir _PAIRED_ á meðan það er í burtu, þar sem þú getur _Connect_ það handvirkt, _Disconnect_ það, eða _Forget_ það til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast, veldu þau sem úttak í Hljóð-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóð-spjaldið hefur þrjá hluta:

- _OUTPUT_ hefur hljóðstyrkinn, og alla staði sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar með talið það sem er þegar að spila.
- _INPUT_ gerir það sama fyrir hljóðnema.
- _SOURCES_ listar hvert forrit sem er að gefa frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta restina. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar á næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá skipanalínunni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort Bluetooth er kveikt, og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-útvarpið, munað yfir endurræsingar |
| `omarchy bluetooth scan` | Leita að tækjum í nágrenninu |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa á næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir alveg að virka, sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla klösinn í miðjunni er vísagræjan. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í röð, virk skjáupptaka og halda vakandi, auk rauðra viðvarana á meðan lykilorðalaust sudo eða [lykilorðalaus innskráning](49-security.md#passwordless-login) er kveikt. Þau lýsast upp þegar hamurinn er virkur og halda sig annars frá. Sveimaðu rétt við hliðina á þeim, þar sem óvirku myndu sitja, og þau birtast dauf, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykil þess. Að smella á virkt slökktur á því aftur. Eitt til viðbótar er aðeins staða: fjartenging lýsist rauð á meðan einhver er tengdur við þessa vél í gegnum gliff. Fjallað er um hamina sjálfa í [rofar](16-toggles-idle-screensaver.md).

Ef þú vilt frekar að þau séu alltaf sýnileg, settu `alwaysShow` á `true` á `omarchy.indicators` færslunni í [stillingaskránni](#the-config-file). Og ef þér er aðeins sama um sum þeirra, listaðu þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en eina vísagræju, svo mismunandi hlutar geti sýnt mismunandi undirmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni í kringum miðjuna og dragðu hana að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver græja aðlagast (lóðréttar stikur falla til baka í þétt form með aðeins táknum). Smellur-og-hald byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvöfaldur vinstri smellur á sama tóma rýmið til að skipta bakgrunni stikunnar frá gegnsæjum yfir í glerkenndan yfir í ógegnsæjan.
- **Færa græju.** Dragðu hvaða græju sem er til að endurraða henni eða kasta henni í annan hluta. Hinar græjurnar renna í sundur til að búa til pláss þar sem hún mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjuð sem einn hópur, og græjurnar beggja vegna við hann hanga á brúnum hans. Á meðan þú dregur græju sýnist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka græjuna inn.

Græja sem þú vilt hafa nálægt en ekki alltaf í augsýn getur farið í skúffu bakkans: dragðu hana á bakkann, og skúffan opnast til að taka hana. Hún situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hennar er uppi. Dragðu hana aftur út á stikuna til að setja hana til baka.

Ef þú vilt frekar velja úr valmynd, þá hefur _Appearance > Menu Bar_ staðsetninguna, og _Bar Background_ velur hvernig stikan er teiknuð: _Opaque Bar_, _Glassy Bar_ (gagnsæ, með það sem er á bak við hana óskýrt), eða _Clear Bar_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja græju alveg, notaðu viðbótarskipanirnar. `omarchy plugin list` prentar hverja græju sem skelin þekkir með auðkenni sínu, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Að fela stikuna

`Super + Shift + Space` skiptir stikunni af og aftur á. Spjöld og flýtilyklar virka áfram, þú færð bara punktana til baka. Það er líka í valmyndinni undir _Appearance > Menu Bar > Hide Bar_.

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

Hver græja er ein færsla í einum af fimm uppsetningarflylkjunum, og stillingar hennar sitja innfellt á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir yfir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjuð á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga á hvorri hlið kassans, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en eina græju í `center` og þær miðjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem er þess virði að tileinka sér: **þegar þú átt þína eigin `shell.json`, þá er það hún sem gildir**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur græju, keyrir `omarchy bar`, eða breytir skránni sjálf/ur, átt þú hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar inn í skrána þína, svo nýjar sjálfgefnar græjur í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu til baka hvenær sem þú vilt hreint borð.

Sama skrá heldur líka iðjutímum þínum á efsta stigi, utan `bar` lykilsins. Sjá [iðja](16-toggles-idle-screensaver.md#idle).
