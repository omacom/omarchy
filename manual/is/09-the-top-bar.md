# Efri stikan

Röndin efst á skjánum þínum er efri stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og annars, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það er þess virði að vita hvað öll þessi litlu tákn gera.

Efri stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, sprettiglugga fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna þemast hún fullkomlega með öllu öðru og þess vegna opnast spjald samstundis í stað þess að ræsa nýtt forrit.

## Hvað er á henni sjálfgefið

Efri stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vinnusvæðavísarnir.
- **Miðja:** stöðu[vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og Omarchy-uppfærslumerki.
- **Hægri:** kerfisbakki (tákn frá forritum í gangi), lyklaborðsuppsetning, umboðar, bluetooth, hljóð, net, skjár og rafmagn. Þegar nokkrir [deila tölvunni](49-security.md#sharing-a-computer) er tákn í endanum til að skipta á milli þeirra.

![Vinstri hluti efri stikunnar: Omarchy-merkið og vinnusvæðanúmerin](images/top-bar-left.webp)
![Miðhluti efri stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efri stikunnar: bakkinn, síðan umboðar, bluetooth, hljóð, skjár, net og rafmagn](images/top-bar-right.webp)

Nokkur þeirra birtast aðeins þegar þau hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélagræja birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ græja birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum hver græja gerir eitthvað við vinstri, hægri og miðju smell, og nokkrar svara skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðju hnappurinn eru þar sem mikið af því góða felst.

| Græja | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Færa fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalssprettigluggi | Skipta um snið merkisins | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurnýja | Miðja: endurnýja |
| Veður | Veðurspássprettigluggi | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntakshljóðstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Skipta um stöðu útvarpsins | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Rafmagn | Rafmagnsspjald | Skipta um sýn á rafhlöðuprósentu | — |
| Margmiðlun | Spila/setja á pásu | Sprettigluggi með plötuumslagi | Miðja: næsta · skrun: fyrra/næsta |
| Umboðar | Umboðaspjald | Ræsa umboðinn þinn | Miðja: endurnýja notkun |
| Bakki | Fara með bendil yfir til að sýna skúffuna | Hægrismella á örvatáknið til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki allt í þeirri töflu er á efri stikunni þinni úr kassanum. Margmiðlunargrejan (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemagræjan eru báðar innbyggðar en slökktar sjálfgefið. Bættu þeim við ef þú vilt þær, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efri stikunni opnar spjald, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsleiðsögn frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Rafmagn |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Umboðar |
| `Super + Ctrl + 1-9` | Skipta um stöðu n-ta spjaldsins í hægri hlutanum |

Bluetooth, Hljóð, Skjár og Rafmagn eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert þeirra á meðan táknið þess er á stikunni.

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalhljóðstyrksrennu, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** skannar eftir Wi-Fi, sýnir merkisstyrk, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengja/aftengja og rafhlöðustigum. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Rafmagn** sýnir hleðslu rafhlöðunnar þinnar, stærð og heilsu, og hve mikla rafhlöðu síðasti svefn notaði. Það teiknar síðustu 24 klukkustundir rafhlöðustigs og tíma á rafmagni (færðu bendil yfir klukkustund til að sjá hvað hún notaði) ásamt skjátímanum þínum. Það takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis toppfyllingu í 100% fyrir ferðalög), og skiptir um rafmagnssnið (það man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, kvarða, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum þeirra: dragðu einn við hlið annars til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Færðu bendil yfir borg og smelltu á manneskju-hnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub-auðkenni til að fá andlit þeirra með.

Hvert spjald tekur við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` stígur í næsta spjald og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum, og sleppir bakkanum þar sem hann hefur ekkert spjald sjálfur. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tvær græjur til viðbótar birtast á efri stikunni aðeins þegar þú setur upp samsvarandi þjónustu úr _Setja upp > Þjónusta_, og báðar gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgangshnút, vél sem netumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast á þeim lista).

Það skoðar líka vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn frá útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hve mikið geymslurými þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja aðra hvora þjónustuna tekur græju hennar aftur af efri stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknum sínum á efri stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langur þrýstingur á afl- eða Bluetooth-hnappinn þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það skannar um leið og það opnast. Ef Bluetooth er slökkt, kveiktu á því í spjaldinu fyrst.
3. Finndu tækið undir _TILTAKT_ og ýttu á _Para_.

Það er það. Tækið færist upp í _TENGT_, og upp frá því tengist það aftur af sjálfu sér þegar kveikt er á því nálægt. Það helst í spjaldinu undir _PÖRUÐ_ á meðan það er í burtu, þar sem þú getur _Tengt_ það handvirkt, _Aftengt_ það eða _Gleymt_ því til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast, veldu þau sem úttak í Hljóð-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóð-spjaldið hefur þrjá hluta:

- _ÚTTAK_ hefur hljóðstyrkinn, og hvern stað sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar með talið það sem er þegar að spila. AirPods með hávaðaeyðingu sýna líka rafhlöðu sína og þrjá hlustunarhami hér: _Hljóðlaust_ lokar heiminn úti, _Aðlagandi_ aðlagast honum og _Gagnsætt_ hleypir honum inn.
- _INNTAK_ gerir það sama fyrir hljóðnema.
- _UPPSPRETTUR_ listar hvert forrit sem er að gefa frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar í næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort Bluetooth er kveikt, og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-útvarpið, munað yfir endurræsingar |
| `omarchy bluetooth scan` | Leita að tækjum nálægt |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappa spjaldsins |
| `omarchy audio output switch` | Hoppa í næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir að virka alveg, sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla klösinn í miðjunni er vísagræjan. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vakandi, auk viðvarana, rauðar í flestum þemum, á meðan lykilorðalaust sudo eða [innskráning án lykilorðs](49-security.md#passwordless-login) er virk. Þau lýsast þegar hamurinn er virkur og halda sig annars til hlés. Færðu bendil rétt við hlið þeirra, þar sem óvirku myndu sitja, og þau birtast dauf, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykilinn þess. Að smella á virkt eitt slekkur á því aftur. Eitt til viðbótar er aðeins staða: fjarlotu lýsist rautt á meðan einhver er tengdur við þessa vél í gegnum gliff. Hömunum sjálfum er lýst í [rofum](16-toggles-idle-screensaver.md).

Á meðan [Omarchy Dictation](15-text-extraction-dictation.md) er að hlusta birtist hljóðnemi á stikunni. Smelltu á hann til að stöðva upptöku og líma textann.

Ef þú vilt frekar að þau séu alltaf sýnileg, stilltu `alwaysShow` á `true` á `omarchy.indicators` færslunni í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um sum þeirra, listuðu þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en eina vísagræju, svo mismunandi hlutar geta sýnt mismunandi hlutmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni í kringum miðjuna og dragðu hann í átt að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver græja aðlagast (lóðréttar stikur falla til baka í þétt táknform eingöngu). Smellur-og-hald byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvísmelltu með vinstri á sama tóma rýmið til að skipta bakgrunni stikunnar frá glærum til glerkennds til ógegnsæs.
- **Færa græju.** Dragðu hvaða græju sem er til að endurraða henni eða kasta henni í annan hluta. Hinar græjurnar renna í sundur til að gera pláss þar sem hún mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjað sem einn hópur, og græjurnar hvoru megin við hann hanga á brúnum hans. Á meðan þú dregur græju sýnist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt inn í hann eða við hlið hans. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka græjuna inn.

Græja sem þú vilt hafa nálægt en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hana á bakkann, og skúffan opnast til að taka við henni. Hún situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hennar er uppi. Dragðu hana aftur út á stikuna til að setja hana aftur.

Ef þú vilt frekar velja úr valmynd hefur _Útlit > Valmyndarstika_ staðsetninguna, og _Bakgrunnur_ velur hvernig stikan er teiknuð: _Ógegnsær_, _Glerkenndur_ (gegnsær, með það sem er á bak við hann þokað), eða _Glær_.

Sömu hlutirnir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja græju alveg, notaðu viðbótaskipanirnar. `omarchy plugin list` prentar hverja græju sem skelin þekkir með auðkenni hennar, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnastika eða valmyndarstika

Þrjár græjur til viðbótar eru innbyggðar og slökktar sjálfgefið, fyrir stiku sem virkar eins og sú á tölvunni sem þú komst frá. Þær sýnast á stiku efst eða neðst.

| Græja | Hvað það er | Kveikja á því |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að færa fókus á hann, eða til að lágmarka þann sem þú ert í; miðjusmellur lokar honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndarstika | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy-valmyndin er ekki á stikunni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy-útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndarstikan koma líka lágmörkuðum gluggum aftur. Án hvorugs kemur slökkt dock fram á meðan gluggi er lágmarkaður.

Omarchy-valmyndin getur borið orð við hlið merkisins síns, eins og Start:

```bash
omarchy bar set omarchy.menu label Start
```

Valmyndin opnast í miðjum skjánum. Til að láta hana opnast við hnappinn sinn í staðinn, eins og upphafsvalmynd gerir:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Að fela stikuna

`Super + Shift + Space` skiptir stikunni af og aftur á. Spjöld og flýtilyklar halda áfram að virka, þú færð bara punktana aftur. Það er líka í valmyndinni undir _Útlit > Valmyndarstika > Fela_.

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

Hver græja er ein færsla í einu af fimm uppsetningarfylkjunum, og stillingar hennar sitja innfelldar á þeirri færslu. Það er engin aðskilin stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir í) og `verticalFormat` klukkunar lifa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjað á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga hvoru megin við kassann, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en eina græju í `center` og þær miðjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **þegar þú hefur þitt eigið `shell.json`, er það það sem telur**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur græju, keyrir `omarchy bar`, eða breytir skránni sjálfur, áttu hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar inn í skrána þína, svo nýjar sjálfgefnar græjur í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu aftur hvenær sem þú vilt hreint borð.

Sama skrá geymir líka aðgerðaleysistíma þína á efsta stigi, utan `bar` lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
