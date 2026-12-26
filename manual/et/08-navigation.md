# Aknad ja tööruumid

Omarchy on paanitav töölaud: aknad paigutavad end ekraani täitma, selle asemel et kattuda, ja sa liigud nende vahel ning tööruumide (virtuaalsete töölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Kui süsteem esimest korda käivitub, saad tühja tööruumi ülemise riba ja dokiga ning võid klõpsata dokis oleval rakendusel või ülemisel ribal oleval Omarchy logol. Kiire viis on aga vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

![Tühi tööruum ülemise ribaga üleval ja kinnitatud rakenduste dokiga all](images/navigation-dock.webp)

Kuid Omarchy menüü pole isegi mõeldud olema peamine viis süsteemi enamasti kasutada. Saad sellest veel kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teise järel ja näed Hyprlandi paanitamise võlu tegevuses:

![Brauser ja terminal kõrvuti paanitud](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

![Brauser terminali peale laotud](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et tagastada need kõrvutistesse asenditesse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity Monitor. See ilmub hõljuva aknana, tiitliribaga, millest seda lohistada, ning nuppudega selle minimeerimiseks, maksimeerimiseks, paanitamiseks ja sulgemiseks. Iga hõljuv aken saab ühe, kus iganes see on. Saad selle paanida selle paanitamisnupu või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest paanitud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli paanitud akent: brauser, terminal, activity monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Need on kiirklahvid, mida kasutad kogu päeva. Täielik loend on jaotises [kiirklahvid](10-hotkeys.md) ja `Super + K` näitab seda ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Liiguta fookus selles suunas olevale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus edasi sellel küljel olevale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas oleva aknaga |
| `Super + 2` | Mine teisele tööruumile |
| `Super + Shift + 2` | Liiguta fookuses olev aken teisele tööruumile (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Liiguta fookuses olev aken teisele tööruumile sinna ümber lülitumata |
| `Super + W` or `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülemist riba säilitades |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad ümber paigutada, kus see asub. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10 ja iga monitori ülemine riba näitab selle oma tööruume ja seda, mida see parajasti näitab.

- `Super + 2` läheb selle monitori teisele tööruumile, millel oled.
- `Super + Tab` liigub selle monitori tööruumide vahel, millel oled.
- `Super + Shift + Ctrl + Arrows` liigutab akna, millel oled, selles suunas olevale monitorile, selle tööruumile, mida see näitab.
- `Super + Shift + Alt + Arrows` liigutab tööruumi, millel oled, selles suunas olevale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööruumid, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad tagasi oma vanade numbrite alla, kui monitor naaseb.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik aknad, mille ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid väiksemaks kahandama.

![Dwindle paigutus kolme aknaga, mis jagavad ühte tööruumi](images/navigation-dwindle-layout.webp)

Kuid võid ka valida tööruumi muutmise kerivaks paigutuseks, kus aknad on kõrvuti reastatud, kuva nähtavast servast kaugemale. Või võid muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

![Keriv paigutus kahe täiskõrgusega aknaga ja teatega, et tööruumi paigutus on seatud kerivaks](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab ühe tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus tagastab selle dwindle'isse. `Super + Alt + L` läbib need teistpidi.

Ülemine riba tähistab tööruumi, millel oled, selle paigutusega: ruut dwindle'i jaoks, kolmnurk hõljuva jaoks ja ring keriva jaoks. Selle märgi klõpsamine vahetab samuti paigutust ja sama teeb kuvaklahv sülearvutitel, millel see on.

Valik kehtib tööruumi kaupa ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle'il sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis hõljub niikuinii (üks, mille `Super + T` abil välja hüppasid, või rakendus, mis avaneb alati hõljuvana), jääb hõljuma, kui tööruum läheb tagasi paanitamisele.

### Vaikepaigutus

Uued tööruumid ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vali see jaotisest _Välimus > Tööruumi paigutus_: Paanitamine, Hõljuv või Kerimine. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

Vaikepaigutuse muutmine lähtestab iga akendeta tööruumi sellele, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus.

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ja sa liigutad ning muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanitamiseks ja sulgemiseks.

![Hõljuv tööruum kattuvate akendega, igaühel tiitliriba ning minimeerimise, maksimeerimise, paanitamise ja sulgemise nupud](images/navigation-floating-workspace.webp)

- Klõpsa aknal, et tuua see ette.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliribal, et aken maksimeerida, hoides ülemist riba nähtaval, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib samuti fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendusel, et tuua see tagasi.

Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy seab need kasutama süsteemi tiitliriba. Brauser, mille oled tagasi lülitanud selle oma raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõigega, mis töötab, ja rakenduste nupuga, mis avab iga rakenduse ruudustiku. `Super + Alt + Space` ja Omarchy menüüs _Rakendused_ avavad samuti selle ruudustiku. Dokk jääb välja, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni osuti jõuab selle servani. Täisekraani aken peidab selle täielikult.

![Dokk kahe paanitud akna, failihalduri ja Neovimi kohal](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja iga installitud rakenduse ikooniga](images/navigation-apps-grid.webp)

| Tee seda | Et |
| --- | --- |
| Klõpsa rakendusel | Ava see või too selle aken ette. Klõpsa uuesti, et liikuda selle akende vahel |
| Keskmine klõps rakendusel | Ava uus aken |
| Paremklõps rakendusel | Hoia seda dokis, võta see välja või sulge see |
| Lohista ikooni mööda dokki | Liiguta seda. Töötava rakenduse lohistamine teiste hulka hoiab selle seal |
| Lohista rakenduste nuppu ekraani teise serva poole | Liiguta dokk sinna |
| Paremklõpsa rakenduste nupul | Määra _Asukoht_, _Paigutus_, _Nähtavus_ ja _Taust_ |
| Paremklõpsa ruudustikul rakendusel või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule teisiti. Files toob tagasi ainult akna tööruumilt, millel oled, ja avab muidu uue. Terminal ja Agent käivitavad alati teise akna, kuigi minimeeritud aken tuleb kõigepealt tagasi. Rakendused, mida dokis hoiad, on tuhmid, kui need ei tööta.

Rakenduste nupu menüü, Omarchy menüüs _Välimus_ ja terminali käsud muudavad kõik samu sätteid:

| Säte | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Asukoht_ | Valib ekraani serva, millel dokk asub | _Välimus > Dokk > Asukoht_ | `omarchy dock position left` |
| _Paigutus_ | Määrab [vaikepaigutuse](#the-default-layout) | _Välimus > Tööruumi paigutus_ | `omarchy hyprland workspace layout default scrolling` |
| _Nähtavus_ | Hoiab dokki alati sees, laseb esimesel rakendusel selle peita või hoiab seda alati peidetuna | _Välimus > Dokk > Nähtavus_ | `omarchy dock visibility always` |
| _Taust_ | Hoiab ikoone alati _Glassy_ või _Clear_ | _Välimus > Dokk > Taust_ | `omarchy dock background glassy` |

Kui sa tausta ei määra, seisavad ikoonid tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken.

Doki väljalülitamiseks kasuta _Välimus > Dokk > Nähtavus > Keela_ või `omarchy dock visibility off`.

### Töölauaikoonid

Töölaud on sellisena paljas. _Välimus > Töölauaikoonid_ paneb selle vasakule või paremale küljele ikoonid sinu arvuti, kodukausta, dokumentide, ketta, võrgu, brauseri, terminali, sätete ja prügikasti jaoks. Topeltklõpsa ühel, et see avada.

Et omada ainult mõnda neist, nimeta need, mida soovid, järjekorras:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Akende rühmitamine

Rühm on mitu akent, mis jagavad ühte paani, nagu vahelehed. Aknaid rühmitad `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena käivitad, rühma. Nende rühmitatud akende vahel saad liikuda `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse rühmitatud akende juurde järjekorras.

Akna saad rühmitusest välja liigutada `Super + Alt + G` abil või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad rühmast väljaspool olevaid aknaid sinna sisse liigutada `Super + Alt + Arrows` abil.

### Akende välja hüppamine

Akna saad selle tööruumi jaotusest välja hüppata `Super + O` abil. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööruumile sa lähed. Suurepärane videopleierite ja muu sellise jaoks.

![Activity monitor välja hüppanud ja hõljub kahe paanitud akna kohal](images/navigation-popped-window.webp)

### Scratchpadi tööruum

On olemas spetsiaalne täissuuruses scratchpadi tööruum, mis katab mis tahes tööruumi, millel parajasti oled. Sellel olevale pääsed ligi `Super + S` abil ja aknaid paned sinna `Super + Alt + S` abil.

See töötab hästi juhtelementide või terminali jaoks, millega soovid kiiresti suhelda praeguselt tööruumilt lahkumata.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla üle mis tahes tööruumi, millel parajasti oled. Lülita seda `Super + the key above Tab` abil (USA paigutustel grave) ja pane aken sinna `Super + Shift + the key above Tab` abil.

Esimesel avamisel käivitab see sinu vaike[agent](32-ai.md) või palub sul ühe valida, kui sa pole veel valinud. Kui konsool hoiab ühte akent, langeb see alla tsentreeritud paneelina, mitte ei ulatu üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna scratchpadilt või konsoolilt ära liigutamiseks saada see otse teisele tööruumile millegi sellisega nagu `Super + Shift + 1`.

### Sellega harjumine võtab aega!

Sellisel viisil töölaual navigeerimisega harjumine võtab veidi aega, kuid kui oled harjunud, on raske tagasi minna traditsioonilise hiirega juhitava töölauakogemuse juurde!
