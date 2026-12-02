# Navigeerimine

Kõik Omarchy's toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa hiirega üksi sõna otseses mõttes mitte midagi teha. Aga sa võid vajutada `Super + Space`, et Omarchy menüü esile tuua, ja siit saad teha pea kõike.

Aga Omarchy menüü ei ole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Me saame kiiremini! Kõik kõige tähtsamad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teisega järjest ja näed Hyprlandi paanide paigutuse võlu tegutsemas:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et need üksteise peale laduda, selle asemel et need kõrvuti oleksid:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et need kõrvuti asendisse tagasi viia. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub hõljuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud minimeerimiseks, maksimeerimiseks, paanina paigutamiseks ja sulgemiseks. Iga hõljuv aken saab selle, kus iganes see on. Sa võid selle paanina paigutada selle paigutusnupu abil või klahvidega `Super + T` (ja vajuta seda uuesti, et see taas hõljuvaks muuta, kuna paanina paigutatud aknal tiitliriba pole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Aktiivseks soovitud akna juurde navigeerid klahvidega `Super + Arrow`. See vahetab fookuse ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel olevale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad praegu fookuses oleva rakenduse teisele tööruumile. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab praegu fookuses oleva rakenduse teisele tööruumile sinna vahetamata).

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10. `Super + 2` läheb selle monitori teisele tööruumile, millel sa oled, ja iga monitori ülemine riba näitab selle oma tööruume ja seda, mida see parasjagu näitab. `Super + Tab` liigub ringiga läbi selle monitori tööruumide, millel sa oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas olevale monitorile, selle tööruumile, mida see näitab, ja `Super + Shift + Alt + Arrows` liigutab tööruumi, millel sa oled, selles suunas olevale monitorile, kus see võtab sama numbri, kui see on vaba. Monitor säilitab oma tööruumid, kui sa selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

Kui sa hoiad `Super` all ja kasutad hiirt aknale klõpsamiseks, saad selle asukohta ümber paigutada. Kui sa hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged klahvidega `Super + W` või `Super + Q` (ja kõik aknad sulged klahvidega `Ctrl + Alt + Delete`).

Sa võid minna ka täisekraanile klahvidega `Super + F` või isegi lihtsalt täislaiusesse (ülemist riba säilitades) klahvidega `Super + Alt + F` või täisekraanile akna sees klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik aknad, mida sa ühel tööruumil avad, kogu aeg nähtaval, isegi kui see peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aga sa võid valida ka tööruumi muutmise kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, väljaspool ekraani nähtavat serva. Või võid teha selle hõljuvaks, kus aknad kattuvad vabalt ja sa paigutad need ise.

`Super + L` vajutamine muudab ühe tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus tagastab selle dwindle'isse. `Super + Alt + L` läheb need läbi teistpidi. Aken, mis hõljub niikuinii — selline, mille sa `Super + T` abil välja tõstsid, või rakendus, mis avaneb alati hõljuvana — jääb hõljuma, kui tööruum läheb tagasi paanidena paigutamisele. Ülemine riba märgib tööruumi, millel sa oled, selle paigutusega: ruut dwindle'i jaoks, kolmnurk hõljuva jaoks ja ring keriva jaoks. Sellele märgile klõpsamine vahetab paigutust samuti ringiga läbi, ja sama teeb ekraaniklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik on tööruumi kaupa ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle'il sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui sa soovid kasutada kerivat paigutust vaikepaigutusena, saad selle seada failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Hõljuvad tööruumid

Hõljuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ning sa liigutad ja määrad nende suuruse ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanina paigutamiseks ja sulgemiseks. `Super + M` minimeerib fookuses oleva akna samuti. Minimeeritud aken ootab dokis; klõpsa selle rakendusele, et see tagasi tuua. Klõpsa aknal, et see ettepoole tuua. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et aken maksimeerida, säilitades samal ajal ülemise riba nähtavana, ja uuesti, et selle vana suurus tagasi saada. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõigega, mis töötab, ja iga rakenduse ruudustikuga rakenduste nupu taga, mille `Super + Alt + Space` ja _Apps_ Omarchy menüüs avavad samuti. Paremklõpsa ruudustikul rakendusel või vajuta `Delete`, et see desinstallida. Klõpsa rakendusel, et see avada või selle aken ettepoole tuua; klõpsa uuesti, et selle aknaid ringiga läbi käia. Files toob tagasi ainult akna tööruumilt, millel sa oled, ja avab muidu uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb kõigepealt tagasi. Keskmine klõps avab uue akna. Lohista ikooni mööda dokki, et seda liigutada; töötava rakenduse lohistamine teiste sekka jätab selle sinna. Paremklõpsa, et rakendus dokis hoida, see sealt välja võtta või sellest väljuda. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraanaken peidab selle täielikult. Lohista rakenduste nuppu teise ekraaniserva poole, et dokk sinna liigutada. Paremklõpsa sellel valiku _Position_ jaoks, et serv valida, valiku _Layout_ jaoks, et vaikepaigutus seada, nagu _Appearance > Workspace Layout_ teeb, ja valiku _Visibility_ jaoks, et dokk alati sees hoida, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` seab selle terminalist. Ikoonid seisavad klaasjal riiulil, mis hägustab kõike, mis nende taga on; _Background > Clear_ samas menüüs jätab need selle asemel paljaks, nagu _Appearance > Dock > Dock Background > Clear Dock_ ja `omarchy dock background none` teevad. Asukoht on samuti valiku _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` seab selle terminalist. Rakendused, mida sa dokis hoiad, on tuhmid, kuni nad ei tööta. Doki väljalülitamiseks kasuta valikut _Appearance > Dock > Dock Visibility > Disable Dock_ või käsku `omarchy dock visibility off`.

Uued tööruumid ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab iga akendeta tööruumi sellele, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknana tööruumil, millelt see lahkus. Vali see valiku _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` seab selle terminalist.

### Akende rühmitamine

Aknaid saab rühmitada klahvidega `Super + G`. Kui sa oled rühmas, kuulub iga aken, mille sa selle aktiivsena olles käivitad, rühma. Nende rühmitatud akende vahel saad liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või `Super + Alt + 1/2/3/4`, et minna otse rühmitatud akende juurde järjestuses.

Sa võid akna rühmitusest välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks võid rühmast väljaspool olevaid aknaid sellesse liigutada klahvidega `Super + Alt + Arrows`.

### Akende väljatõstmine

Sa võid akna selle tööruumi jaotusest välja tõsta klahvidega `Super + O`. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööruumile sa lähed. Suurepärane videopleierite ja muu sarnase jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-tööruum

On olemas spetsiaalne täissuuruses Scratchpad-tööruum, mis katab üle selle tööruumi, millel sa parasjagu oled. Sellel olevale pääsed ligi klahvidega `Super + S` ja aknaid paigutad sinna klahvidega `Super + Alt + S`.

See töötab hästi juhtelementide või terminali jaoks, millega sa tahad kiiresti suhelda praeguselt tööruumilt lahkumata.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla üle selle tööruumi, millel sa parasjagu oled. Lülita see klahvidega `Super + the key above Tab` (US paigutustel grave) ja paiguta aken sinna klahvidega `Super + Shift + the key above Tab`.

Esimest korda avanedes käivitab see sinu vaikeagendi või palub sul ühe valida, kui sa pole veel ühte valinud. Kui konsool hoiab ühte akent, langeb see alla tsentreeritud paneelina, selle asemel et ekraani ulatuda. Pane sinna teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas Scratchpadilt või konsoolilt ära saada see otse teisele tööruumile millegagi nagu `Super + Shift + 1`.

### Sellega tuleb veidi harjuda!

Võtab veidi aega, et harjuda oma töölaual niimoodi navigeerima, aga kui sa seda teed, on raske traditsioonilise hiirega juhitava töölauakogemuse juurde tagasi minna!
