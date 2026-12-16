# Aknad ja tööruumid

Omarchy on plaativ töölaud: aknad paigutavad end ekraani täitma, selle asemel et kattuda, ja sa liigud nende vahel ning tööruumide (virtuaalsete töölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Süsteemi esmakordsel käivitumisel saad tühja tööruumi ülemise ribaga ja dokiga ning saad klõpsata dokis oleval rakendusel või ülemisel ribal asuval Omarchy logol. Kuid kiire viis on vajutada `Super + Space`, et kuvada Omarchy menüü, ja siit saad teha peaaegu kõike.

![Tühi tööruum ülemise ribaga ülal ja kinnitatud rakenduste dokiga all](images/navigation-dock.webp)

Aga Omarchy menüü ei ole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Saad kiiremini! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminaali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teise järel ja näed Hyprland plaatimise võlu tegevuses:

![Brauser ja terminal plaadituna kõrvuti](images/navigation-browser-terminal.webp)

Seejärel saad vajutada `Super + J`, et laduda need üksteise peale, selle asemel et kõrvuti:

![Brauser laotud terminali peale](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity Monitor. See ilmub hõljuva aknana, tiitliribaga, millest seda lohistada, ja nuppudega selle minimeerimiseks, maksimeerimiseks, plaatimiseks ja sulgemiseks. Iga hõljuv aken saab ühe, kus iganes see asub. Saad selle plaaditud teha selle plaatimisnupu või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest plaaditud aknal tiitliriba ei ole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli plaaditud akent: brauser, terminal, Activity Monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Need on kiirklahvid, mida kasutad terve päeva. Täielik loend on [kiirklahvides](10-hotkeys.md) ja `Super + K` näitab seda ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Liiguta fookus selles suunas asuvale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus edasi sellel küljel asuvale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas asuvaga |
| `Super + 2` | Mine teise tööruumi |
| `Super + Shift + 2` | Liiguta fookuses olev aken teise tööruumi (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Liiguta fookuses olev aken teise tööruumi ilma sellele lülitumata |
| `Super + W` or `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülemist riba säilitades |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad `Super` all ja kasutad hiirt aknale klõpsamiseks, saad ümber paigutada, kus see asub. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10 ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida see näitab.

- `Super + 2` läheb selle monitori teise tööruumi, millel sa oled.
- `Super + Tab` liigub läbi selle monitori tööruumide, millel sa oled.
- `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas asuvale monitorile, selle tööruumile, mida see näitab.
- `Super + Shift + Alt + Arrows` liigutab tööruumi, millel sa oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööruumid, kui sa selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle. See hoiab kõiki aknaid, mille sa ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid väiksemaks kahandama.

![Dwindle paigutus kolme aknaga, mis jagavad ühte tööruumi](images/navigation-dwindle-layout.webp)

Aga saad valida ka tööruumi muutmise kerivaks paigutuseks, kus aknad on joondatud kõrvuti, väljaspool ekraani nähtavat serva. Või saad muuta selle hõljuvaks, kus aknad kattuvad vabalt ja sa paigutad need ise.

![Keriv paigutus kahe täiskõrguses aknaga ja teatega, et tööruumi paigutuseks on määratud keriv](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab üksiku tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` läbib need teistpidi.

Ülemine riba tähistab tööruumi, millel sa oled, selle paigutusega: ruut dwindle jaoks, kolmnurk hõljuva jaoks ja ring keriva jaoks. Selle märgi klõpsamine vahetab samuti paigutust läbi ning samuti teeb seda ekraaniklahv sülearvutitel, millel see on.

Valik on tööruumipõhine ja see püsib. Nii saad hoida tööruumi 1 dwindle peal sirvimiseks ja tööruumi 2 kerival paigutusel koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis hõljub niikuinii (üks, mille sa `Super + T` abil välja hüppasid, või rakendus, mis avaneb alati hõljuvana), jääb hõljuma, kui tööruum läheb tagasi plaatimisele.

### Vaikepaigutus

Uued tööruumid ja kõik, millele sa ei ole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vali see _Välimus > Tööruumi paigutus_ alt: Plaativ, Hõljuv või Keriv. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

Vaikepaigutuse muutmine lähtestab iga akendeta tööruumi sellele, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknana tööruumil, millelt see lahkus.

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ning sa liigutad ja määrad nende suuruse ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, plaatimiseks ja sulgemiseks.

![Hõljuv tööruum kattuvate akendega, igal tiitliriba ja minimeerimis-, maksimeerimis-, plaatimis- ja sulgemisnupud](images/navigation-floating-workspace.webp)

- Klõpsa aknal, et tuua see ette.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliribal, et maksimeerida aken, säilitades ülemise riba nähtaval, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib samuti fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendusel, et see tagasi tuua.

Chrome ja teised Chromium-põhised brauserid saavad sama tiitliriba, sest Omarchy määrab need kasutama süsteemi tiitliriba. Brauser, mille sa oled lülitanud tagasi selle oma raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööruumil on dokk, sinu kinnitatud rakendustega, kõigega, mis töötab, ja rakenduste nupuga, mis avab iga rakenduse ruudustiku. `Super + Alt + Space` ja _Rakendused_ Omarchy menüüs avavad samuti selle ruudustiku. Dokk jääb eemale, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraani aken peidab selle täielikult.

![Dokk näidatuna kahe plaaditud akna kohal, failihaldur ja Neovim](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja ikooniga iga installitud rakenduse jaoks](images/navigation-apps-grid.webp)

| Tee seda | Et |
| --- | --- |
| Klõpsa rakendusel | Ava see või too selle aken ette. Klõpsa uuesti, et liikuda läbi selle akende |
| Keskmise nupuga klõpsa rakendusel | Ava uus aken |
| Paremklõpsa rakendusel | Hoia see dokis, võta see välja või lõpeta see |
| Lohista ikooni mööda dokki | Liiguta seda. Töötab rakenduse lohistamine teiste hulka hoiab selle seal |
| Lohista rakenduste nuppu ekraani teise serva poole | Liiguta dokk sinna |
| Paremklõpsa rakenduste nupul | Määra _Asukoht_, _Paigutus_, _Nähtavus_ ja _Taust_ |
| Paremklõpsa rakendusel ruudustikul või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule erinevalt. Files toob tagasi ainult akna tööruumilt, millel sa oled, ja muul juhul avab uue. Terminal ja Agent käivitavad alati teise akna, kuigi minimeeritud aken tuleb kõigepealt tagasi. Rakendused, mida sa dokis hoiad, on tuhmid, kui need ei tööta.

Rakenduste nupu menüü, _Välimus_ Omarchy menüüs ja käsud terminalis muudavad kõik samu sätteid:

| Säte | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Asukoht_ | Valib ekraani serva, millel dokk asub | _Välimus > Dokk > Doki asukoht_ | `omarchy dock position left` |
| _Paigutus_ | Määrab [vaikepaigutuse](#the-default-layout) | _Välimus > Tööruumi paigutus_ | `omarchy hyprland workspace layout default scrolling` |
| _Nähtavus_ | Hoiab doki alati sees, laseb esimesel rakendusel selle peita või hoiab selle alati peidetuna | _Välimus > Dokk > Doki nähtavus_ | `omarchy dock visibility always` |
| _Taust_ | Hoiab ikoonid alati _Glassy_ või _Clear_ | _Välimus > Dokk > Doki taust_ | `omarchy dock background glassy` |

Kui sa tausta ei määra, seisavad ikoonid paljalt tühjal tööruumil ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken.

Doki väljalülitamiseks kasuta _Välimus > Dokk > Doki nähtavus > Keela dokk_ või `omarchy dock visibility off`.

### Akende grupeerimine

Grupp on mitu akent, mis jagavad ühte plaati, nagu vahekaardid. Sa grupeerid aknaid `Super + G` abil. Kui oled grupis, kuulub iga aken, mille sa selle aktiivsena käivitad, gruppi. Saad nende grupeeritud akende vahel liikuda `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse grupeeritud akende juurde järjekorras.

Saad akna grupeeringust välja liigutada `Super + Alt + G` abil või kogu grupi lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad liigutada grupist väljaspool olevaid aknaid sellesse `Super + Alt + Arrows` abil.

### Akende väljahüpitamine

Saad akna selle tööruumi jaotusest välja hüpitada `Super + O` abil. See kinnitab selle hõljuva aknana, mis järgneb sulle, millisesse tööruumi sa ka ei läheks. Suurepärane videopleierite ja muu sellise jaoks.

![Activity Monitor välja hüpitama ja hõljuma kahe plaaditud akna kohal](images/navigation-popped-window.webp)

### Scratchpad tööruum

On olemas spetsiaalne täissuuruses scratchpad tööruum, mis katab tööruumi, millel sa parajasti oled. Sa pääsed sellel olevale ligi `Super + S` abil ja paigutad sinna aknaid `Super + Alt + S` abil.

See töötab hästi juhtelementide või terminali jaoks, millega sa soovid kiiresti suhelda, lahkumata praegusest tööruumist.

### Quake konsool

Lõpuks on olemas poolkõrgune Quake konsool, mis langeb alla selle tööruumi kohale, millel sa parajasti oled. Lülita see `Super + the key above Tab` abil (US-paigutustel grave) ja paiguta sinna aken `Super + Shift + the key above Tab` abil.

Esimesel avamisel käivitab see sinu vaike-[agendi](32-ai.md) või palub sul ühe valida, kui sa ei ole veel ühte valinud. Kui konsoolil on üks aken, langeb see alla keskendatud paneelina, selle asemel et ulatuda üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks scratchpadilt või konsoolilt ära saada see otse teise tööruumi millegagi nagu `Super + Shift + 1`.

### Sellega harjumine võtab aega!

Sellisel viisil töölaual navigeerimisega harjumine võtab veidi aega, aga kui oled sellega harjunud, on raske minna tagasi traditsioonilise hiirepõhise töölauakogemuse juurde!
