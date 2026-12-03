# Efsta sláin

Röndin efst á skjánum þínum er Omarchy-sláin. Hún er ekki áfest stöðustika heldur hluti af Omarchy-skelinni, því eina langlífa Quickshell-ferli sem einnig teiknar valmyndina, tilkynningarnar, OSD-sprettigluggana og læsiskjáinn. Þess vegna fellur þemu hennar fullkomlega að öllu öðru og þess vegna opnast panel samstundis í stað þess að ræsa nýtt forrit.

Hún er líka eini hluti skjáborðsins sem er alltaf á skjánum, svo það borgar sig að vita hvað öll þessi litlu tákn gera.

## Hvað er á henni sjálfgefið

Sláin hefur þrjá hluta. Vinstra megin situr Omarchy-merkið (ræsir valmyndarinnar) og vinnusvæðavísarnir. Í miðjunni færðu stöðuvísana, klukkuna, Elsewhen (heimsklukku), veðrið og Omarchy-uppfærslumerkið. Hægra megin: kerfisbakinn, lyklaborðsuppsetningin (þegar fleiri en ein uppsetning eða innsláttaraðferð er stillt), agents, bluetooth, net, hljóð, skjár og orka.

Nokkrir þeirra birtast aðeins þegar þeir hafa eitthvað að segja. Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð. Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.

## Að smella um

Næstum sérhver íhlutur gerir eitthvað við vinstri, hægri og miðsmell, og nokkrir bregðast við skrunun. Þetta er sá hluti sem fólk missir af — hægri og miðhnapparnir eru þar sem mikið af því góða felst.

| Íhlutur | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Beina áherslu að því vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalssprettigluggi | Skipta um snið merkis | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkupanel | Endurnýja | Miðja: endurnýja |
| Veður | Spársprettigluggi | Fullt veður sem tilkynning | Miðja: endurnýja |
| Hljóð | Hljóðpanel | Þagga | Miðja: panel · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðpanel · skrun: inntakshljóðstyrkur |
| Net | Netpanel | — | — |
| Bluetooth | Bluetooth-panel | Kveikja/slökkva á þráðlausa sendinum | — |
| Skjár | Skjápanel | — | Skrun: birtustig |
| Orka | Orkupanel | Víxla rafhlöðuprósentu | — |
| Margmiðlun | Spila/stöðva | Sprettigluggi með kápumynd | Miðja: næsta · skrun: fyrra/næsta |
| Agents | Agents-panel | Ræsa agentinn þinn | Miðja: endurnýja notkun |
| Bakki | Sveima til að sýna skúffuna | Hægri á chevron-örinni til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á slánni þinni úr kassanum. Margmiðlunaríhluturinn (MPRIS sem spilar núna, með skrunandi lagi og listamanni) og hljóðnemaíhluturinn eru báðir innbyggðir en slökktir sjálfgefið — bættu þeim við ef þú vilt þá, eins og lýst er hér að neðan.

## Panelarnir

Að smella á tákn á slánni opnar panel, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsleiðsögn frekar en vísbending. Sérhver þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 pixla tákn:

| Flýtilykill | Panel |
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

Panelarnir eru ekki aflestrar. Þeir eru þar sem þú gerir hlutinn í raun:

- **Hljóð** er með aðalhljóðstyrksrennu, vali fyrir úttakstæki og blöndunartæki fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** leitar að Wi-Fi, sýnir merkisstyrk, tengist og lætur þig velja DNS-veitu.
- **Bluetooth** listar tækin þín með tengingu/aftengingu og rafhlöðustigum.
- **Orka** sýnir rafhlöðutölfræði, teiknar síðustu 24 klukkustundir rafhlöðustigs og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt kveiktum skjátíma þínum, takmarkar hleðslu til að hlífa rafhlöðunni, skiptir um orkusnið (hún man sérstakt val fyrir rafhlöðu og AC) og prentar nokkrar kerfisupplýsingar.
- **Skjár** er með birtustigsrennu, textastærð, forstillingar fyrir skölun skjás og — þegar þú ert með fleiri en einn skjá — stýringar fyrir hvern skjá. Sjá [skjái](33-monitors.md) fyrir dýpri söguna.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og skrefum milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagur hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg skaltu smella á hana og segja hvar þú ert; veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á persónuhnapinn til að segja hver býr þar — venjuleg nöfn, eða `@` GitHub-auðkenni til að koma með andlit þeirra með.

Sérhver panel tekur við lyklaborðinu jafnt sem músinni: örvar færa, Return virkjar, Tab stígur til næsta panels og Escape lokar.

`Super + Ctrl + 1-9` telur panela frá vinstri til hægri í hægra hlutanum og sleppir bakkanum þar sem hann hefur engan eigin panel. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tveir íhlutir í viðbót birtast á slánni aðeins þegar þú setur upp samsvarandi þjónustu úr **Setja upp → Þjónusta**, og það borgar sig að vita af báðum því þeir gera meira en að tilkynna stöðu.

