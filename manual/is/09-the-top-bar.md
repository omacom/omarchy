# Efri stikan

Strikan meðfram efsta hluta skjásins þíns er efri stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og annars, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efri stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, spjöldin fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna fellur hún fullkomlega að öllu öðru og þess vegna opnast spjald samstundis í stað þess að ræsa nýtt forrit.

## Hvað er á henni sjálfgefið

Efri stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vísana fyrir vinnusvæði.
- **Miðja:** stöðu[vísana](#indicators), klukkuna, Elsewhen (heimsklukku), veðrið og Omarchy-uppfærslumerki.
- **Hægri:** kerfisbakka (tákn frá forritum í gangi), lyklaborðsuppsetningu, umboð, bluetooth, hljóð, net, skjá og orku.

![Vinstri hluti efri stikunnar: Omarchy-merkið og tölurnar fyrir vinnusvæði](images/top-bar-left.webp)
![Miðja efri stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efri stikunnar: bakkinn, síðan umboð, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Nokkrir þeirra birtast aðeins þegar þeir hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélarhlutur birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ hlutur birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Nærri hver hlutur gerir eitthvað við vinstri, hægri og miðju smell, og nokkrir bregðast við skruni. Þetta er hlutinn sem fólk missir af: hægri og miðju hnappurinn er þar sem mikið af því góða felst.

| Hlutur | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Færa fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Sprettigluggi með dagatali | Skipta um snið merkisins | Miðja: tímabeltisval |
| Heimsklukka | Spjald heimsklukku | Endurnýja | Miðja: endurnýja |
| Veður | Sprettigluggi með spá | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Kveikja/slökkva á útvarpinu | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Orka | Orkuspjald | Skipta um prósentu rafhlöðu | — |
| Miðlar | Spila/setja í bið | Sprettigluggi með plötuumslagi | Miðja: næsta · skrun: fyrra/næsta |
| Umboð | Spjald umboða | Ræsa umboðinn þinn | Miðja: endurnýja notkun |
| Bakki | Sveima til að sýna skúffuna | Hægri-smella á örvuna til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efri stikunni þinni úr kassanum. Miðlarahluturinn (það sem er að spila núna, með rennandi lagi og listamanni) og hljóðnemahluturinn eru báðir innbyggðir en sjálfgefið slökktir. Bættu þeim við ef þú vilt þá, eins og lýst er undir [að endurraða slánni](#rearranging-the-bar).

## Spjöldin

Þegar þú smellir á tákn á efri stikunni opnast spjald, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsstjórnun frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 pixla tákn:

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

Bluetooth, Audio, Display og Power eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert um sig á meðan táknið þess er á stikunni.

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur aðalrenn fyrir hljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** leitar að Wi-Fi, sýnir styrk merkis, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og stöðu rafhlöðu. Pörun nýs tækis er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Orka** sýnir hleðslu, stærð og heilsu rafhlöðunnar þinnar og hversu mikla rafhlöðu síðasti svefn notaði. Hún teiknar síðustu 24 klukkustundir af stöðu rafhlöðu og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt tímanum þínum með skjáinn á. Hún takmarkar líka hleðslu til að hlífa rafhlöðunni (með einnar skiptis fyllingu upp í 100% fyrir ferðalög), og skiptir um orkusnið (hún man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, kvarða, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Extend og Mirror. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á manneskjuknappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub-auðkenni til að koma með andlit þeirra.

Hvert spjald tekur við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` fer yfir á næsta spjald, og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum og sleppir bakkanum þar sem hann hefur ekkert eigið spjald. Þannig samsvarar talan tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tveir hlutir í viðbót birtast á efri stikunni aðeins þegar þú setur upp samsvarandi þjónustu frá _Setja upp > Þjónusta_, og báðir gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast í þeim lista).

Það skoðar líka vélarnar þínar. Þegar ein er valin sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt heldur smella. Sama hluturinn frá útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hversu mikið geymslurými þú hefur notað og listar skrár sem nýlega voru samstilltar.

Þegar önnur hvor þjónustan er fjarlægð fer hluturinn hennar aftur af efri stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Audio á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknum sínum á efri stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er yfirleitt langur þrýstingur á afl- eða Bluetooth-hnapp þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það leitar um leið og það opnast. Ef slökkt er á Bluetooth, kveiktu á því í spjaldinu fyrst.
3. Finndu tækið undir _TILTÆKT_ og ýttu á _Para_.

Það er það. Tækið færist upp í _TENGT_, og upp frá því tengist það aftur af sjálfu sér þegar kveikt er á því í nágrenninu. Það helst í spjaldinu undir _PARAÐ_ á meðan það er í burtu, þar sem þú getur _Tengt_ það handvirkt, _Aftengt_ það eða _Gleymt_ því til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma út úr fartölvunni eftir að heyrnartól tengjast, veldu þau sem úttak í Audio-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Audio-spjaldið hefur þrjá hluta:

- _ÚTTAK_ hefur hljóðstyrkinn og hvern stað sem hljóð getur farið á: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar á meðal það sem er þegar að spila. AirPods með hávaðaeinangrun sýna líka rafhlöðu sína og þrjá hlustunarhami hér: _Noiseless_ lokar heiminum úti, _Adaptive_ aðlagast honum og _Transparent_ hleypir honum inn.
- _INNTAK_ gerir það sama fyrir hljóðnema.
- _HLJÓÐGJAFAR_ listar hvert forrit sem er að gefa frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar á næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Frá útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort kveikt er á Bluetooth og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-útvarpið, munað á milli endurræsinga |
| `omarchy bluetooth scan` | Leita að tækjum í nágrenninu |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappur spjaldsins |
| `omarchy audio output switch` | Hoppa á næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga hljóðnemann eða taka þögn af honum |

Ef hljóð eða Bluetooth hættir alveg að virka, sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla klösinn í miðjunni er vísahluturinn. Þetta eru stöðutákn fyrir hami sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vakandi, auk rauðra viðvarana á meðan sudo án lykilorðs eða [innskráning án lykilorðs](49-security.md#passwordless-login) er á. Þeir lýsa upp þegar hamurinn er virkur og halda sig annars til hlés. Sveimaðu rétt við hliðina á þeim, þar sem óvirku yrðu, og þeir birtast daufir, svo þú getur smellt á einn til að kveikja á honum án þess að þekkja flýtilykil hans. Þegar þú smellir á virkan slokknar á honum aftur. Einn í viðbót er aðeins staða: fjarlotu lýsir rautt á meðan einhver er tengdur við þessa vél í gegnum gliff. Fjallað er um hamina sjálfa í [rofum](16-toggles-idle-screensaver.md).

Ef þú vilt heldur að þeir séu alltaf sýnilegir, settu `alwaysShow` á `true` á `omarchy.indicators` færsluna í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um suma þeirra, listaðu þá sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en einn vísahlut, svo mismunandi hlutar geti sýnt mismunandi undirmengi.

## Að endurraða slánni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa slána.** Gríptu í tómt svæði á stikunni í kringum miðjuna og dragðu það að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver hlutur aðlagast (lóðréttar stikur falla aftur í samþjöppuð form með aðeins táknum). Smellur-og-halda byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvísmelltu með vinstri hnappi á sama tóma svæðið til að skipta bakgrunni stikunnar úr gegnsæjum í glerkenndan í ógegnsæjan.
- **Færa hlut.** Dragðu hvaða hlut sem er til að endurraða honum eða kasta honum í annan hluta. Hinir hlutirnir renna í sundur til að búa til pláss þar sem hann mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjað sem einn hópur, og hlutirnir sitt hvorum megin við hann hanga á brúnum hans. Á meðan þú dregur hlut sýnist kassinn sem útlína, eða lína þvert yfir stikuna þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka hlutinn inn.

Hlut sem þú vilt hafa nálægt en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hann á bakkann, og skúffan opnast til að taka hann. Hann situr þar á eftir forritatáknunum, birtist þegar skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hans er uppi. Dragðu hann aftur út á stikuna til að setja hann aftur.

Ef þú vilt heldur velja úr valmynd, hefur _Útlit > Valmyndarslá_ staðsetninguna, og _Background_ velur hvernig stikan er teiknuð: _Opaque_, _Glassy_ (gegnsæ, með það sem er fyrir aftan hana þokað), eða _Clear_.

Þeir sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við hlut eða fjarlægja hann alveg, notaðu viðbótarskipanirnar. `omarchy plugin list` prentar hvern hlut sem skelin þekkir með auðkenni hans, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnaslá eða valmyndarslá

Þrír hlutir í viðbót eru innbyggðir og sjálfgefið slökktir, fyrir stiku sem virkar eins og sú á tölvunni sem þú komst frá. Þeir sýnast á stiku efst eða neðst.

| Hlutur | Hvað hann er | Kveikja á honum |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að færa fókus á hann, eða til að lágmarka þann sem þú ert í; miðjusmelltu til að loka honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndarslá | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy-valmyndin er ekki á stikunni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy-útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndarsláin koma líka lágmörkuðum gluggum aftur. Án hvorugs kemur bryggja sem er slökkt út á meðan gluggi er lágmarkaður.

Omarchy-valmyndin getur borið orð við hliðina á merki sínu, eins og Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Að fela slána

`Super + Shift + Space` kveikir og slekkur á stikunni til skiptis. Spjöld og flýtilyklar halda áfram að virka, þú færð aðeins pixlana aftur. Það er líka í valmyndinni undir _Útlit > Valmyndarslá > Fela_.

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

Hver hlutur er ein færsla í einu af fimm uppsetningarfylkjunum, og stillingar hans sitja innfelldar á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir yfir í) og `verticalFormat` klukkunnar búa öll þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjað á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga sitt hvorum megin við kassann, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en einn hlut í `center` og þeir miðjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **þegar þú átt þína eigin `shell.json`, er það hún sem gildir**. Þar til þú sérsníðir eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur hlut, keyrir `omarchy bar`, eða breytir skránni sjálfur, átt þú hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar í skrána þína, svo nýir sjálfgefnir hlutir í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu aftur hvenær sem þú vilt byrja með hreint borð.

Sama skrá geymir líka tímastillingar aðgerðaleysis á efsta stigi, utan `bar` lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
