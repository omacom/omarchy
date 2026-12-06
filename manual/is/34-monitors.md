# Skjáir

Nánast allt varðandi skjáina þína er stillt á einum stað: skjástjórnborðinu í efstu stikunni, sem þú opnar með því að smella á skjátáknið eða ýta á `Super + Ctrl + D`. Það stillir skala, birtustig, upplausn, endurnýjunartíðni, snúning og staðsetningu hvers skjás, auk textastærðar fyrir allt skjáborðið. Þessi kafli fjallar um stjórnborðið, flýtilyklana sem fylgja því og stillingaskrána fyrir það fáu sem stjórnborðið nær ekki til.

![Skjástjórnborðið með sleða fyrir textastærð, skalahnöppum frá 1x upp í 4x og uppsetningu tveggja skjáa](images/monitors-display-panel.webp)

### Skölun

Skali er hversu stórt allt er teiknað. Omarchy lætur Hyprland velja skala fyrir hvern skjá, svo skjár með minni þéttleika er ekki þvingaður í 2x. Ef valið er ekki eftir þínum smekk, til dæmis á 27" eða 32" 4K, skaltu breyta því:

- Veldu skala í skjástjórnborðinu (`Super + Ctrl + D`), eða
- Færðu þig í gegnum helstu skalana (1x, 1.25x, 1.6x, 2x, 3x, 4x) með `Super + /` til að fara hærra og `Super + Alt + /` til að fara lægra.

Í báðum tilvikum gildir breytingin aðeins fyrir skjáinn sem þú ert með í fókus, svo fartölvuskjár og ytri skjár geta hvor haft sinn skala.

Val þitt í stjórnborðinu er vistað fyrir hvern raunverulegan skjá í `~/.local/state/omarchy/monitors/settings`, svo það helst eftir endurræsingu og fylgir skjánum í hvaða tengi eða bryggju sem hann er tengdur við næst.

#### Þegar sum forrit verða of stór

GTK- og X11-forrit eru undantekningin frá skölun fyrir hvern skjá. Þau deila einum skala fyrir alla skjái, sem er stilltur með umhverfisbreytunni `GDK_SCALE`, og þau eru í upphafi teiknuð fyrir 2x-skjá þar til þú velur skala í skjástjórnborðinu. Á 1080p- eða 1440p-skjá geta þau því orðið of stór.

Lagfæringin er að velja 1x fyrir þann skjá í stjórnborðinu og loka síðan of stóru forritunum og opna þau aftur, því breytingin nær aðeins til forrita sem eru ræst eftir hana. (Þú getur lokað öllum gluggum í einu með `Ctrl + Alt + Del`!)

Þegar þú hefur valið skala fylgir `GDK_SCALE` skjánum með lægsta skalann, svo með tvo mismunandi skjái verða þessi forrit aðeins lítil á þéttari skjánum frekar en of stór á hinum.

### Að gera texta stærri eða minni

Skjáskölun breytir stærð alls. Ef þú vilt aðeins stærri eða minni _texta_ skaltu nota sleðann fyrir textastærð í skjástjórnborðinu, eða skipunina á bak við hann:

```
omarchy display text size 14
```

Hún tekur pixlastærð á bilinu 9 til 20 og færir Omarchy-skelina, GTK-forrit og útstöðina þína saman, svo allt skjáborðið haldist í réttum hlutföllum. Keyrðu hana án viðfangs til að sjá hvar þú ert, og `omarchy display text size reset` til að fara aftur í sjálfgefið gildi. Foot er eini eftirlegukindin: það hefur enga leið til að endurhlaða stillingum sínum, svo útstöðvar sem þegar eru í gangi halda gömlu stærðinni þar til þú opnar nýja.

### Að stjórna birtustigi

Birtustigi skjás er stjórnað með sérstöku aðgerðalyklunum fyrir birtustig upp/niður. Haltu `Shift` inni á meðan þú ýtir á þá til að fara í hámarks- eða lágmarksbirtu. Lyklarnir stjórna skjánum sem þú ert með í fókus, svo ytri skjáir sem tala DDC/CI (staðalinn til að stjórna skjá um snúruna hans) eru stilltir á sama hátt og fartölvuskjárinn.

### Að útvíkka og spegla fartölvuskjái

Þegar þú tengir ytri skjá við fartölvuna þína er skjárinn sjálfkrafa útvíkkaður. Þú getur breytt því í speglun í staðinn með _Extend_ | _Mirror_ í skjástjórnborðinu, _Trigger > Hardware_ í Omarchy-valmyndinni, eða `Super + Ctrl + Alt + Delete`. Þetta er sérstaklega gagnlegt ef ytri skjárinn er skjávarpi og þú vilt sýna eitthvað á meðan þú vinnur.

Þegar þú ert að útvíkka slokknar sjálfkrafa á innbyggða skjánum þegar lokinu á fartölvunni er lokað, og kviknar á honum aftur þegar lokið er opnað. Þú getur líka stjórnað þessu handvirkt með _Trigger > Hardware_ í Omarchy-valmyndinni eða `Super + Ctrl + Delete`.

