# Efsta stikan

Ræman efst á skjánum þínum er efsta stikan. Hún sýnir vinnusvæðin þín, klukkuna og stöðu hljóðs, nets, rafhlöðu og annars, og hvert tákn á henni opnar spjald þar sem þú breytir þessum hlutum. Hún er eini hluti skjáborðsins sem er alltaf á skjánum, svo það er þess virði að vita hvað öll þessi litlu tákn gera.

Efsta stikan er hluti af Omarchy-skelinni, eina forritinu sem teiknar líka valmyndina, tilkynningarnar, spjöldin fyrir hljóðstyrk og birtu og læsiskjáinn. Þess vegna fellur hún fullkomlega að öllu öðru og þess vegna opnast spjald samstundis í stað þess að nýtt forrit ræsist.

## Hvað er á henni sjálfgefið

Efsta stikan hefur þrjá hluta:

- **Vinstri:** Omarchy-merkið (sem opnar Omarchy-valmyndina) og vísarnir fyrir vinnusvæðin.
- **Miðja:** [stöðuvísarnir](#indicators), klukkan, Elsewhen (heimsklukka), veðrið og Omarchy-uppfærslumerki.
- **Hægri:** kerfisbakinn (tákn frá forritum sem eru í gangi), lyklaborðsuppsetningin, agentar, bluetooth, hljóð, net, skjár og orka.

![Vinstri hluti efstu stikunnar: Omarchy-merkið og tölur vinnusvæðanna](images/top-bar-left.webp)
![Miðja efstu stikunnar: stöðuvísar, klukkan, heimsklukkan og veðrið](images/top-bar-center.webp)

![Hægri hluti efstu stikunnar: bakkinn, síðan agentar, bluetooth, hljóð, skjár, net og orka](images/top-bar-right.webp)

Nokkur þeirra birtast aðeins þegar þau hafa eitthvað að segja:

- Lyklaborðsuppsetningin birtist aðeins ef þú hefur stillt fleiri en eina uppsetningu eða innsláttaraðferð.
- Uppfærslumerkið birtist aðeins þegar Omarchy-uppfærsla bíður.
- Myndavélagræja birtist hægra megin á meðan vefmyndavélin þín er í notkun, með gamma, birtuskilum og mettun fyrir myndina hennar.
- Shure MV7+ græja birtist hægra megin á meðan sá hljóðnemi er tengdur.

## Að smella um

Næstum hver græja gerir eitthvað við vinstri, hægri og miðjusmell og nokkrar bregðast við skrunun. Þetta er hlutinn sem fólk missir af: hægri og miðhnapparnir eru þar sem mikið af því góða felst.

| Græja | Vinstri | Hægri | Miðja / skrun |
| --- | --- | --- | --- |
| Valmynd | Omarchy-valmynd | Ný útstöð | — |
| Vinnusvæði | Færðu fókus á það vinnusvæði á þessum skjá | — | Skrun: næsta/fyrra vinnusvæði |
| Klukka | Dagatalsspjald | Skiptu um snið merkingarinnar | Miðja: tímabeltisval |
| Heimsklukka | Heimsklukkuspjald | Endurhlaða | Miðja: endurhlaða |
| Veður | Veðurspárspjald | Fullt veður sem tilkynning | Miðja: endurhlaða |
| Hljóð | Hljóðspjald | Þagga | Miðja: spjald · skrun: hljóðstyrkur |
| Hljóðnemi | Þagga hljóðnemann | — | Miðja: hljóðspjald · skrun: inntaksstyrkur |
| Net | Netspjald | — | — |
| Bluetooth | Bluetooth-spjald | Kveikja/slökkva á útvarpinu | — |
| Skjár | Skjáspjald | — | Skrun: birta |
| Orka | Orkuspjald | Kveikja/slökkva á rafhlöðuprósentunni | — |
| Margmiðlun | Spila/stöðva | Spjald með forsíðumynd | Miðja: næsta · skrun: fyrra/næsta |
| Agentar | Agentaspjald | Ræstu agentinn þinn | Miðja: endurhlaða notkun |
| Bakki | Sveimaðu yfir til að sýna skúffuna | Hægri á örvamerkinu til að stjórna | — |
| Omarchy-uppfærsla | Keyra uppfærsluna | — | — |

Ekki er allt í þeirri töflu á efstu stikunni þinni beint úr kassanum. Margmiðlunargræjan (það sem er að spila núna, með skrunandi lagi og listamanni) og hljóðnemagræjan eru báðar innbyggðar en sjálfgefið slökktar. Bættu þeim við ef þú vilt þær, eins og lýst er undir [að endurraða stikunni](#rearranging-the-bar).

## Spjöldin

Að smella á tákn á efstu stikunni opnar spjald, sem er alvöru sprettigluggi með rennum, listum og lyklaborðsleiðsögn frekar en ábending. Hvert þeirra hefur líka flýtilykil, svo þú þarft aldrei að miða á 16 punkta tákn:

| Flýtilykill | Spjald |
| --- | --- |
| `Super + Ctrl + A` | Hljóð |
| `Super + Ctrl + N` | Net |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjár |
| `Super + Ctrl + P` | Orka |
| `Super + Ctrl + Alt + D` | Dagatal |
| `Super + Ctrl + Alt + E` | Heimsklukka |
| `Super + Ctrl + X` | Agentar |
| `Super + Ctrl + 1-9` | Víxla n-ta spjaldinu í hægri hlutanum |

Bluetooth, Hljóð, Skjár og Orka eru líka í Omarchy-valmyndinni undir _Uppsetning > Vélbúnaður_, og Wi-Fi undir _Uppsetning > Net_, hvert eins lengi og táknið þess er á stikunni.

Spjöldin eru ekki bara aflestrar. Þau eru þar sem þú gerir hlutinn í raun:

- **Hljóð** er með aðalrenn fyrir hljóðstyrk, val fyrir úttakstæki og blöndun fyrir hvert forrit, svo þú getur lækkað í þeim eina vafraflipa án þess að snerta allt annað.
- **Net** skannar eftir Wi-Fi, sýnir merkisstyrk, tengist og lætur þig velja DNS-þjónustu.
- **Bluetooth** listar tækin þín með tengja/aftengja og rafhlöðustigum. Að para nýtt tæki er fjallað um undir [hljóð og Bluetooth](#sound-and-bluetooth).
- **Orka** sýnir hleðslu rafhlöðunnar þinnar, stærð og heilsu og hversu mikla rafhlöðu síðasti svefn notaði. Hún teiknar upp síðustu 24 klukkustundir af rafhlöðustigi og tíma á rafmagni (sveimaðu yfir klukkustund til að sjá hvað hún notaði) ásamt tímanum sem skjárinn var kveiktur á. Hún takmarkar líka hleðslu til að hlífa rafhlöðunni (með einskiptis fyllingu upp í 100% fyrir þegar þú ferðast), og skiptir um orkusnið (hún man sérstakt val fyrir rafhlöðu og AC).
- **Skjár** sýnir einn skjá í einu, með birtu hans, textastærð, kvörðun, upplausn og endurnýjunartíðni. Með fleiri en einn skjá sýnir kort fyrir neðan þá alla í hlutfallslegum stærðum þeirra: dragðu einn við hliðina á öðrum til að raða þeim, hægrismelltu á einn til að snúa honum, eða skiptu allri uppsetningunni á milli Lengja og Spegla. Sjá [skjái](34-monitors.md) fyrir meira.
- **Klukka** opnar mánaðarnet með ISO-vikunúmerum og færslu milli mánaða.
- **Heimsklukka** heldur röð fyrir hverja borg, með veðri hennar og hvernig dagurinn hennar gengur. Leit finnur bæi jafnt sem tímabelti, svo Fort Lauderdale er Fort Lauderdale og ekki New York. Ef línan efst nefnir ranga borg skaltu smella á hana og segja hvar þú ert. Veldu stað á öðru tímabelti og kerfisklukkan færist þangað líka, sem er handhægt þegar þú ferðast. Sveimaðu yfir borg og smelltu á manneskjuhnappinn til að segja hver býr þar: einföld nöfn, eða `@` GitHub-auðkenni til að fá andlit þeirra með.

Öll spjöld taka við lyklaborði jafnt sem mús: örvarnar færa, `Return` virkjar, `Tab` fer í næsta spjald og `Esc` lokar.

`Super + Ctrl + 1-9` telur spjöld frá vinstri til hægri í hægri hlutanum og sleppir bakkanum þar sem hann hefur ekkert spjald sjálfur. Svo talan samsvarar tákninu sem þú myndir benda á.

### Tailscale og Dropbox

Tvær græjur í viðbót birtast á efstu stikunni aðeins þegar þú hefur sett upp samsvarandi þjónustu úr _Setja upp > Þjónusta_, og báðar gera meira en að tilkynna stöðu. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md) fyrir þjónusturnar sjálfar.

**Tailscale**-spjaldið tengir og aftengir tailnet-ið þitt (einkanetið sem Tailscale gerir úr vélunum þínum), skiptir á milli reikninga og velur útgönguhnút, vél sem internetumferðin þín fer út um (bæði þínar eigin vélar og Mullvad-svæði birtast í þeim lista).

Það vafrar líka um vélarnar þínar. Með eina valda sendir `s` skrár til hennar yfir Taildrop, skráaflutning Tailscale, sem er fljótlegasta leiðin til að færa skrá í símann þinn eða aðra fartölvu. `c` afritar IP-tölu vélarinnar, `n` nafn hennar og `d` fullt DNS-nafn hennar. Það er líka sendihnappur á hverri vélaröð, ef þú vilt frekar smella. Sama hluturinn úr útstöðinni er `omarchy tailscale send <machine> [file...]`. Sjá [netkerfi](36-networking.md) fyrir meira.

**Dropbox**-spjaldið sér um innskráningu, sýnir hversu mikið geymslurými þú hefur notað og listar nýlega samstilltar skrár.

Að fjarlægja aðra hvora þjónustuna tekur græju hennar aftur af efstu stikunni.

## Hljóð og Bluetooth

Tvö spjöld ná yfir allt um það sem þú heyrir og það sem heyrir í þér: Hljóð á `Super + Ctrl + A` og Bluetooth á `Super + Ctrl + B`. Bæði opnast líka frá táknunum sínum í efstu stikunni.

### Að tengja Bluetooth-heyrnartól, hátalara, mýs og lyklaborð

1. Settu tækið í pörunarham. Það er venjulega langt ýtt á afl- eða Bluetooth-hnappinn þess þar til ljós blikkar.
2. Opnaðu Bluetooth-spjaldið með `Super + Ctrl + B`. Það skannar um leið og það opnast. Ef Bluetooth er slökkt skaltu kveikja á því í spjaldinu fyrst.
3. Finndu tækið undir _TILTÆKT_ og ýttu á _Para_.

Það er það. Tækið færist upp í _TENGT_, og upp frá því tengist það aftur sjálft þegar kveikt er á því nálægt. Það helst í spjaldinu undir _PARAÐ_ á meðan það er í burtu, þar sem þú getur _Tengt_ það handvirkt, _Aftengt_ það eða _Gleymt_ því til að byrja upp á nýtt.

Ef hljóð heldur áfram að koma úr fartölvunni eftir að heyrnartól tengjast skaltu velja þau sem úttak í Hljóð-spjaldinu.

### Að velja hvaðan hljóð kemur út og fer inn

Hljóðspjaldið hefur þrjá hluta:

- _ÚTTAKUR_ er með hljóðstyrkinn og alla staði sem hljóð getur farið á: hátalara fartölvunnar, heyrnartól, skjá yfir HDMI, Bluetooth-hátalara. Smelltu á einn til að senda allt þangað, þar á meðal það sem er þegar að spila. AirPods með hávaðadeyfingu sýna líka rafhlöðu sína og þrjá hlustunarhami hér: _Noiseless_ útilokar heiminn, _Adaptive_ aðlagast honum og _Transparent_ hleypir honum inn.
- _INNTAKUR_ gerir það sama fyrir hljóðnema.
- _HLJÓÐUPPSPRETTUR_ listar hvert forrit sem er að gefa frá sér hljóð núna með hljóðstyrk út af fyrir sig, svo þú getur lækkað í einum vafraflipa eða leik án þess að snerta hitt. Það birtist aðeins á meðan eitthvað er að spila.

Á lyklaborðinu gera hljóðstyrks- og þöggunarlyklarnir það sem þú myndir búast við, og `Alt` með hljóðstyrk upp eða niður færist í fínni skrefum. `Shift + Mute` hoppar í næsta úttak, sem er fljótlega leiðin til að skipta á milli hátalara og heyrnartóla. Þöggunarlykill hljóðnemans þaggar hljóðnemann.

### Úr útstöðinni

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy bluetooth status` | Hvort Bluetooth sé kveikt og hvað sé tengt |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-útvarpið, munað yfir endurræsingar |
| `omarchy bluetooth scan` | Leita að nálægum tækjum |
| `omarchy bluetooth pair "AirPods Pro"` | Para, treysta og tengja tæki, eftir nafni eða vistfangi |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Það sama og hnappar spjaldsins |
| `omarchy audio output switch` | Hoppa í næsta úttak |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hljóðstyrkur, eða `+1` og `-1` fyrir fín skref |
| `omarchy audio input mute` | Þagga eða afþagga hljóðnemann |

Ef hljóð eða Bluetooth hættir alveg að virka skaltu sjá [úrræðaleit](50-troubleshooting.md).

## Vísar

Litla þyrpingin í miðjunni er vísagræjan. Þetta eru stöðutákn fyrir hami sem þú hefur kveikt á: ekki trufla, nátturljós, [áminningu](13-reminders.md) í biðröð, virka skjáupptöku og halda vakandi, auk viðvarana, rauðra í flestum þemum, á meðan lykilorðslaust sudo eða [lykilorðslaus innskráning](49-security.md#passwordless-login) er kveikt. Þau lýsast upp þegar hamurinn er virkur og halda sig annars frá. Sveimaðu rétt við hliðina á þeim, þar sem óvirku myndu sitja, og þau birtast dauf, svo þú getur smellt á eitt til að kveikja á því án þess að þekkja flýtilykil þess. Að smella á virkt eitt slekkur á því aftur. Eitt í viðbót er aðeins staða: fjartenging lýsist rauð á meðan einhver er tengdur þessari vél í gegnum gliff. Fjallað er um hamina sjálfa í [víxlhnöppum](16-toggles-idle-screensaver.md).

Á meðan [Omarchy Dictation](15-text-extraction-dictation.md) er að hlusta birtist hljóðnemi í stikunni. Smelltu á hann til að stöðva upptöku og líma textann.

Ef þú vilt frekar að þau séu alltaf sýnileg skaltu setja `alwaysShow` á `true` á `omarchy.indicators` færslunni í [stillingaskránni](#the-config-file). Og ef þér þykir aðeins vænt um sum þeirra skaltu lista þau sem þú vilt í `items`: `["Dnd", "Reminder", "NightLight"]`. Þú getur haft fleiri en eina vísagræju, svo mismunandi hlutar geta sýnt mismunandi undirmengi.

## Að endurraða stikunni

Þú þarft ekki að opna stillingaskrá til að færa hluti. Þú gerir það með músinni:

- **Færðu stikuna.** Gríptu í tóman blett á stikunni í kringum miðjuna og dragðu hann í átt að annarri skjábrún, og stikan færist þangað. Vinstri, hægri, efst eða neðst virkar allt, og hver græja aðlagast (lóðréttar stikur falla til baka í þétt form með aðeins táknum). Smellur-og-hald byrjar sama drag.
- **Breyttu bakgrunni hennar.** Tvívinstrismelltu á sama tóma rýmið til að skipta bakgrunni stikunnar á milli tærs, glerkennds og ógegnsæs.
- **Færðu græju.** Dragðu hvaða græju sem er til að endurraða henni eða kasta henni í annan hluta. Hinar græjurnar renna í sundur til að búa til pláss þar sem hún mun lenda.

Miðja stikunnar er kassi: það sem er í honum helst miðjusettt sem einn hópur, og græjurnar hvorum megin við hann hanga á brúnum hans. Á meðan þú dregur græju sýnist kassinn sem útlína, eða lína yfir stikuna þegar hann er tómur, og þú getur sleppt inn í hann eða við hliðina á honum. Þegar slepping myndi lenda í kassanum stækkar kassinn til að taka græjuna inn.

Græju sem þú vilt hafa nálæga en ekki alltaf í augsýn getur farið í skúffu bakkans: dragðu hana á bakkann, og skúffan opnast til að taka hana. Hún situr þar á eftir forritatáknunum, birtist hvenær sem skúffan gerir það, og heldur skúffunni sinni opinni á meðan spjaldið hennar er uppi. Dragðu hana aftur út á stikuna til að setja hana til baka.

Ef þú vilt frekar velja úr valmynd hefur _Útlit > Valmyndastika_ staðsetninguna, og _Bakgrunnur_ velur hvernig stikan er teiknuð: _Ógegnsær_, _Glerkenndur_ (gegnsær, með það sem er fyrir aftan þokað), eða _Tær_.

Sömu hlutir hafa skipanir, sem er það sem þú vilt fyrir [dotfiles](44-dotfiles.md) uppsetningu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Til að bæta græju við eða fjarlægja hana alveg skaltu nota viðbótarskipanirnar. `omarchy plugin list` prentar hverja græju sem skelin þekkir með auðkenni hennar, og síðan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Verkefnastika eða valmyndastika

Þrjár græjur í viðbót eru innbyggðar og sjálfgefið slökktar, fyrir stiku sem virkar eins og sú á tölvunni sem þú komst frá. Þær sýnast á stiku efst eða neðst.

| Græja | Hvað hún er | Kveiktu á henni |
| --- | --- | --- |
| Gluggalisti | Gluggar vinnusvæðisins eftir tákni og titli. Smelltu á einn til að færa fókus á hann, eða til að lágmarka þann sem þú ert í; miðjusmellur lokar honum | `omarchy plugin enable omarchy.window-list` |
| Valmyndastika | Valmyndir fyrir forritið sem þú ert í og glugga þess, og ein fyrir kerfið þegar Omarchy-valmyndin er ekki á stikunni | `omarchy plugin enable omarchy.menu-bar` |
| Skjátitill | Omarchy-útgáfan og minnið sem er laust | `omarchy plugin enable omarchy.screen-title` |

Gluggalistinn og valmyndastikan koma líka lágmörkuðum gluggum aftur til baka. Án hvorugs kemur dokk sem er slökkt út á meðan gluggi er lágmarkaður.

Omarchy-valmyndin getur borið orð við hliðina á merki sínu, svo sem Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Að fela stikuna

`Super + Shift + Space` víxlar stikunni af og aftur á. Spjöld og flýtilyklar virka áfram, þú færð bara punktana til baka. Það er líka í valmyndinni undir _Útlit > Valmyndastika > Fela_.

## Stillingaskráin

Allt það er geymt í `~/.config/omarchy/shell.json`, undir `bar` lyklinum. Hér er stytt útgáfa:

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

Hver græja er ein færsla í einu af fimm uppsetningarfylkjunum, og stillingar hennar sitja innfellt á þeirri færslu. Það er engin aðskilin stillingaskrá og ekkert `config` undirhlut. `format`, `formatAlt` (það sem hægrismellur skiptir yfir í) og `verticalFormat` klukkunnar búa öll rétt þar á `{ "id": "omarchy.clock" }`.

`center` er kassinn í miðju stikunnar: allt í honum er miðjusettt á skjánum sem einn hópur. `centerBegin` og `centerEnd` hanga hvorum megin við kassann, sem er hvernig klukkan helst nákvæmlega í miðjunni jafnvel þegar veðrið og uppfærslumerkið koma og fara. Settu fleiri en eina græju í `center` og þær miðjusetjast saman; skildu hann eftir tóman og `centerBegin` og `centerEnd` mætast í miðju stikunnar.

Ein regla sem er þess virði að tileinka sér: **þegar þú átt þína eigin `shell.json` er það hún sem gildir**. Þangað til þú sérsníður eitthvað les skelin sjálfgefna skrá Omarchy. Um leið og þú dregur græju, keyrir `omarchy bar` eða breytir skránni sjálf/ur átt þú hana. Omarchy sameinar ekki sjálfgefnar stillingar sínar inn í skrána þína, svo nýjar sjálfgefnar græjur í framtíðarútgáfum Omarchy munu ekki birtast á stikunni þinni sjálfkrafa. `omarchy bar defaults` setur meðfylgjandi uppsetningu til baka hvenær sem þú vilt hreint borð.

Sama skrá geymir líka tímasetningar aðgerðaleysis þíns á efsta stigi, utan `bar` lykilsins. Sjá [aðgerðaleysi](16-toggles-idle-screensaver.md#idle).
