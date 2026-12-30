# Aknad ja tööruumid

Omarchy on paigutav töölaud: aknad paigutavad end ekraani täitma, selle asemel et kattuda, ja liigud nende vahel ning tööruumide (virtuaalsete töölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Kui süsteem esimest korda käivitub, saad tühja tööruumi ülemise riba ja dokiga ning võid klõpsata dokis mõnda rakendust või ülemisel ribal asuvat Omarchy logo. Kuid kiire viis on vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

![Tühi tööruum ülal oleva ülemise riba ja all oleva kinnitatud rakenduste dokiga](images/navigation-dock.webp)

Kuid Omarchy menüü ei ole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Saad sellest kiirem olla! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Käivitad terminali `Super + Return` ja brauseri `Super + Shift + Return`. Proovi ühte teise järel teha ja näed Hyprlandi paigutuse võlu tegevuses:

![Brauser ja terminal kõrvuti paigutatuna](images/navigation-browser-terminal.webp)

Võid seejärel vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

![Brauser terminali peale laotud](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity Monitor. See ilmub hõljuva aknana, tiitliribaga, millest seda lohistada, ning nuppudega selle minimeerimiseks, maksimeerimiseks, paigutamiseks ja sulgemiseks. Iga hõljuv aken saab ühe, kus iganes see on. Saad selle paigutada selle paigutusnupu abil või `Super + T` (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest paigutatud aknal ei ole tiitliriba). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli paigutatud akent: brauser, terminal, Activity Monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Need on kiirklahvid, mida kasutad terve päeva. Täielik loend on [kiirklahvides](10-hotkeys.md) ja `Super + K` näitab seda ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Vii fookus selles suunas asuvale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus sellel küljel asuvale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas asuvaga |
| `Super + 2` | Mine teisele tööruumile |
| `Super + Shift + 2` | Vii fookuses olev aken teisele tööruumile (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Vii fookuses olev aken teisele tööruumile sinna lülitumata |
| `Super + W` või `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülemist riba säilitades |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad `Super` all ja kasutad hiirt aknale klõpsamiseks, saad muuta, kus see asub. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10 ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida see parajasti näitab.

- `Super + 2` läheb selle monitori teisele tööruumile, millel oled.
- `Super + Tab` liigub ringiga läbi selle monitori tööruumide, millel oled.
- `Super + Shift + Ctrl + Arrows` viib akna, millel oled, selles suunas asuvale monitorile, selle tööruumile, mida see näitab.
- `Super + Shift + Alt + Arrows` viib tööruumi, millel oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööruumid, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast sellel juba olevaid, ja lähevad monitori naastes tagasi oma vanade numbrite alla.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle. See hoiab kõik aknad, mille ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid selleks väiksemaks kahandama.

![Dwindle paigutus kolme aknaga ühte tööruumi jagamas](images/navigation-dwindle-layout.webp)

Kuid võid valida ka tööruumi muutmise kerivaks paigutuseks, kus aknad on kõrvuti reastatud, väljapoole ekraani nähtavat serva. Või võid muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

![Keriv paigutus kahe täiskõrgusega aknaga ja teatega, et tööruumi paigutus on seatud kerivaks](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab ühe tööruumi hõljuvaks, uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle juurde. `Super + Alt + L` läbib need teistpidi.

Ülemine riba tähistab tööruumi, millel oled, selle paigutusega: ruut dwindle korral, kolmnurk hõljuva korral ja ring keriva korral. Selle märgi klõpsamine liigub samuti paigutuste vahel ringiga ja sama teeb ekraaniklahv sülearvutitel, millel see on.

Valik on tööruumi kohta ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle peal sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis niikuinii hõljub (üks, mille tõstsid välja `Super + T` abil, või rakendus, mis avaneb alati hõljuvana), jääb hõljuma, kui tööruum läheb tagasi paigutamisele.

### Vaikepaigutus

Uued tööruumid ja kõik, millele ei ole andnud oma paigutust `Super + L` abil, kasutavad vaikepaigutust. Vali see _Välimus > Tööruumi paigutus_ alt: Paigutav, Hõljuv või Keriv. `omarchy hyprland workspace layout default scrolling` seab selle terminalist.

Vaikepaigutuse muutmine lähtestab sellele iga akendeta tööruumi, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus.

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ja liigutad ning muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paigutamiseks ja sulgemiseks.

![Hõljuv tööruum kattuvate akendega, igal tiitliriba ning minimeerimise, maksimeerimise, paigutamise ja sulgemise nupud](images/navigation-floating-workspace.webp)

- Klõpsa akent, et tuua see ettepoole.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliriba, et maksimeerida aken ülemist riba vaatevälja jättes, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib samuti fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et tuua see tagasi.

Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy seab need kasutama süsteemi tiitliriba. Brauser, mille oled lülitanud tagasi selle enda raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõigega, mis töötab, ja rakenduste nupuga, mis avab iga rakenduse ruudustiku. `Super + Alt + Space` ja _Rakendused_ Omarchy menüüs avavad selle ruudustiku samuti. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni osuti jõuab selle servani. Täisekraani aken peidab selle täielikult.

![Dokk kahe paigutatud akna, failihalduri ja Neovimi kohal näidatuna](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja ikooniga iga installitud rakenduse jaoks](images/navigation-apps-grid.webp)

| Tee seda | Et |
| --- | --- |
| Klõpsa rakendust | Ava see või too selle aken ettepoole. Klõpsa uuesti, et liikuda ringiga läbi selle akende |
| Tee rakendusel keskmine klõps | Ava uus aken |
| Tee rakendusel paremklõps | Hoia seda dokis, võta see sealt välja või lõpeta see |
| Lohista ikooni piki dokki | Liiguta seda. Töötava rakenduse teiste sekka lohistamine hoiab selle seal |
| Lohista rakenduste nuppu ekraani teise serva poole | Liiguta dokk sinna |
| Tee rakenduste nupul paremklõps | Sea _Asukoht_, _Paigutus_, _Nähtavus_ ja _Taust_ |
| Tee ruudustikul rakendusel paremklõps või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule teisiti. Files toob tagasi ainult akna tööruumilt, millel oled, ja avab muidu uue. Terminal ja Agent käivitavad alati uue akna, kuigi minimeeritud aken tuleb kõigepealt tagasi. Rakendused, mida dokis hoiad, on tuhmid, kuni need ei tööta.

Rakenduste nupu menüü, _Välimus_ Omarchy menüüs ja terminali käsud muudavad kõik samu seadeid:

| Seade | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Asukoht_ | Valib ekraani serva, millel dokk asub | _Välimus > Dokk > Asukoht_ | `omarchy dock position left` |
| _Paigutus_ | Seab [vaikepaigutuse](#the-default-layout) | _Välimus > Tööruumi paigutus_ | `omarchy hyprland workspace layout default scrolling` |
| _Nähtavus_ | Hoiab dokki alati nähtaval, laseb esimesel rakendusel selle peita või hoiab seda alati peidetuna | _Välimus > Dokk > Nähtavus_ | `omarchy dock visibility always` |
| _Taust_ | Hoiab ikoone alati _Glassy_ või _Clear_ | _Välimus > Dokk > Taust_ | `omarchy dock background glassy` |

Kui sa tausta ei sea, seisavad ikoonid tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken.

Dokki väljalülitamiseks kasuta _Välimus > Dokk > Nähtavus > Keela_ või `omarchy dock visibility off`. See tuleb seejärel välja ainult siis, kui aken on minimeeritud, et saaksid selle akna tagasi, välja arvatud juhul, kui ribal on [aknaloend või menüüriba](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Töölauaikoonid

Töölaud on sellisena paljas, nagu see tuleb. _Välimus > Töölauaikoonid_ paneb ikoonid selle vasakule või paremale küljele sinu arvuti, kodukausta, dokumentide, ketta, võrgu, brauseri, terminali, seadete ja prügikasti jaoks. Topeltklõpsa ühte, et see avada.

Et omada ainult mõnda neist, nimeta need, mida soovid, järjekorras:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Akende rühmitamine

Rühm on mitu akent, mis jagavad ühte paigutust, nagu vahekaardid. Rühmitad aknaid `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille käivitad sel ajal, kui see on aktiivne, rühma. Saad liikuda nende rühmitatud akende vahel `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse rühmitatud akende juurde järjekorras.

Saad akna rühmitamisest välja liigutada `Super + Alt + G` abil või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad aknaid rühmast väljastpoolt sinna sisse liigutada `Super + Alt + Arrows` abil.

### Akende välja tõstmine

Saad tõsta akna välja selle tööruumi jaotusest `Super + O` abil. See kinnitab selle hõljuva aknana, mis järgneb sulle, ükskõik millisele tööruumile lähed. Suurepärane videopleierite ja muu sarnase jaoks.

![Activity Monitor välja tõstetuna ja hõljumas kahe paigutatud akna kohal](images/navigation-popped-window.webp)

### Scratchpad tööruum

On olemas spetsiaalne täissuuruses scratchpad tööruum, mis katab selle tööruumi, millel parajasti oled. Pääsed sellel olevale ligi `Super + S` abil ja paigutad aknad sinna `Super + Alt + S` abil.

See töötab hästi juhtelementide või terminali jaoks, millega soovid kiiresti suhelda praeguselt tööruumilt lahkumata.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla selle tööruumi kohale, millel parajasti oled. Lülita seda `Super + the key above Tab` abil (USA paigutustel grave) ja paiguta aken sinna `Super + Shift + the key above Tab` abil.

Esimest korda avanedes käivitab see terminali. Kui eelistaksid seal oma vaike[agenti](32-ai.md), vali see _Seadistus > Klaviatuur > Qconsole_ alt. Masinad, mis on installitud enne selle seade olemasolu, jäävad agendile, kuni selle ära muudad.

Kui konsoolil on üks aken, langeb see alla keskele paigutatud paneelina, mitte ekraani ulatuses. Pane sellele teine rakendus ja see läheb tagasi täislaiusele, et neil kahel oleks ruumi kõrvuti istuda.

Akna liigutamiseks scratchpadilt või konsoolilt ära saada see otse teisele tööruumile millegagi nagu `Super + Shift + 1`.

### Sellega tuleb veidi harjuda!

Võtab veidi aega, et harjuda oma töölaual niimoodi navigeerima, kuid kui oled harjunud, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
