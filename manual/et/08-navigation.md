# Aknad ja tööruumid

Omarchy on plaativ töölaud: aknad paigutavad end ekraani täitma, selle asemel et kattuda, ja sa liigud nende ning tööruumide (virtuaaltöölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Kui süsteem esimest korda käivitub, saad tühja tööruumi ülemise riba ja dokiga ning saad klõpsata dokis rakendust või ülemisel ribal Omarchy logo. Kuid kiire viis on vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

![Tühi tööruum ülemise ribaga üleval ja kinnitatud rakenduste dokiga all](images/navigation-dock.webp)

Kuid Omarchy menüü pole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Saad veel kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Käivitad terminali `Super + Return` ja brauseri `Super + Shift + Return`. Proovi üht teise järel ja näed Hyprlandi plaatimise võlu tegevuses:

![Brauser ja terminal kõrvuti plaaditud](images/navigation-browser-terminal.webp)

Seejärel saad vajutada `Super + J`, et virnastada need üksteise peale, selle asemel et need oleksid kõrvuti:

![Brauser terminali peale virnastatud](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity Monitor. See ilmub hõljuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud selle minimeerimiseks, maksimeerimiseks, plaatimiseks ja sulgemiseks. Iga hõljuv aken saab selle, kus iganes see asub. Saad selle plaatida selle plaatimisnupu või `Super + T` abil (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest plaaditud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli plaaditud akent: brauser, terminal, activity monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Need on kiirklahvid, mida kasutad terve päeva. Täielik loend on jaotises [kiirklahvid](10-hotkeys.md) ja `Super + K` näitab seda ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Liiguta fookus selles suunas asuvale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus edasi sellel küljel asuvale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas asuva aknaga |
| `Super + 2` | Mine teise tööruumi |
| `Super + Shift + 2` | Liiguta fookuses olev aken teise tööruumi (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Liiguta fookuses olev aken teise tööruumi, sinna ümber lülitumata |
| `Super + W` või `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülemine riba jääb alles |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad all `Super` ja kasutad hiirt aknale klõpsamiseks, saad ümber korraldada, kus see asub. Kui hoiad all `Super` ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10 ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida see parajasti näitab.

- `Super + 2` läheb selle monitori teise tööruumi, millel sa oled.
- `Super + Tab` liigub läbi selle monitori tööruumide, millel sa oled.
- `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas asuvale monitorile, selle tööruumile, mida see näitab.
- `Super + Shift + Alt + Arrows` liigutab tööruumi, millel sa oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööruumid, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle. See hoiab kõik aknad, mille ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid selleks väiksemaks kahandama.

![Dwindle paigutus kolme aknaga ühte tööruumi jagamas](images/navigation-dwindle-layout.webp)

Kuid saad ka valida, et muuta tööruum kerivaks paigutuseks, kus aknad on kõrvuti ritta seatud, ekraani nähtavast servast kaugemale. Või saad muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

![Keriv paigutus kahe täiskõrgusega aknaga ja teatega, et tööruumi paigutuseks on seatud keriv](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab ühe tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle dwindle juurde tagasi. `Super + Alt + L` läbib need teistpidi.

Ülemine riba tähistab tööruumi, millel sa oled, selle paigutusega: ruut dwindle jaoks, kolmnurk hõljuva jaoks ja ring keriva jaoks. Selle märgi klõpsamine vahetab samuti paigutust, nagu teeb seda ka kuvaklahv sülearvutitel, millel see on.

Valik kehtib tööruumi kaupa ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle peal sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis hõljub niikuinii (üks, mille tõstsid välja `Super + T` abil, või rakendus, mis avaneb alati hõljuvana), jääb hõljuma, kui tööruum läheb plaatimise juurde tagasi.

### Vaikepaigutus

Uued tööruumid ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vali see jaotises _Välimus > Tööruumi paigutus_: Plaatimine, Hõljuv või Keriv. `omarchy hyprland workspace layout default scrolling` seab selle terminalist.

Vaikeseade muutmine lähtestab iga akendeta tööruumi sellele, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus.

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ning liigutad ja määrad nende suuruse ise. Iga aken saab sinu teema värvides tiitliriba nuppudega minimeerimiseks, maksimeerimiseks, plaatimiseks ja sulgemiseks.

![Hõljuv tööruum kattuvate akendega, igaühel tiitliriba ning minimeerimise, maksimeerimise, plaatimise ja sulgemise nupud](images/navigation-floating-workspace.webp)

- Klõpsa akent, et tuua see ette.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliriba, et maksimeerida aken, hoides ülemise riba nähtaval, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib samuti fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et tuua see tagasi.

Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy seab need kasutama süsteemi tiitliriba. Brauser, mille oled lülitanud tagasi selle enda raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõigega, mis töötab, ja rakenduste nupuga, mis avab iga rakenduse ruudustiku. `Super + Alt + Space` ja _Apps_ Omarchy menüüs avavad samuti selle ruudustiku. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni osuti jõuab selle servani. Täisekraanaken peidab selle täielikult.

![Dokk kahe plaaditud akna kohal näidatud, failihaldur ja Neovim](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja iga installitud rakenduse ikooniga](images/navigation-apps-grid.webp)

| Tee nii | Selleks |
| --- | --- |
| Klõpsa rakendust | Ava see või too selle aken ette. Klõpsa uuesti, et liikuda läbi selle akende |
| Keskmise nupuga klõpsa rakendust | Ava uus aken |
| Paremklõpsa rakendust | Hoia see dokis, võta see sealt välja või välju sellest |
| Lohista ikooni mööda dokki | Liiguta seda. Töötava rakenduse lohistamine teiste sekka hoiab selle seal |
| Lohista rakenduste nuppu ekraani teise serva poole | Liiguta dokk sinna |
| Paremklõpsa rakenduste nuppu | Sea _Asukoht_, _Paigutus_, _Nähtavus_ ja _Taust_ |
| Paremklõpsa ruudustikul rakendust või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule teisiti. Files toob tagasi ainult akna tööruumilt, millel sa oled, ja avab muul juhul uue. Terminal ja Agent käivitavad alati teise akna, kuigi minimeeritud aken tuleb kõigepealt tagasi. Rakendused, mida dokis hoiad, on tuhmid, kuni need ei tööta.

Rakenduste nupu menüü, _Välimus_ Omarchy menüüs ja käsud terminalis muudavad kõik samu sätteid:

| Säte | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Asukoht_ | Valib ekraani serva, millel dokk asub | _Välimus > Dokk > Asukoht_ | `omarchy dock position left` |
| _Paigutus_ | Seab [vaikepaigutuse](#the-default-layout) | _Välimus > Tööruumi paigutus_ | `omarchy hyprland workspace layout default scrolling` |
| _Nähtavus_ | Hoiab doki alati sees, laseb esimesel rakendusel selle peita või hoiab selle alati peidetuna | _Välimus > Dokk > Nähtavus_ | `omarchy dock visibility always` |
| _Taust_ | Hoiab ikoone alati _Glassy_ või _Clear_ | _Välimus > Dokk > Taust_ | `omarchy dock background glassy` |

Kui sa tausta ei sea, seisavad ikoonid tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken.

Doki väljalülitamiseks kasuta _Välimus > Dokk > Nähtavus > Keela_ või `omarchy dock visibility off`.

### Akende rühmitamine

Rühm on mitu akent, mis jagavad ühte plaati, nagu vahelehed. Rühmitad aknaid `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille käivitad sel ajal, kui see on aktiivne, rühma. Saad nende rühmitatud akende vahel liikuda `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse rühmitatud akende juurde järjekorras.

Saad akna rühmitamisest välja liigutada `Super + Alt + G` abil või võtta kogu rühma lahti, vajutades uuesti `Super + G`. Lõpuks saad liigutada rühmast väljaspool olevaid aknaid sellesse `Super + Alt + Arrows` abil.

### Akende väljatõstmine

Saad akna selle tööruumi jaotusest välja tõsta `Super + O` abil. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööruumi sa lähed. Suurepärane videopleierite ja muu sarnase jaoks.

![Activity monitor välja tõstetud ja hõljumas kahe plaaditud akna kohal](images/navigation-popped-window.webp)

### Scratchpad-tööruum

On olemas spetsiaalne täissuuruses scratchpad-tööruum, mis katab mis tahes tööruumi, millel sa parajasti oled. Pääsed sellel olevale juurde `Super + S` abil ja paigutad sinna aknaid `Super + Alt + S` abil.

See töötab hästi juhtnuppude või terminali jaoks, millega soovid kiiresti suhelda, lahkumata praeguselt tööruumilt.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla üle mis tahes tööruumi, millel sa parajasti oled. Lülita see sisse ja välja `Super + the key above Tab` abil (US paigutustel grave) ja paiguta sinna aken `Super + Shift + the key above Tab` abil.

Esimest korda, kui see avaneb, käivitab see sinu vaike[agendi](32-ai.md) või palub sul ühe valida, kui sa pole veel ühte valinud. Kui konsool hoiab ühte akent, langeb see alla tsentreeritud paneelina, selle asemel et ulatuda üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusele, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas scratchpadilt või konsoolilt ära saada see otse teise tööruumi millegagi nagu `Super + Shift + 1`.

### Sellega tuleb veidi harjuda!

Võtab veidi aega, et harjuda oma töölaual niimoodi navigeerima, kuid kui sa seda teed, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
