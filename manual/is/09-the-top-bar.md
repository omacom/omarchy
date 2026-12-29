# Efsta stikan

Ræman efst á skjánum þínum er efsta stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og annars, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

Efsta stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, sprettiglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Þess vegna fellur hún fullkomlega að öllu öðru og þess vegna opnast spjald samstundis í stað þess að ræsa nýtt forrit.

## Hvað er á henni sjálfgefið

Efsta stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vísarnir fyrir vinnusvæði.
- **Miðja:** stöðu[vísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og merki um Omarchy-uppfærslu.
- **Hægri:** kerfisbakki (tákn frá forritum í gangi), lyklaborðsuppsetning, umboð, Bluetooth, hljóð, net, skjár og afl.

![Vinstri hluti efstu stikunnar: Omarchy-merkið og númer vinnusvæðanna](images/top-bar-left.webp)
![Miðja efstu stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efstu stikunnar: bakkinn, síðan umboð, Bluetooth, hljóð, skjár, net og afl](images/top-bar-right.webp)

Nokkrir þeirra birtast aðeins þegar þeir hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélarviðmótshluti birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ viðmótshluti birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Því næst hver viðmótshluti gerir eitthvað við vinstri, hægri og miðju smell, og nokkrir bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðju hnappurinn er þar sem mikið af því góða felst.

| Viðmótshluti | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Beina að því vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalssprettigluggi | Rúlla sniði merkisins | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurnýja | Miðja: endurnýja |
| Veður | Veðurspársprettigluggi | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Víxla sendinum | — |
| Skjár | Skjáspjald | — | Skrun: birtustig |
| Afl | Aflspjald | Víxla prósentu rafhlöðu | — |
| Margmiðlun | Spila/gera hlé | Sprettigluggi með umslagsmynd | Miðja: næsta · skrun: fyrra/næsta |
| Umboð | Umboðaspjald | Ræsa umboðið þitt | Miðja: endurnýja notkun |
| Bakki | Sveifla til að afhjúpa skúffuna | Hægri á örina til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efstu stikunni þinni úr kassanum. Margmiðlunarviðmótshlutinn (það sem er í spilun núna, með rúllandi lagi og listamanni) og hljóðnemaviðmótshlutinn eru báðir innbyggðir en slökktir sjálfgefið. Bættu þeim við ef þú vilt þá, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efstu stikunni opnar spjald, sem er almennilegur sprettigluggi með rennilásum, listum og lyklaborðsflakki frekar en vísbending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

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

Bluetooth, Hljóð, Skjár og Afl eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert eins lengi og tákn þess er á stikunni.

Spjöldin eru ekki aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** hefur rennilás fyrir aðalhljóðstyrk, val fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** skannar eftir Wi-Fi, sýnir merkisstyrk, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengja/aftengja og stig rafhlöðu. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Afl** sýnir hleðslu, stærð og heilsu rafhlöðunnar þinnar og hversu mikla rafhlöðu síðasti svefn notaði. Það teiknar síðustu 24 klukkustundir rafhlöðustigs og tíma á rafmagni (sveifla yfir klukkustund til að sjá hvað hún notaði) ásamt tímanum þínum með kveikt á skjánum. Það takmarkar líka hleðslu til að hlífa rafhlöðunni (með einu sinni uppfyllingu í 100% fyrir ferðalög), og skiptir um aflsnið (það man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtustigi hans, textastærð, kvörðun, upplausn og endurnýjunartíðni. Með fleiri en einum skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Framlengja og Spegla. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum á milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig degi hennar vindur fram. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg, smelltu á hana og segðu hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Sveifla yfir borg og smelltu á persónuhnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub-notendanöfn til að fá andlit þeirra með.

Hvert spjald tekur við lyklaborðinu jafnt sem músinni: örvarnar færa, `Return` virkjar, `Tab` stígur í næsta spjald og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum og sleppir bakkanum þar sem hann hefur ekkert spjald sjálfur. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tveir viðmótshlutir í viðbót birtast á efstu stikunni aðeins þegar þú setur upp samsvarandi þjónustu úr _Setja upp > Þjónusta_, og báðir gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale býr til úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði vélarnar þínar og Mullvad-svæði birtast á þeim lista).

Það vafrar líka um vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendingarhnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn úr útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hversu mikið geymslupláss þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja aðra hvora þjónustuna tekur viðmótshlut hennar aftur af efstu stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknunum sínum á efstu stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langur þrýstingur á afl- eða Bluetooth-hnapp þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það skannar um leið og það opnast. Ef slökkt er á Bluetooth skaltu kveikja á því í spjaldinu fyrst.
3. Finndu tækið undir _TILTÆK_ og ýttu á _Para_.

Það er allt. Tækið færist upp í _TENGT_, og upp frá því tengist það aftur sjálft þegar kveikt er á því í nágrenninu. Það er áfram í spjaldinu undir _PARAÐ_ á meðan það er fjarri, þar sem þú getur _Tengja_ það handvirkt, _Aftengja_ það eða _Gleyma_ því til að byrja upp á nýtt.

Ef hljóð kemur áfram úr fartölvunni eftir að heyrnartól tengjast skaltu velja þau sem úttak í Hljóð-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóðspjaldið hefur þrjá hluta:

- _ÚTTAKUR_ hefur hljóðstyrkinn og hvern stað sem hljóð getur farið til: hátalara fartölvu, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar með talið það sem er þegar í spilun. AirPods með hávaðaeýðingu sýna líka rafhlöðu sína og þrjá hlustunarhami hér: _Hljóðlaust_ lokar á heiminn úti, _Aðlagandi_ aðlagast honum og _Gegnsætt_ hleypir honum inn.
- _INNTAK_ gerir það sama fyrir hljóðnema.
- _UPPSPRETTUR_ listar hvert forrit sem gefur frá sér hljóð núna með eigin hljóðstyrk, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er í spilun.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færir í fínni skrefum. `Shift + Mute` hoppar í næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Úr útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort kveikt er á Bluetooth og hvað er tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-sendinn, sem er munað á milli endurræsinga |
| `omarchy bluetooth scan` | Leita að tækjum í nágrenninu |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa í næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir alveg að virka, sjá [bilanaleit](50-troubleshooting.md).

## Vísar

Litli klasinn í miðjunni er vísaviðmótshlutinn. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminning](13-reminders.md) í biðröð, virk skjáupptaka og halda vakandi, auk viðvarana, rauðra í flestum þemum, á meðan sudo án lykilorðs eða [innskráning án lykilorðs](49-security.md#passwordless-login) er á. Þau lýsast þegar hamurinn er virkur og halda sig annars til hlés. Sveifla rétt við hliðina á þeim, þar sem óvirku væru, og þau birtast dauf, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykil þess. Að smella á virkt slökknar aftur á því. Einn í viðbót er aðeins staða: fjartenging lýsist rauð á meðan einhver er tengdur við þessa vél í gegnum gliff. Sjálfum hömunum er fjallað um í [rofum](16-toggles-idle-screensaver.md).

Á meðan [Omarchy Dictation](15-text-extraction-dictation.md) hlustar birtist hljóðnemi á stikunni. Smelltu á hann til að stöðva upptöku og líma textann.

Ef þú vilt frekar að þau séu alltaf sýnileg skaltu setja `alwaysShow` á `true` á `omarchy.indicators`-færslunni í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um sum þeirra skaltu lista þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en einn vísaviðmótshlut, svo mismunandi hlutar geti sýnt mismunandi undirmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færa stikuna.** Gríptu í tóman blett á stikunni um miðjuna og dragðu hann að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver viðmótshluti aðlagast (lóðréttar stikur falla aftur í samþjappaðar myndir með táknum eingöngu). Smellur-og-hald byrjar sama drag.
- **Breyta bakgrunni hennar.** Tvísmelltu með vinstri hnappi á sama tóma svæðið til að rúlla bakgrunni stikunnar frá gegnsæjum í glerjaðan í ógegnsæjan.
- **Færa viðmótshlut.** Dragðu hvaða viðmótshlut sem er til að endurraða honum eða kasta honum í annan hluta. Hinir viðmótshlutirnir renna í sundur til að búa til pláss þar sem hann mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjað sem einn hópur, og viðmótshlutirnir hvorum megin við hann hanga á brúnum hans. Á meðan þú dregur viðmótshlut birtist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka viðmótshlutinn inn.

Viðmótshluti sem þú vilt hafa við höndina en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hann á bakkann, og skúffan opnast til að taka við honum. Hann situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hans er uppi. Dragðu hann aftur út á stikuna til að setja hann aftur.

Ef þú vilt frekar velja úr valmynd hefur _Útlit > Valmyndastika_ stöðuna, og _Bakgrunnur_ velur hvernig stikan er teiknuð: _Ógegnsær_, _Glerjaður_ (gegnsær, með það sem er fyrir aftan hann móðað), eða _Gegnsær_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md)-uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við eða fjarlægja viðmótshlut alveg skaltu nota viðbótarskipanirnar. `omarchy plugin list` prentar hvern viðmótshlut sem skelin þekkir með auðkenni hans, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnastika eða valmyndastika

