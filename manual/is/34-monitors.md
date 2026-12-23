# Skjáir

Nánast allt varðandi skjáina þína er stillt á einum stað: skjáborðinu í efstu stikunni, sem þú opnar með því að smella á skjátáknið eða ýta á `Super + Ctrl + D`. Það stillir kvörðun, birtustig, upplausn, endurnýjunartíðni, snúning og staðsetningu hvers skjás, auk textastærðar fyrir allt skjáborðið. Þessi kafli fjallar um borðið, flýtilyklana sem fylgja því og stillingarskrána fyrir það fáu sem borðið nær ekki til.

![Skjáborðið með sleða fyrir textastærð, kvörðunarhnöppum frá 1x til 4x og uppsetningu tveggja skjáa](images/monitors-display-panel.webp)

### Kvörðun

Kvörðun er hversu stórt allt er teiknað. Omarchy lætur Hyprland velja kvörðun fyrir hvern skjá, svo skjár með lægri þéttleika er ekki þvingaður í 2x. Ef valið er ekki eftir þínum smekk, segjum á 27" eða 32" 4K, skaltu breyta því:

- Veldu kvörðun í skjáborðinu (`Super + Ctrl + D`), eða
- Farðu í gegnum helstu valkostina (1x, 1.25x, 1.6x, 2x, 3x, 4x) með `Super + /` til að hækka og `Super + Alt + /` til að lækka.

Hvor leiðin sem þú velur á breytingin aðeins við um skjáinn sem þú ert með í fókus, svo fartölvuskjár og ytri skjár geta hvor haft sína kvörðun.

Val þitt í borðinu er vistað fyrir hvern einstakan skjá í `~/.local/state/omarchy/monitors/settings`, svo það helst eftir endurræsingu og fylgir skjánum í hvaða tengi eða bryggju sem hann er næst tengdur við.

#### Þegar sum forrit verða of stór

GTK- og X11-forrit eru undantekningin frá kvörðun fyrir hvern skjá. Þau deila einni kvörðun fyrir alla skjái, sem er stillt með umhverfisbreytunni `GDK_SCALE`, og þau byrja teiknuð fyrir 2x-skjá þar til þú velur kvörðun í skjáborðinu. Á 1080p- eða 1440p-skjá geta þau því orðið of stór.

Lagið er að velja 1x fyrir þann skjá í borðinu og loka síðan of stóru forritunum og opna þau aftur, því breytingin nær aðeins til forrita sem eru ræst á eftir henni. (Þú getur lokað öllum gluggum í einu með `Ctrl + Alt + Del`!)

Þegar þú hefur valið kvörðun fylgir `GDK_SCALE` skjánum með lægstu kvörðunina, svo með tvo mismunandi skjái verða þessi forrit aðeins of lítil á þéttari skjánum frekar en of stór á hinum.

### Að stækka eða minnka texta

Kvörðun skjás breytir stærð alls. Ef þú vilt aðeins stærri eða minni _texta_ skaltu nota sleðann fyrir textastærð í skjáborðinu, eða skipunina á bak við hann:

```
omarchy display text size 14
```

Hún tekur pixlastærð á milli 9 og 20 og færir Omarchy-skelina, GTK-forrit og útstöðina þína saman, svo allt skjáborðið helst í réttum hlutföllum. Keyrðu hana án viðfangs til að sjá hvar þú ert, og `omarchy display text size reset` til að fara aftur í sjálfgefið. Foot er eini eftirbáturinn: það hefur enga leið til að endurhlaða stillingum sínum, svo útstöðvar sem eru í gangi halda gömlu stærðinni þar til þú opnar nýja.

### Að stjórna birtustigi

Birtustig skjás er stjórnað með sérstökum aðgerðalyklum fyrir birtustig upp/niður. Haltu `Shift` inni á meðan þú ýtir á þá til að fara í hámarks- eða lágmarksbirtu. Lyklarnir stjórna skjánum sem þú ert með í fókus, svo ytri skjáir eru stilltir á sama hátt og fartölvuskjárinn, annaðhvort í gegnum baklýsingu í kjarnanum sem skjárinn býr yfir eða í gegnum DDC/CI (staðalinn til að stjórna skjá í gegnum snúruna hans).

### Að útvíkka og spegla fartölvuskjái

Þegar þú tengir ytri skjá við fartölvuna þína er skjáborðið sjálfkrafa útvíkkað. Þú getur breytt því í speglun í staðinn með _Extend_ | _Mirror_ í skjáborðinu, _Trigger > Hardware_ í Omarchy-valmyndinni, eða `Super + Ctrl + Alt + Delete`. Þetta er sérstaklega gagnlegt ef sá ytri skjár er skjávarpi og þú vilt sýna eitthvað á meðan þú vinnur.

Þegar þú ert að útvíkka slekkur það sjálfkrafa á innbyggða skjánum þegar þú lokar lokinu á fartölvunni, og kveikir á honum aftur þegar þú opnar lokið. Þú getur líka stjórnað þessu handvirkt með _Trigger > Hardware_ í Omarchy-valmyndinni eða `Super + Ctrl + Delete`.

Hvað það gerir að loka lokinu fer eftir rafmagni og skjám:

