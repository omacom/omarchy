# Skjáir

Næstum allt sem varðar skjáina þína er stillt á einum stað: skjáborðinu í efstu stikunni, sem þú opnar með því að smella á skjátáknið eða ýta á `Super + Ctrl + D`. Það stillir kvarða, birtustig, upplausn, endurnýjunartíðni, snúning og staðsetningu hvers skjás, auk textastærðar fyrir allt skjáborðið. Þessi kafli fjallar um borðið, flýtilyklana sem fylgja því og stillingarskrána fyrir það fáu sem borðið nær ekki til.

![Skjáborðið með renna fyrir textastærð, kvarðahnöppum frá 1x til 4x og uppsetningu tveggja skjáa](images/monitors-display-panel.webp)

### Kvörðun

Kvarði er hversu stórt allt er teiknað. Omarchy lætur Hyprland velja kvarða fyrir hvern skjá, svo skjár með lægri þéttleika er ekki þvingaður í 2x. Ef valið er ekki eftir þínum smekk, segjum á 27" eða 32" 4K, breyttu því:

- Veldu kvarða í skjáborðinu (`Super + Ctrl + D`), eða
- Stígðu í gegnum helstu valkostina (1x, 1.25x, 1.5x, 2x, 3x, 4x) með `Super + /` til að fara hærra og `Super + Alt + /` til að fara lægra.

Hvor leiðin sem er, gildir breytingin aðeins fyrir skjáinn sem þú ert með í fókus, svo fartölvuskjár og ytri skjár geta hvor haft sinn kvarða.

Val þitt í borðinu er vistað fyrir hvern einstakan skjá í `~/.local/state/omarchy/monitors/settings`, svo það helst eftir endurræsingu og fylgir skjánum í hvaða tengi eða bryggju sem hann er tengdur við næst.

#### Þegar sum forrit koma út of stór

GTK og X11 forrit eru undantekningin frá kvörðun fyrir hvern skjá. Þau deila einum kvarða fyrir alla skjái, sem er stilltur með umhverfisbreytunni `GDK_SCALE`, og þau byrja teiknuð fyrir 2x skjá þar til þú velur kvarða í skjáborðinu. Svo á 1080p eða 1440p skjá geta þau komið út of stór.

Lagfæringin er að velja 1x fyrir þann skjá í borðinu, hætta síðan í of stóru forritunum og opna þau aftur, því breytingin nær aðeins til forrita sem eru ræst eftir hana. (Þú getur lokað öllum gluggum í einu með `Ctrl + Alt + Del`!)

Þegar þú hefur valið kvarða fylgir `GDK_SCALE` skjánum með lægsta kvarðann, svo með tveimur mismunandi skjám koma þessi forrit út aðeins of lítil á þéttari skjánum frekar en of stór á hinum.

### Að gera texta stærri eða minni

Kvörðun skjás breytir stærð alls. Ef þú vilt aðeins stærri eða minni _texta_, notaðu rennuna fyrir textastærð í skjáborðinu, eða skipunina á bak við hana:

```
omarchy display text size 14
```

Hún tekur pixlastærð á milli 9 og 20 og færir Omarchy skelina, GTK forrit og útstöðina þína saman, svo allt skjáborðið helst í réttum hlutföllum. Keyrðu hana án viðfangs til að sjá hvar þú ert, og `omarchy display text size reset` til að fara aftur í sjálfgefið gildi. Foot er eini eftirbáturinn: það hefur enga leið til að endurhlaða stillingum sínum, svo útstöðvar sem þegar eru í gangi halda gömlu stærðinni þar til þú opnar nýja.

### Að stjórna birtustigi

Birtustigi skjás er stjórnað með sérstöku aðgerðalyklunum fyrir birtustig upp/niður. Haltu `Shift` inni á meðan þú ýtir á þá til að fara í hámarks- eða lágmarksbirtu. Lyklarnir stjórna skjánum sem þú ert með í fókus, svo ytri skjáir eru stilltir á sama hátt og fartölvuskjárinn, annað hvort í gegnum baklýsingu í kjarnanum sem skjárinn býður upp á eða í gegnum DDC/CI (staðalinn til að stjórna skjá í gegnum kapalinn hans).

### Að útvíkka og spegla fartölvuskjái

Þegar þú tengir ytri skjá við fartölvuna þína er skjárinn sjálfkrafa útvíkkaður. Þú getur breytt því í speglun í staðinn með _Extend_ | _Mirror_ í skjáborðinu, _Trigger > Hardware_ í Omarchy valmyndinni, eða `Super + Ctrl + Alt + Delete`. Þetta er sérstaklega gagnlegt ef sá ytri skjár er skjávarpi og þú vilt sýna eitthvað á meðan þú vinnur.

Þegar þú ert að útvíkka slekkur það sjálfkrafa á innri skjánum að loka lokinu á fartölvunni, og það kveikir á honum aftur að opna lokið. Þú getur líka stjórnað þessu handvirkt með _Trigger > Hardware_ í Omarchy valmyndinni eða `Super + Ctrl + Delete`.

Hvað það að loka lokinu gerir fer eftir rafmagni og skjám:

| Aðstæður | Að loka lokinu |
| --- | --- |
| Tengd við rafmagn, ytri skjár tengdur | Fartölvan helst vakandi, jafnvel þótt ytri skjárinn aftengist stuttlega |
| Tengd við rafmagn, enginn ytri skjár | Fartölvan læsist, en fer ekki í svefn |
| Á rafhlöðu | Fartölvan fer í dvala eins og venjulega |

### Að raða mörgum skjám

Skjáborðið teiknar skjáina þína þar sem þeir sitja: dragðu einn að hlið annars til að færa hann þangað, og fyrirkomulagið er vistað með öðrum stillingum hvers skjás.

Fyrir allt sem borðið nær ekki yfir, bættu `hl.monitor` færslum við `~/.config/hypr/monitors.lua`. Skráin fylgir með dæmum í athugasemdum um að halda skjá slökktum, stillingum sem borðið býður ekki upp á, 10-bita lit og breytilega endurnýjunartíðni, og [skjölun Hyprland um skjái](https://wiki.hypr.land/Configuring/Basics/Monitors/) hefur restina. Þú getur líka skoðað [Hyprmon](https://github.com/erans/hyprmon/), ef þú vilt TUI til að hjálpa þér við staðsetningu margra skjáa.

Omarchy breytir aldrei `monitors.lua`, og val í borðinu hefur forgang fram yfir allar reglur fyrir sama skjá í henni. Ef þú vilt frekar stilla skjáina þína alfarið í þeirri skrá, bættu `omarchy_monitor_panel_settings = false` við hana, og breytingar borðsins munu aðeins endast þar til Hyprland endurhleður.

### Að fara á milli skjáa

Örvalyklarnir virka á milli skjáa sem deila brún í uppsetningunni þinni. Skjáir sem snertast aðeins í horni, eða sem hafa bil á milli sín, eru ekki nágrannar, svo notaðu `Ctrl + Alt + Tab` til að komast á milli þeirra.

| Flýtilykill | Á milli skjáa |
| --- | --- |
| `Super + Arrow` | Færir fókus á skjáinn á þeirri hlið þegar enginn gluggi er eftir í þá átt |
| `Super + Shift + Arrow` | Skiptir við glugga á skjánum á þeirri hlið |
| `Super + Alt + Arrow` | Færir gluggann í hóp á skjánum á þeirri hlið |
| `Super + Shift + Ctrl + Arrow` | Færir gluggann á skjáinn á þeirri hlið, á vinnusvæðið sem hann sýnir |
| `Super + Shift + Alt + Arrow` | Færir vinnusvæðið á skjáinn á þeirri hlið, heldur númeri þess ef það er laust |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Færir fókus á næsta eða fyrri skjá, hver sem uppsetningin er |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Halda þér á skjánum sem þú ert á |

### Vinnusvæði á hverjum skjá

Hver skjár hefur vinnusvæði 1 til 10 fyrir sig, svo `Super + 1` þýðir alltaf fyrsta vinnusvæði skjásins sem þú ert á.

Þú þarft aðeins restina af þessu ef þú skrifar Hyprland [reglur fyrir vinnusvæði](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eða gluggareglur fyrir tiltekinn skjá. Á bak við tjöldin númerar Hyprland samt vinnusvæði á milli allra skjáa: fartölvuskjárinn þinn (eða fyrsti skjárinn) fær 1–10, næsti skjár 11–20, og svo framvegis, og hver skjár heldur blokkinni sinni í hvert skipti sem þú tengir hann. Notaðu þau númer í reglunum þínum, svo vinnusvæði 12 er annað vinnusvæði annars skjásins þíns. `~/.local/state/omarchy/monitors/workspaces` listar hvaða blokk hver skjár hefur.

### Apple skjáir

Ef þú notar Apple skjá virka venjulegu birtulyklarnir á lyklaborðinu líka sjálfkrafa þegar þú ert með hann í fókus. Þetta er gert í gegnum baklýsingu í kjarnanum þegar skjárinn býður upp á eina, og í gegnum `asdcontrol` skipunina annars.

Á Intel vélum skaltu tengjast Apple skjám með venjulegum Thunderbolt kapli. Á öðrum vélum án Thunderbolt þarftu yfirleitt að nota [DP + USB-A -> USB-C kapal](https://www.amazon.com/dp/B0BNX7MS6N) til að fá það til að virka. Sá kapall er líka það sem fær hátalara og vefmyndavél Studio Display til að virka áreiðanlega.

Ef þú notar Apple 6K XDR skjá gætirðu séð draugaskjá í `hyprctl monitors` listanum þínum. Þú getur slökkt á þessu með einhverju á borð við `hl.monitor({ output = "DP-2", disabled = true })` í `~/.config/hypr/monitors.lua`.

### Hvaða skjá á að kaupa

Omarchy er í essinu sínu á 2x-færum retina-flokks skjá. Þetta er það sem þú þarft til að fá þessi fínu, skarpu forritaraletur, og það er það sem næstum allar nýjar úrvals fartölvur með háupplausnarskjám eru fínstilltar fyrir. Á borðtölvu þýðir það 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eða 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