Hvað það gerir að loka lokinu fer eftir rafmagnstengingu og skjám:

| Staða | Að loka lokinu |
| --- | --- |
| Í sambandi, ytri skjár tengdur | Fartölvan helst vakandi, jafnvel þótt ytri skjárinn rofni stutta stund |
| Í sambandi, enginn ytri skjár | Fartölvan læsist, en fer ekki í svefn |
| Á rafhlöðu | Fartölvan fer í svefn eins og venjulega |

### Að raða mörgum skjám upp

Skjástjórnborðið teiknar skjáina þína þar sem þeir standa: dragðu einn að hlið annars til að færa hann þangað, og uppsetningin er vistuð með öðrum stillingum hvers skjás.

Fyrir allt sem stjórnborðið nær ekki yfir skaltu bæta `hl.monitor`-færslum við `~/.config/hypr/monitors.lua`. Skráin fylgir með dæmum í athugasemdum um að halda skjá slökktum, ham sem stjórnborðið býður ekki upp á, 10-bita lit og breytilega endurnýjunartíðni, og [skjöl Hyprland um skjái](https://wiki.hypr.land/Configuring/Basics/Monitors/) geyma restina. Þú getur líka prófað [Hyprmon](https://github.com/erans/hyprmon/), ef þú vilt TUI til að hjálpa þér við staðsetningu margra skjáa.

Omarchy breytir aldrei `monitors.lua`, og val í stjórnborðinu tekur fram yfir allar reglur fyrir sama skjá í henni. Ef þú vilt frekar stilla skjáina þína alfarið í þeirri skrá skaltu bæta `omarchy_monitor_panel_settings = false` við hana, og breytingar stjórnborðsins munu þá aðeins endast þar til Hyprland endurhleður.

### Að fara á milli skjáa

Örvalyklarnir virka á milli skjáa sem deila brún í uppsetningunni þinni. Skjáir sem snertast aðeins í horni, eða með bil á milli sín, eru ekki nágrannar, svo notaðu `Ctrl + Alt + Tab` til að fara á milli þeirra.

| Flýtilykill | Á milli skjáa |
| --- | --- |
| `Super + Arrow` | Færir fókusinn á skjáinn á þeirri hlið þegar enginn gluggi er eftir í þá átt |
| `Super + Shift + Arrow` | Skiptir við glugga á skjánum á þeirri hlið |
| `Super + Alt + Arrow` | Færir gluggann í hóp á skjánum á þeirri hlið |
| `Super + Shift + Ctrl + Arrow` | Færir gluggann á skjáinn á þeirri hlið, inn á vinnusvæðið sem hann sýnir |
| `Super + Shift + Alt + Arrow` | Færir vinnusvæðið á skjáinn á þeirri hlið, og heldur númerinu sínu ef það er laust |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Færir fókusinn á næsta eða fyrri skjá, hver sem uppsetningin er |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Halda þér á skjánum sem þú ert á |

### Vinnusvæði á hverjum skjá

Hver skjár hefur sín eigin vinnusvæði 1 til 10, svo `Super + 1` þýðir alltaf fyrsta vinnusvæði skjásins sem þú ert á.

Þú þarft aðeins restina af þessu ef þú skrifar [reglur Hyprland um vinnusvæði](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) eða gluggareglur fyrir tiltekinn skjá. Á bak við tjöldin númerar Hyprland samt vinnusvæði þvert yfir alla skjái: fartölvuskjárinn þinn (eða fyrsti skjárinn) fær 1–10, næsti skjár 11–20, og svo framvegis, og hver skjár heldur blokkinni sinni í hvert skipti sem þú tengir hann. Notaðu þau númer í reglunum þínum, svo vinnusvæði 12 er annað vinnusvæði annars skjásins þíns. `~/.local/state/omarchy/monitors/workspaces` sýnir hvaða blokk hver skjár hefur.

### Apple-skjáir

Ef þú notar Apple-skjá virka venjulegu birtustigslyklarnir á lyklaborðinu líka sjálfkrafa þegar þú ert með hann í fókus. Þetta er gert með skipuninni `asdcontrol`.

Á Intel-vélum skaltu tengjast Apple-skjám með venjulegri Thunderbolt-snúru. Á öðrum vélum án Thunderbolt þarftu yfirleitt að nota [DP + USB-A -> USB-C snúru](https://www.amazon.com/dp/B0BNX7MS6N) til að fá þetta til að virka. Sú snúra er líka það sem fær hátalara og vefmyndavél Studio Display til að virka áreiðanlega.

Ef þú notar Apple 6K XDR-skjá gætir þú séð draugaskjá í `hyprctl monitors`-listanum þínum. Þú getur slökkt á þessu með einhverju á borð við `hl.monitor({ output = "DP-2", disabled = true })` í `~/.config/hypr/monitors.lua`.

### Hvaða skjá á að kaupa

Omarchy er best á retina-flokks skjá sem ræður við 2x. Þetta þarftu til að fá þessi fínu, skarpu letur forritara, og það er það sem næstum allar nýjar úrvals fartölvur með háupplausnarskjám eru fínstilltar fyrir. Fyrir borðtölvu þýðir það 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) eða 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