Þrír viðmótshlutir í viðbót eru innbyggðir og slökktir sjálfgefið, fyrir stiku sem virkar eins og sú á tölvunni sem þú komst frá. Þeir birtast á stiku efst eða neðst.

| Viðmótshluti | Hvað hann er | Kveikja á honum |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að beina að honum, eða til að lágmarka þann sem þú ert í; miðjusmellur lokar honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndastika | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy-valmyndin er ekki á stikunni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy-útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndastikan koma líka lágmörkuðum gluggum aftur. Án hvorugs kemur bryggja sem er slökkt út á meðan gluggi er lágmarkaður.

Omarchy-valmyndin getur borið orð við hliðina á merki sínu, svo sem Start:

```bash
omarchy bar set omarchy.menu label Start
```

Valmyndin opnast í miðjum skjánum. Til að láta hana opnast við hnappinn sinn í staðinn, eins og upphafsvalmynd gerir:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Að fela stikuna

`Super + Shift + Space` víxlar stikunni af og aftur á. Spjöld og flýtilyklar virka áfram, þú færð bara punktana aftur. Það er líka í valmyndinni undir _Útlit > Valmyndastika > Fela_.

## Stillingaskráin

Allt er geymt í `~/.config/omarchy/shell.json`, undir `bar`-lyklinum. Hér er stytt útgáfa:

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

Hver viðmótshluti er ein færsla í einu af fimm uppsetningarflykjum, og stillingar hans sitja innfellt á þeirri færslu. Það er engin sérstök stillingaskrá og ekkert `config`-undirhlut. `format`, `formatAlt` (það sem hægrismellur rúllar í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjað á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga hvorum megin við kassann, sem er hvernig klukkan helst alveg í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en einn viðmótshlut í `center` og þeir eru miðjaðir saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem vert er að tileinka sér: **þegar þú hefur þína eigin `shell.json` er það hún sem gildir**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur viðmótshlut, keyrir `omarchy bar` eða breytir skránni sjálfur áttu hana. Omarchy sameinar ekki sjálfgefin gildi sín inn í skrána þína, svo nýir sjálfgefnir viðmótshlutir í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu aftur hvenær sem þú vilt hreint borð.

Sama skrá geymir líka tímasetningar aðgerðaleysis þíns á efsta stigi, utan `bar`-lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