| Aðstæður | Að loka lokinu |
| --- | --- |
| Tengd við rafmagn, ytri skjár tengdur | Fartölvan helst vakandi, jafnvel þótt ytri skjárinn aftengist stuttlega |
| Tengd við rafmagn, enginn ytri skjár | Fartölvan læsist, en fer ekki í svefn |
| Á rafhlöðu | Fartölvan fer í dvala eins og venjulega |

### Að raða mörgum skjám

Skjáborðið teiknar skjáina þína þar sem þeir sitja: dragðu einn að hlið annars til að færa hann þangað, og uppröðunin er vistuð með öðrum stillingum hvers skjás.

Fyrir það sem borðið nær ekki til skaltu bæta `hl.monitor`-færslum við `~/.config/hypr/monitors.lua`. Skráin fylgir með dæmi í athugasemdum um að halda skjá slökktum, ham sem borðið býður ekki upp á, 10-bita lit og breytilega endurnýjunartíðni, og [skjölun Hyprland um skjái](https://wiki.hypr.land/Configuring/Basics/Monitors/) hefur afganginn. Þú getur líka skoðað [Hyprmon](https://github.com/erans/hyprmon/), ef þú vilt TUI til að hjálpa þér við staðsetningu margra skjáa.

Omarchy breytir aldrei `monitors.lua`, og val í borðinu hefur forgang fram yfir allar reglur fyrir sama skjá í henni. Ef þú vilt frekar stilla skjáina þína alfarið í þeirri skrá skaltu bæta `omarchy_monitor_panel_settings = false` við hana, og þá endast breytingar borðsins aðeins þar til Hyprland endurhleður.

### Að fara á milli skjáa

Örvalyklarnir virka á milli skjáa sem deila brún í uppsetningunni þinni. Skjáir sem snertast aðeins í horni, eða sem hafa bil á milli sín, eru ekki nágrannar, svo notaðu `Ctrl + Alt + Tab` til að komast á milli þeirra.

| Flýtilykill | Á milli skjáa |
| --- | --- |
| `Super + Arrow` | Færir fókus á skjáinn á þeirri hlið þegar enginn gluggi er eftir í þá átt |
| `Super + Shift + Arrow` | Skiptir við glugga á skjánum á þeirri hlið |
| `Super + Alt + Arrow` | Færir gluggann í hóp á skjánum á þeirri hlið |
| `Super + Shift + Ctrl + Arrow` | Færir gluggann á skjáinn á þeirri hlið, inn á vinnusvæðið sem hann sýnir |
| `Super + Shift + Alt + Arrow` | Færir vinnusvæðið á skjáinn á þeirri hlið og heldur númeri þess ef það er laust |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Færir fókus á næsta eða fyrri skjá, hver svo sem uppsetningin er |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Verða áfram á skjánum sem þú ert á |

### Vinnusvæði á hverjum skjá

Hver skjár hefur sín eigin vinnusvæði 1 til 10, svo `Super + 1` þýðir alltaf fyrsta vinnusvæði skjásins sem þú ert á.

Þú þarft aðeins afganginn af þessu ef þú skrifar [vinnusvæðareglur](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) í Hyprland eða gluggareglur fyrir tiltekinn skjá. Á bak við tjöldin númerar Hyprland samt vinnusvæði á milli allra skjáa: fartölvuskjárinn þinn (eða fyrsti skjárinn) fær 1–10, næsti skjár 11–20, og svo framvegis, og hver skjár heldur sínum blokk í hvert skipti sem þú tengir hann. Notaðu þau númer í reglunum þínum, svo vinnusvæði 12 er annað vinnusvæði annars skjásins þíns. `~/.local/state/omarchy/monitors/workspaces` sýnir hvaða blokk hver skjár hefur.

### Apple-skjáir

Ef þú notar Apple-skjá virka venjulegu birtulyklarnir á lyklaborðinu líka sjálfkrafa þegar þú ert með hann í fókus. Þetta er gert í gegnum baklýsingu í kjarnanum þegar skjárinn býr yfir slíkri, og í gegnum skipunina `asdcontrol` annars.

Á Intel-vélum skaltu tengjast Apple-skjám með venjulegri Thunderbolt-snúru. Á öðrum vélum án Thunderbolt þarftu yfirleitt að nota [DP + USB-A -> USB-C snúru](https://www.amazon.com/dp/B0BNX7MS6N) til að fá þetta til að virka. Sú snúra er líka það sem fær hátalara og vefmyndavél Studio Display til að virka áreiðanlega.

Ef þú notar Apple 6K XDR-skjá gætirðu séð draugaskjá í listanum úr `hyprctl monitors`. Þú getur slökkt á þessu með einhverju á borð við `hl.monitor({ output = "DP-2", disabled = true })` í `~/.config/hypr/monitors.lua`.

### Hvaða skjá á að kaupa

Omarchy er best á retina-flokks skjá sem styður 2x. Það er það sem þú þarft til að fá þessi fallegu, skarpu forritaraletur, og það er það sem næstum allar nýjar úrvals fartölvur með háupplausnarskjái eru fínstilltar fyrir. Á borðtölvu þýðir það 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eða 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
