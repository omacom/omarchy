# Aknad ja tööruumid

Omarchy on paaniv töölaud: aknad paigutuvad ekraani täitma, selle asemel et üksteist katta, ning liigud nende ja tööruumide (virtuaalsete töölaudade) vahel klaviatuurilt. Kõik Omarchys toimub klaviatuuri kaudu. _KÕIK!_

Kui süsteem esimest korda käivitub, saad tühja tööruumi ülariba ja dokiga ning võid klõpsata dokis mõnd rakendust või ülaribal Omarchy logo. Kiire viis on aga vajutada `Super + Space`, et avada Omarchy menüü, ja sealt saad teha peaaegu kõike.

![Tühi tööruum, ülal ülariba ja all kinnitatud rakendustega dokk](images/navigation-dock.webp)

Aga Omarchy menüü pole enamasti isegi mõeldud süsteemi peamiseks juhtimisviisiks. Saad veel kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teise järel ja näed Hyprlandi paanimise võlu tegevuses:

![Brauser ja terminal kõrvuti paanitud](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need kõrvuti seismise asemel üksteise peale:

![Brauser terminali peale laotud](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity Monitor. See ilmub ujuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud selle minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. Iga ujuv aken saab sellise, kus iganes see ka ei asuks. Saad selle paanida selle paanimisnupu või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see jälle ujuvaks, sest paanitud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

![Neli paanitud akent: brauser, terminal, activity monitor ja failihaldur](images/navigation-fourway-tiling.webp)

### Ringi liikumine

Neid kiirklahve kasutad kogu päeva. Täielik loend on jaotises [kiirklahvid](10-hotkeys.md) ja `Super + K` kuvab selle ekraanil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Arrow` | Liiguta fookus selles suunas asuvale aknale. Kursor liigub selle keskele ja ekraani serval kandub fookus edasi sellel küljel asuvale monitorile |
| `Super + Shift + Arrow` | Vaheta aken selles suunas asuva aknaga |
| `Super + 2` | Mine teise tööruumi |
| `Super + Shift + 2` | Liiguta fookuses olev aken teise tööruumi (`Super + Shift + 1` liigutab selle tagasi) |
| `Super + Shift + Alt + 2` | Liiguta fookuses olev aken teise tööruumi sinna ümber lülitumata |
| `Super + W` või `Super + Q` | Sulge aken |
| `Ctrl + Alt + Delete` | Sulge kõik aknad |
| `Super + F` | Täisekraan |
| `Super + Alt + F` | Täislaius, ülariba säilitades |
| `Super + Ctrl + F` | Täisekraan akna sees (hea YouTube'i jaoks!) |

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad selle asukohta ümber korraldada. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

### Rohkem kui üks monitor

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10 ning iga monitori ülariba näitab selle enda tööruume ja seda, mida parasjagu kuvatakse.

- `Super + 2` läheb selle monitori teise tööruumi, millel parasjagu oled.
- `Super + Tab` liigub läbi selle monitori tööruumide, millel parasjagu oled.
- `Super + Shift + Ctrl + Arrows` liigutab akna, millel oled, selles suunas asuvale monitorile, selle tööruumi, mida see kuvab.
- `Super + Shift + Alt + Arrows` liigutab tööruumi, millel oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba.

Monitor säilitab oma tööruumid, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad monitori naastes tagasi oma vanade numbrite alla.

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik ühel tööruumil avatud aknad kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

![Dwindle paigutus kolme aknaga, mis jagavad üht tööruumi](images/navigation-dwindle-layout.webp)

Aga võid valida ka tööruumi muutmise kerivaks paigutuseks, kus aknad rivistuvad kõrvuti, ekraani nähtavast servast kaugemale. Või võid muuta selle ujuvaks, kus aknad katavad üksteist vabalt ja paigutad need ise.

![Keriv paigutus kahe täiskõrguses aknaga ja teatega, et tööruumi paigutuseks on määratud keriv](images/navigation-scrolling-layout.webp)

`Super + L` vajutamine muudab üksiku tööruumi ujuvaks, uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` läbib need teistpidi.

Ülariba tähistab tööruumi, millel oled, selle paigutusega: ruut tähistab dwindle'it, kolmnurk ujuvat ja ring kerivat. Selle märgi klõpsamine vahetab samuti paigutust, nagu teeb ka ekraaniklahv sülearvutitel, millel selline on.

Valik kehtib tööruumi kaupa ja see püsib. Nii saad hoida 1. tööruumi dwindle'il sirvimiseks ja 2. tööruumi kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Aken, mis hõljub niikuinii (selline, mille oled `Super + T` abil välja hüpanud, või rakendus, mis avaneb alati ujuvana), jääb ujuvaks, kui tööruum läheb tagasi paanimisele.

### Vaikepaigutus

Uued tööruumid ja kõik, millele pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vali see jaotisest _Appearance > Workspace Layout_: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

Vaikepaigutuse muutmine lähtestab sellele iga akendeta tööruumi, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, kust see lahkus.

### Ujuvad tööruumid

Ujuv tööruum toimib nagu traditsiooniline töölaud: aknad katavad üksteist ning liigutad ja muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks.

![Ujuv tööruum kattuvate akendega, igaühel tiitliriba ning minimeerimise, maksimeerimise, paanimise ja sulgemise nupud](images/navigation-floating-workspace.webp)

- Klõpsa akent, et tuua see ettepoole.
- Muuda selle suurust mis tahes servast või nurgast.
- Topeltklõpsa tiitliribal, et maksimeerida aken ülariba vaatevälja jättes, ja uuesti, et saada selle vana suurus tagasi.
- `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua.

Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy määrab need kasutama süsteemi tiitliriba. Brauser, mille oled lülitanud tagasi selle oma raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

### Dokk

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõige sellega, mis töötab, ja rakenduste nupuga, mis avab iga rakenduse ruudustiku. `Super + Alt + Space` ja _Apps_ Omarchy menüüs avavad samuti selle ruudustiku. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraaniaken peidab selle täielikult.

![Dokk kahe paanitud akna kohal kuvatuna, failihaldur ja Neovim](images/navigation-dock-windows.webp)

![Rakenduste ruudustik otsinguvälja ja iga installitud rakenduse ikooniga](images/navigation-apps-grid.webp)

| Tee seda | Et |
| --- | --- |
| Klõpsa rakendust | Ava see või too selle aken ettepoole. Klõpsa uuesti, et liikuda läbi selle akende |
| Keskmise nupuga klõpsa rakendust | Ava uus aken |
| Paremklõpsa rakendust | Hoia see dokis, võta see sealt välja või välju sellest |
| Lohista ikooni mööda dokki | Liiguta seda. Töötava rakenduse teiste hulka lohistamine jätab selle sinna |
| Lohista rakenduste nuppu ekraani teise serva poole | Liiguta dokk sinna |
| Paremklõpsa rakenduste nuppu | Määra _Position_, _Layout_, _Visibility_ ja _Background_ |
| Paremklõpsa rakendust ruudustikul või vajuta `Delete` | Desinstalli see |

Mõned rakendused vastavad klõpsule erinevalt. Files toob tagasi ainult selle tööruumi akna, millel parasjagu oled, ja avab muul juhul uue. Terminal ja Agent käivitavad alati uue akna, kuigi minimeeritud aken tuleb kõigepealt tagasi. Rakendused, mida dokis hoiad, on tuhmid, kuni nad ei tööta.

Rakenduste nupu menüü, _Appearance_ Omarchy menüüs ja käsud terminalis muudavad kõik samu sätteid:

| Säte | Mida see teeb | Omarchy menüüs | Terminalist |
| --- | --- | --- | --- |
| _Position_ | Valib ekraani serva, millel dokk asub | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Määrab [vaikepaigutuse](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Hoiab dokki alati sees, peidab selle esimese rakenduse korral või hoiab selle alati peidetuna | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Hoiab ikoone alati _Glassy_ või _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Kui sa tausta ei määra, seisavad ikoonid tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab nende taga oleva, kui tööruumil on aken.

Doki väljalülitamiseks kasuta _Appearance > Dock > Visibility > Disable_ või `omarchy dock visibility off`.

### Töölaudaikoonid

Töölaud on sellisena paljas. _Appearance > Desktop Icons_ paneb ikoonid selle vasakule või paremale küljele sinu arvuti, kodukausta, dokumentide, ketta, võrgu, brauseri, terminali, sätete ja prügikasti jaoks. Topeltklõpsa üht, et see avada.

Et omada ainult mõnda neist, nimeta need, mida soovid, järjekorras:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Akende rühmitamine

Rühm on mitu akent, mis jagavad üht paani, nagu vahekaardid. Rühmitad aknaid `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena käivitad, rühma. Nende rühmitatud akende vahel saad liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või `Super + Alt + 1/2/3/4`, et minna otse rühmitatud akende juurde järjekorras.

Akna saad rühmitusest välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad rühmast väljaspool olevaid aknaid sellesse liigutada klahvidega `Super + Alt + Arrows`.

### Akende väljahüppamine

Akna saad selle tööruumijaotusest välja hüppama panna klahvidega `Super + O`. See kinnitab selle ujuva aknana, mis järgneb sulle, mis tahes tööruumi sa ka ei läheks. Suurepärane videopleierite ja muu sarnase jaoks.

![Activity monitor välja hüpanud ja kahe paanitud akna kohal ujumas](images/navigation-popped-window.webp)

### Scratchpad tööruum

On olemas spetsiaalne täissuuruses scratchpad tööruum, mis katab selle tööruumi, millel parasjagu oled. Sellel olevale pääsed ligi klahvidega `Super + S` ja paigutad sinna aknaid klahvidega `Super + Alt + S`.

See toimib hästi juhtelementide või terminali jaoks, millega soovid praeguselt tööruumilt lahkumata kiiresti suhelda.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla üle selle tööruumi, millel parasjagu oled. Lülita seda klahvidega `Super + the key above Tab` (grave USA paigutustel) ja paiguta sinna aken klahvidega `Super + Shift + the key above Tab`.

Esimest korda avanedes käivitab see terminali. Kui eelistaksid seal oma vaike-[agent](32-ai.md), vali see jaotisest _Setup > Keyboard > Qconsole_. Masinad, mis on installitud enne selle sätte olemasolu, jäävad agendile, kuni sa seda muudad.

Kui konsool hoiab üht akent, langeb see alla keskele paigutatud paneelina, selle asemel et ulatuda üle ekraani. Pane sinna teine rakendus ja see läheb tagasi täislaiusele, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks scratchpadilt või konsoolilt ära saada see otse teise tööruumi millegi sellisega nagu `Super + Shift + 1`.

### Sellega harjumine võtab aega!

Töölaual selliselt navigeerimisega harjumine võtab natuke aega, aga kui oled harjunud, on raske traditsioonilise hiirega juhitava töölauakogemuse juurde tagasi minna!
