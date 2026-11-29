# Navigeerimine

Kõik Omarchys toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa ainult hiirega sõna otseses mõttes mitte midagi teha. Aga sa saad vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

Aga Omarchy menüü pole isegi mõeldud olema enamasti peamine viis süsteemi kasutada. Me saame sellest kiiremini! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad `Super + Return` ja brauseri `Super + Shift + Return`. Proovi üht teise järel ja näed Hyprlandi paanide paigutuse võlu toimimas:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel saad vajutada `Super + J`, et need üksteise peale virnastada, mitte kõrvuti asetada:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et need kõrvuti asenditesse tagasi viia. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub hõljuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. Iga hõljuv aken saab sellise, kus iganes see asub. Sa saad selle paanida selle paanimisnupu abil või `Super + T` abil (ja vajuta seda uuesti, et see jälle hõljuvaks muuta, sest paanitud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Sa navigeerid akna juurde, mille tahad aktiivseks muuta, `Super + Arrow` abil. See vahetab fookuse ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel olevale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad praegu fookuses oleva rakenduse teisele tööruumile. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab praegu fookuses oleva rakenduse teisele tööruumile sinna vahetumata).

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10. `Super + 2` läheb selle monitori teisele tööruumile, millel sa oled, ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida see parajasti näitab. `Super + Tab` liigub ringiga läbi selle monitori tööruumide, millel sa oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas olevale monitorile, selle näidatavale tööruumile, ja `Super + Shift + Alt + Arrows` liigutab tööruumi, millel sa oled, selles suunas olevale monitorile, kus see võtab sama numbri, kui see on vaba. Monitor säilitab oma tööruumid, kui sa selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad monitori naastes oma vanade numbrite alla tagasi.

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad selle asukohta ümber paigutada. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged `Super + W` või `Super + Q` abil (ja kõik aknad sulged `Ctrl + Alt + Delete` abil).

Sa saad minna ka täisekraanile `Super + F` abil või isegi lihtsalt täislaiusesse (ülemine riba säilib) `Super + Alt + F` abil või täisekraanile akna sees `Super + Ctrl + F` abil (hea YouTube'i jaoks!).

### Dwindle vs kerimispaigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik aknad, mille sa ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aga sa saad valida ka tööruumi muutmise kerimispaigutuseks, kus aknad on kõrvuti reas, ekraani nähtavast servast kaugemal. Või sa saad muuta selle hõljuvaks, kus aknad kattuvad vabalt ja sa paigutad need ise.

`Super + L` vajutamine muudab üksiku tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle dwindle'isse tagasi. `Super + Alt + L` käib need läbi teistpidi. Aken, mis hõljub niikuinii — selline, mille sa `Super + T` abil välja hüpitasid, või rakendus, mis avaneb alati hõljuvana — jääb hõljuma, kui tööruum läheb tagasi paanimisele. Ülemine riba tähistab tööruumi, millel sa oled, selle paigutusega: ruut dwindle'i puhul, kolmnurk hõljuva puhul ja ring keriva puhul. Selle märgi klõpsamine vahetab paigutust samuti ringiga, ja seda teeb ka ekraaniklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik on tööruumi kaupa ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle'il sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerimispaigutust vaikepaigutusena, saad selle seada failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ja sa liigutad ning muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua. Klõpsa akent, et see ette tuua. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et aken maksimeerida, jättes ülemise riba nähtavale, ja uuesti, et selle vana suurus tagasi saada. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööruumil on dokk, sinu kinnitatud rakendustega, kõigega, mis parajasti töötab, ja iga rakenduse ruudustikuga rakenduste nupu taga, mille avavad ka `Super + Alt + Space` ja Omarchy menüüs olev _Apps_. Paremklõpsa ruudustikul rakendust või vajuta `Delete`, et see desinstallida. Klõpsa rakendust, et see avada või selle aken ette tuua; klõpsa uuesti, et selle aknaid ringiga läbi käia. Files toob tagasi ainult akna tööruumilt, millel sa oled, ja avab muidu uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb kõigepealt tagasi. Keskmine klõps avab uue akna. Lohista ikooni mööda dokki, et seda liigutada; töötava rakenduse teiste sekka lohistamine hoiab selle seal. Paremklõpsa, et rakendus dokis hoida, see sealt välja võtta või see sulgeda. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraanaken peidab selle täielikult. Lohista rakenduste nuppu teise ekraaniserva poole, et dokk sinna liigutada. Paremklõpsa seda _Position_ jaoks, et serv valida, _Layout_ jaoks, et vaikepaigutus seada, nagu _Appearance > Workspace Layout_ teeb, ja _Visibility_ jaoks, et dokk alati sees hoida, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` seab selle terminalist. Asukoht on ka _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` seab selle terminalist. Rakendused, mida sa dokis hoiad, on tuhmid, kuni nad ei tööta. Et dokk ainult hõljuvate tööruumide jaoks hoida, kasuta _Appearance > Dock > Dock Only on Floating_ või `omarchy dock tiling off`.

Uued tööruumid ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab sellele iga akendeta tööruumi, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus. Vali see _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` seab selle terminalist.

### Akende rühmitamine

Aknaid saab rühmitada `Super + G` abil. Kui oled rühmas, kuulub iga aken, mille sa selle aktiivsena käivitad, rühma. Sa saad nende rühmitatud akende vahel liikuda `Super + Ctrl + Arrow Left/Right` abil või `Super + Alt + 1/2/3/4` abil, et minna otse rühmitatud akende juurde järjekorras.

Sa saad akna rühmitusest välja liigutada `Super + Alt + G` abil või kogu rühma laiali lammutada, vajutades uuesti `Super + G`. Lõpuks saad aknaid väljastpoolt rühma selle sisse liigutada `Super + Alt + Arrows` abil.

### Akende väljahüpitamine

Sa saad akna selle tööruumi jaotusest välja hüpitada `Super + O` abil. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööruumile sa lähed. Suurepärane videopleierite ja muu sarnase jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-tööruum

On olemas spetsiaalne täissuuruses scratchpad-tööruum, mis katab selle tööruumi, millel sa parajasti oled. Sa pääsed sellel olevale juurde `Super + S` abil ja sa paigutad aknad sinna `Super + Alt + S` abil.

See töötab hästi juhtelementide või terminali jaoks, millega tahad kiiresti suhelda praeguselt tööruumilt lahkumata.

### Quake-konsool

Lõpuks on olemas poolkõrge Quake-konsool, mis langeb alla üle selle tööruumi, millel sa parajasti oled. Lülita seda `Super + the key above Tab` abil (US paigutustel grave) ja paiguta aken sinna `Super + Shift + the key above Tab` abil.

Esimesel avamisel käivitab see sinu vaikeagendi või palub sul ühe valida, kui sa pole veel ühte valinud. Kui konsool hoiab ühte akent, langeb see alla keskele paigutatud paneelina, mitte ei ulatu üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas scratchpadilt või konsoolilt ära saada see otse teisele tööruumile millegi sellisega nagu `Super + Shift + 1`.

### Sellega tuleb veidi harjuda!

Oma töölaual niimoodi navigeerimisega harjumine võtab veidi aega, aga kui sa sellega harjud, on raske traditsioonilise hiirega juhitava töölauakogemuse juurde tagasi minna!