**Tailscale**-panelinn tengir og aftengir tailnet-ið, skiptir á milli reikninga og velur útgönguhnút (eigin vélar þínar og Mullvad-svæði birtast bæði á þeim lista). Hann vafrar líka um vélarnar þínar — og með eina valda sendir `s` skrár til hennar yfir Taildrop, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hlutur úr útstöðinni er `omarchy tailscale send <machine> [file...]`.

**Dropbox**-panelinn sér um innskráningu, sýnir hve mikið geymslupláss þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja hvora þjónustuna sem er tekur íhlut hennar aftur af slánni.

## Vísar

Litli hópurinn í miðjunni er vísaíhluturinn. Þetta eru stöðutákn fyrir ham sem þú hefur kveikt á: ekki trufla, næturljós, [áminningu](09-reminders.md) í biðröð, virka skjáupptöku og halda vakandi, auk viðvarana á meðan lykilorðalaust sudo er á eða einhver er tengdur við fjarlotu. Þau lýsast upp þegar hamurinn er virkur og halda sig annars frá — sveimaðu rétt við hliðina á þeim, þar sem óvirku myndu sitja, til að kíkja á þau. Að smella á vísi víxlar þeim ham. Einn til viðbótar er aðeins staða: fjarlota lýsist rauð á meðan einhver er tengdur við þessa vél í gegnum gliff.

Ef þú vilt frekar að þau séu alltaf sýnileg skaltu stilla `alwaysShow` á `true` á íhlutnum. Og ef þér er aðeins sama um sum þeirra skaltu lista þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en einn vísaíhlut, svo mismunandi hlutar geta sýnt mismunandi undirmengi.

## Að endurraða slánni

Sláin stillir sig sjálf. Þú þarft ekki að opna stillingaskrá til að færa hluti.

Gríptu í tóman blett á slánni um miðjuna og dragðu hann að annarri skjábrún, og sláin færist þangað — vinstri, hægri, efst eða neðst virkar allt, og sérhver íhlutur aðlagast (lóðréttar slár falla til baka í þétt táknsnið eingöngu). Smellur-og-hald byrjar sama drag. Tvísmelltu með vinstri á sama tóma rýmið til að skipta bakgrunni slárinnar úr gegnsæjum í glerkenndan í ógegnsæjan. Og dragðu hvaða íhlut sem er til að endurraða honum eða henda honum í annan hluta; hinir íhlutirnir renna í sundur til að búa til pláss þar sem hann mun lenda.

Miðja slárinnar er kassi: það sem er í honum helst miðjað sem einn hópur, og íhlutirnir hvorum megin við hann hanga af brúnum hans. Á meðan þú dregur íhlut sýnist kassinn sem útlína, eða lína yfir sláina þegar hann er tómur, og þú getur sleppt í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka íhlutinn inn.

Íhlut sem þú vilt hafa nálægt en ekki alltaf í sjónmáli getur farið í skúffu bakkans: dragðu hann á bakkann, og skúffan opnast til að taka hann. Hann situr þar á eftir forritatáknunum, birtist þegar skúffan gerir það og heldur skúffunni sinni opinni á meðan panel hans er uppi. Dragðu hann aftur út á sláina til að setja hann til baka.

Ef þú vilt frekar velja úr valmynd hefur **Útlit → Menu Bar** staðsetninguna, og **Bar Background** velur hvernig sláin er teiknuð: **Opaque Bar**, **Glassy Bar** (gegnsæ, með það sem er á bak við hana óskýrt) eða **Clear Bar**.

Sömu hlutirnir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](31-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta við íhlut eða fjarlægja hann alveg skaltu nota viðbótarskipanirnar. `omarchy plugin list` prentar sérhvern íhlut sem skelin þekkir með auðkenni hans, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Að fela sláina

`Super + Shift + Space` víxlar slánni af og aftur á án þess að drepa skelina — panelar og flýtilyklar virka áfram, þú færð bara pixlana til baka. Það er líka í valmyndinni undir **Útlit → Menu Bar → Hide Bar**.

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

Sérhver íhlutur er ein færsla í einum af fimm uppsetningafylkjunum, og stillingar hans sitja innfellt á þeirri færslu — það er engin aðskilin stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir yfir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju slárinnar: allt í honum er miðjað á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga af hvorri hlið kassans, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en einn íhlut í `center` og þeir eru miðjaðir saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju slárinnar.

Ein regla sem vert er að tileinka sér: **þegar þú átt þína eigin `shell.json` er hún frumheimildin**. Þangað til þú aðlagar eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur íhlut, keyrir `omarchy bar` eða breytir skránni sjálfur átt þú hana — það er engin djúp samruni, svo nýir sjálfgefní íhlutir í framtíðarútgáfum Omarchy munu ekki birtast á slánni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetninguna til baka hvenær sem þú vilt hreint borð.

Sama skrá geymir líka aðgerðaleysistíma þína á efsta stigi, utan `bar` lykilsins: `idle.screensaver` og `idle.lock`, bæði í sekúndum frá því þú varðst óvirkur. Svo sjálfgefni skjávörðurinn byrjar eftir 150 sekúndur og læsingin eftir 300.
