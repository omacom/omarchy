# Aknad ja tööalad

Omarchy on paaniv töökeskkond: aknad seavad end ekraani täitma, selle asemel et üksteisega kattuda, ja sa liigud nende vahel ning tööalade (virtuaalsete töölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Kiireim viis seda õppida on lasta Omil sul ette näidata: vali Omarchy menüüst _Learn > Tour with Omi_ või klõpsa teavitust, mille saad uuel installil. Ta avab mõne rakenduse, liigutab neid ringi ja laseb sul seejärel kiirklahve ise proovida. See võtab paar minutit, lülitab heli sisse, kui see on vaigistatud, ja lõpeb klahvikombinatsiooniga `Super + D`.

Kui süsteem esimest korda käivitub, saad tühja tööala ülariba ja dokiga ning saad klõpsata dokis rakendust või ülaribal Omarchy logo. Kiirtee on aga vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

![Tühi tööala ülaribaga ülal ja kinnitatud rakenduste dokiga all](images/navigation-dock.webp)

Omarchy menüü pole aga isegi mõeldud süsteemi peamiseks kasutamisviisiks enamiku ajast. Saad veel kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi üht teise järel ja näed Hyprlandi paanimise võlu tegevuses:

![Brauser ja terminal kõrvuti paanitult](images/navigation-browser-terminal.webp)

Seejärel saad vajutada `Super + J`, et laduda need kõrvuti asemel üksteise peale:

![Brauser terminali peale laotud](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad vahetada.

Proovi nüüd `Super + Shift + T`, et käivitada Activity Monitor. See ilmub ujuva aknana, millel on tiitliriba, millest seda lohistada, ja nupud selle minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. Iga ujuv aken saab selle, kus see ka ei asuks. Saad selle paanida selle paanimisnupu või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see uuesti ujuvaks, sest paanitud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli paanitud akent: brauser, terminal, Activity Monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Need on kiirklahvid, mida kasutad kogu päeva. Täielik loend on lehel [kiirklahvid](10-hotkeys.md) ja `Super + K` näitab seda ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Liiguta fookus selles suunas olevale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus edasi sellel küljel olevale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas oleva vastu |
| `Super + 2` | Mine teisele tööalale |
| `Super + Shift + 2` | Liiguta fookuses aken teisele tööalale (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Liiguta fookuses aken teisele tööalale sinna ümber lülitumata |
| `Super + W` või `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülariba säilitades |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad selle asukohta ümber korraldada. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööalad 1 kuni 10 ja iga monitori ülariba näitab selle oma tööalasid ja seda, mida ta parajasti näitab.

- `Super + 2` läheb selle monitori teisele tööalale, millel sa oled.
- `Super + Tab` liigub läbi selle monitori tööalade, millel sa oled.
- `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas olevale monitorile, selle tööalale, mida see näitab.
- `Super + Shift + Alt + Arrows` liigutab tööala, millel sa oled, selles suunas olevale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööalad, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast sellel juba olevaid, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõiki ühel tööalal avatud aknaid kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

![Dwindle paigutus kolme aknaga, mis jagavad üht tööala](images/navigation-dwindle-layout.webp)

Aga saad ka valida, et muuta tööala kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, väljaspool ekraani nähtavat serva. Või saad muuta selle ujuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

![Keriv paigutus kahe täiskõrgusega aknaga ja teatega, et tööala paigutus on seatud kerivaks](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab ühe tööala ujuvaks, uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` käib need läbi teistpidi.

Ülariba tähistab tööala, millel oled, selle paigutusega: ruut dwindle'i jaoks, kolmnurk ujuva jaoks ja ring keriva jaoks. Selle märgi klõpsamine vahetab samuti paigutust läbi, nagu teeb ka ekraaniklahv sülearvutitel, millel see on.

Valik on tööala kaupa ja see jääb püsima. Nii saad hoida tööala 1 dwindle'il sirvimiseks ja tööala 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis ujub niikuinii (selline, mille oled `Super + T` abil välja hüpitANud, või rakendus, mis avaneb alati ujuvana), jääb ujuma, kui tööala läheb tagasi paanimisele.

### Vaikepaigutus

Uued tööalad ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vali see jaotises _Appearance > Workspace Layout_: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` seab selle terminalist.

Vaikepaigutuse muutmine lähtestab iga akendeta tööala sellele, samas kui akendega tööala säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööalal, kust see lahkus.

### Ujuvad tööalad

Ujuv tööala töötab nagu traditsiooniline töölaud: aknad kattuvad ning sa liigutad ja määrad nende suuruse ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks.

![Ujuv tööala kattuvate akendega, igal tiitliriba ning minimeerimis-, maksimeerimis-, paanimis- ja sulgemisnupud](images/navigation-floating-workspace.webp)

- Klõpsa akent, et tuua see ette.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliriba, et maksimeerida aken ülariba nähtavale jättes, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib ka fookuses akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua.

Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy seab need kasutama süsteemi tiitliriba. Brauser, mille oled lülitanud tagasi oma raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööalal on dokk, sinu kinnitatud rakendustega, kõigega, mis töötab, ja rakenduste nupuga, mis avab kõigi rakenduste ruudustiku. `Super + Alt + Space` ja Omarchy menüüs _Apps_ avavad samuti selle ruudustiku. Dokk püsib väljas, kuni tööala on tühi, ja kui tööalal on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraanaken peidab selle täielikult.

![Dokk kahe paanitud akna, failihalduri ja Neovimi kohal](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja iga installitud rakenduse ikooniga](images/navigation-apps-grid.webp)

| Tee nii | Selleks |
| --- | --- |
| Klõpsa rakendust | Ava see või too selle aken ette. Klõpsa uuesti, et liikuda läbi selle akende |
| Keskmine klõps rakendusel | Ava uus aken |
| Paremklõps rakendusel | Hoia see dokis, võta see välja või lõpeta see |
| Lohista ikooni piki dokki | Liiguta seda. Töötava rakenduse lohistamine teiste hulka hoiab selle seal |
| Lohista rakenduste nuppu teise ekraaniserva poole | Liiguta dokk sinna |
| Paremklõps rakenduste nupul | Sea _Position_, _Layout_, _Visibility_ ja _Background_ |
| Paremklõps ruudustikul rakendusel või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule teisiti. Files toob tagasi ainult akna tööalalt, millel sa oled, ja avab muidu uue. Terminal ja Agent käivitavad alati teise akna, kuigi minimeeritud aken tuleb enne tagasi. Rakendused, mida hoiad dokis, on tuhmid, kuni nad ei tööta.

Rakenduste nupu menüü, Omarchy menüüs _Appearance_ ja terminali käsud muudavad kõik samu seadeid:

| Seade | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Position_ | Valib ekraani serva, millel dokk asub | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Seab [vaikepaigutuse](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Hoiab doki alati sees, laseb esimesel rakendusel selle peita või hoiab selle alati peidetuna | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Hoiab ikoone alati _Glassy_ või _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kui sa tausta ei sea, seisavad ikoonid tühjal tööalal paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööalal on aken.

Doki väljalülitamiseks kasuta _Appearance > Dock > Visibility > Disable_ või `omarchy dock visibility off`. See tuleb siis välja ainult siis, kui aken on minimeeritud, et saaksid selle akna tagasi, välja arvatud juhul, kui ülaribal on [akende loend või menüüriba](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Töölauaikoonid

Töölaud on sellisena paljas. _Appearance > Desktop Icons_ paneb ikoonid selle vasakule või paremale küljele sinu arvuti, kodukausta, dokumentide, ketta, võrgu, brauseri, terminali, seadete ja prügikasti jaoks. Topeltklõpsa üht, et see avada.

Et omada ainult mõnda neist, nimeta need, mida soovid, järjekorras:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Akende rühmitamine

Rühm on mitu akent, mis jagavad üht paani, nagu vahelehed. Aknaid rühmitad `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena käivitad, rühma. Nende rühmitatud akende vahel saad liikuda `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse rühmitatud akende juurde järjekorras.

Saad akna rühmast välja liigutada `Super + Alt + G` abil või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad liigutada rühmast väljaspool olevaid aknaid sinna sisse `Super + Alt + Arrows` abil.

### Akende väljahüpitamine

Saad akna selle tööala jaotusest välja hüpitada `Super + O` abil. See kinnitab selle ujuva aknana, mis järgneb sulle, mis tahes tööalale sa lähed. Suurepärane videopleierite ja muu sellise jaoks.

![Activity Monitor välja hüpitATud ja kahe paanitud akna kohal ujumas](images/navigation-popped-window.webp)

### Scratchpad-tööala

On olemas spetsiaalne täissuuruses scratchpad-tööala, mis katab mis tahes tööala, millel sa parajasti oled. Sellel olevale pääsed ligi `Super + S` abil ja aknaid paigutad sinna `Super + Alt + S` abil.

See töötab hästi juhtnuppude või terminali jaoks, millega soovid kiiresti suhelda praeguselt tööalalt lahkumata.

### Quake konsool

Lõpuks on olemas poolkõrgusega Quake konsool, mis langeb alla üle mis tahes tööala, millel sa parajasti oled. Lülita seda `Super + the key above Tab` abil (USA paigutustel grave) ja paiguta aken sinna `Super + Shift + the key above Tab` abil.

Esimesel avamisel käivitab see terminali. Kui eelistad seal oma vaike[agenti](32-ai.md), vali see jaotises _Setup > Keyboard > Qconsole_. Masinad, mis installiti enne selle seade olemasolu, jäävad agendile, kuni sa seda muudad.

Kui konsoolil on üks aken, langeb see alla tsentreeritud paneelina, selle asemel et ulatuda üle ekraani. Pane sinna teine rakendus ja see läheb tagasi täislaiusele, nii et kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas scratchpadilt või konsoolilt ära saada see otse teisele tööalale millegagi nagu `Super + Shift + 1`.

### Sellega tuleb harjuda!

Võtab natuke aega, et harjuda oma töölauda niimoodi navigeerima, aga kui sa seda teed, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
