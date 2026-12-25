# Efri stikan

Röndin efst á skjánum þínum er efri stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og fleira, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efri stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, spjöldin fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna passar hún fullkomlega við allt annað hvað þema varðar og þess vegna opnast spjald samstundis í stað þess að nýtt forrit ræsist.

## Hvað er á henni sjálfgefið

Efri stikan skiptist í þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vinnusvæðavísarnir.
- **Miðja:** stöðu[vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og Omarchy-uppfærslumerki.
- **Hægri:** kerfisbakinn (tákn frá forritum í gangi), lyklaborðsuppsetningin, umboð, Bluetooth, hljóð, net, skjár og afl.

![Vinstri hluti efri stikunnar: Omarchy-merkið og tölur vinnusvæðanna](images/top-bar-left.webp)
![Miðhluti efri stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efri stikunnar: bakkinn, síðan umboð, Bluetooth, hljóð, skjár, net og afl](images/top-bar-right.webp)

Nokkrir þeirra birtast aðeins þegar þeir hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur sett upp fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélaríhlutur birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og litmettun fyrir myndina hennar.
- Shure MV7+-íhlutur birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum sérhver íhlutur gerir eitthvað við vinstri, hægri og miðju smell, og nokkrir bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðju hnappurinn er þar sem mikið af góðu efninu felur sig.

| Íhlutur | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Færa fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalsspjald | Víxla sniði merkisins | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurnýja | Miðja: endurnýja |
| Veður | Veðurspárspjald | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Víxla sendinum | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Afl | Aflspjald | Víxla rafhlöðuprósentunni | — |
| Margmiðlun | Spila/setja í bið | Spjald með umslagsmynd | Miðja: næsta · skrun: fyrra/næsta |
| Umboð | Umboðaspjald | Ræsa umboðinn þinn | Miðja: endurnýja notkun |
| Bakki | Sveima til að sýna skúffuna | Hægri á örina til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efri stikunni þinni úr kassanum. Margmiðlunaríhluturinn (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemaíhluturinn eru bæði innbyggð en sjálfgefið slökkt. Bættu þeim við ef þú vilt þá, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Þegar þú smellir á tákn á efri stikunni opnast spjald, sem er alvöru spjald með sleðum, listum og lyklaborðsleiðsögn frekar en verkfæravísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Afl |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Umboð |
| `Super + Ctrl + 1-9` | Víxla n-ta spjaldinu í hægri hlutanum |

Bluetooth, Hljóð, Skjár og Afl eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert þeirra svo lengi sem táknið þess er á stikunni.

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalsleða fyrir hljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** leitar að Wi-Fi, sýnir styrk merkis, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og stigum rafhlöðu. Pörun nýs tækis er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Afl** sýnir hleðslu, stærð og heilsu rafhlöðunnar þinnar, og hversu mikla rafhlöðu síðasti svefn notaði. Það teiknar síðustu 24 klukkustundir rafhlöðustigs og tíma á afli (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt skjátímanum þínum. Það takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis toppfyllingu í 100% fyrir þegar þú ferðast), og skiptir um aflsnið (það man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, kvarða, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum sínum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Víkka og Spegla. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikutölum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig deginum hennar vindur fram. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu einhvers staðar á öðru tímabelti og kerfisklukkan færist líka þangað, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á persónuhnappinn til að segja hver býr þar: ber nöfn, eða `@` GitHub-auðkenni til að koma með andlit þeirra með.

Sérhvert spjald tekur við lyklaborðinu jafnt sem músinni: örvarnar hreyfast, `Return` virkjar, `Tab` stígur á næsta spjald og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum, og sleppir bakkanum þar sem hann hefur ekkert spjald sitt eigið. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tveir íhlutir í viðbót birtast á efri stikunni aðeins þegar þú setur upp samsvarandi þjónustu frá _Setja upp > Þjónusta_, og báðir gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast á þeim lista).

Það skoðar líka vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendingarhnappur á hverri vélaröð, ef þú kýst frekar að smella. Sama hluturinn frá útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hversu mikið geymslurými þú hefur notað og listar nýlega samstilltar skrár.

Þegar önnur hvor þjónustan er fjarlægð fer íhluturinn hennar aftur af efri stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknum sínum á efri stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langur þrýstingur á afl- eða Bluetooth-hnappinn þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það leitar um leið og það opnast. Ef slökkt er á Bluetooth skaltu kveikja á því á spjaldinu fyrst.
3. Finndu tækið undir _TILTÆK_ og ýttu á _Para_.

Það er það. Tækið færist upp í _TENGD_, og upp frá því tengist það aftur sjálfkrafa þegar kveikt er á því í nágrenninu. Það helst á spjaldinu undir _PÖRUÐ_ á meðan það er í burtu, þar sem þú getur _Tengt_ það handvirkt, _Aftengt_ það eða _Gleymt_ því til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast skaltu velja þau sem úttak á Hljóð-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóðspjaldið hefur þrjá hluta:

- _ÚTTAK_ hefur hljóðstyrkinn, og sérhvern stað sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar með talið það sem er þegar að spila.
- _INNTAK_ gerir það sama fyrir hljóðnema.
- _UPPSPRETTUR_ listar sérhvert forrit sem er að gefa frá sér hljóð núna með hljóðstyrk sinn eigin, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta afganginn. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður hreyfist í fínni skrefum. `Shift + Mute` hoppar á næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort kveikt er á Bluetooth, og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-sendirinn, minnt á milli endurræsinga |
| `omarchy bluetooth scan` | Leita að tækjum í nágrenninu |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa á næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir að virka alveg, sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla þyrpingin í miðjunni er vísaíhluturinn. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vakandi, auk rauðra viðvarana á meðan aðgangsorðalaust sudo eða [aðgangsorðalaus innskráning](49-security.md#passwordless-login) er á. Þeir lýsast upp þegar hamurinn er virkur og halda sig annars til hlés. Sveimaðu rétt við hliðina á þeim, þar sem óvirku þeirra myndu sitja, og þeir dofna inn daufir, svo þú getur smellt á einn til að kveikja á honum án þess að þekkja flýtilykilinn hans. Þegar þú smellir á virkan einn slokknar á honum aftur. Einn í viðbót er aðeins staða: fjarlotu lýsir rautt á meðan einhver er tengdur við þessa vél í gegnum gliff. Fjallað er um hamina sjálfa í [víxlrofurum](16-toggles-idle-screensaver.md).

Ef þú vilt frekar að þeir séu alltaf sýnilegir skaltu setja `alwaysShow` á `true` á `omarchy.indicators`-færslunni í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um suma þeirra skaltu lista þá sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en einn vísaíhlut, svo mismunandi hlutar geta sýnt mismunandi undirmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni um miðjuna og dragðu hann að öðrum skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og sérhver íhlutur aðlagast (lóðréttar stikur falla aftur í þétt form með aðeins táknum). Smellur-og-hald byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvöfaldir-vinstrismelltu á sama tóma rýmið til að víxla bakgrunni stikunnar frá gegnsæjum til glerkennds til ógegnsæs.
- **Færa íhlut.** Dragðu hvaða íhlut sem er til að endurraða honum eða kasta honum í annan hluta. Hinir íhlutirnir renna í sundur til að rýma fyrir þar sem hann mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjusettt sem einn hópur, og íhlutirnir hvorum megin við hann hanga á brúnum hans. Á meðan þú dregur íhlut sýnist kassinn sem útlína, eða lína þvert yfir stikuna þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka íhlutinn inn.

Íhlutur sem þú vilt hafa nálægan en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hann á bakkann, og skúffan opnast til að taka við honum. Hann situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hans er uppi. Dragðu hann aftur út á stikuna til að setja hann aftur.

Ef þú vilt frekar velja úr valmynd hefur _Útlit > Valmyndarstika_ staðsetninguna, og _Bakgrunnur_ velur hvernig stikan er teiknuð: _Ógegnsæ_, _Glerkennd_ (gegnsæ, með það sem er á bak við hana móðukennt), eða _Gegnsæ_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja íhlut alveg skaltu nota viðbótarskipanirnar. `omarchy plugin list` prentar sérhvern íhlut sem skelin þekkir með auðkenni hans, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Að fela stikuna

`Super + Shift + Space` víxlar stikunni af og aftur á. Spjöld og flýtilyklar virka áfram, þú færð bara punktana aftur. Það er líka í valmyndinni undir _Útlit > Valmyndarstika > Fela_.

## Stillingaskráin

Allt þetta er geymt í `~/.config/omarchy/shell.json`, undir `bar`-lyklinum. Hér er stytt útgáfa:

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

Sérhver íhlutur er ein færsla í einu af fimm uppsetningarfylkjunum, og stillingar hans sitja innfelldar á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config`-undirhlut. `format`, `formatAlt` (það sem hægrismellur víxlar yfir í) og `verticalFormat` klukkunnar lifa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjusett á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga á hvorri hlið kassans, sem er hvernig klukkan helst dauðmiðjuð jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en einn íhlut í `center` og þeir eru miðjusettir saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **þegar þú hefur þína eigin `shell.json`, er hún sú sem gildir**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur íhlut, keyrir `omarchy bar`, eða breytir skránni sjálfur, áttu hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar inn í skrána þína, svo nýir sjálfgefnir íhlutir í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu aftur hvenær sem þú vilt hreint borð.

Sama skrá geymir líka tímastillingar aðgerðaleysis þíns á efsta stigi, utan `bar`-lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
