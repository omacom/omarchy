# Navigeerimine

Kõik Omarchys toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa hiirega üksi sõna otseses mõttes mitte midagi teha. Kuid võid vajutada `Super + Space`, et avada Omarchy Menu, ja siit saad teha peaaegu kõike.

Kuid Omarchy menüü ei ole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Saame kiiremini! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Käivitad terminali klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teise järel ja näed Hyprlandi akende paigutamise võlu tegevuses:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asenditesse. Seejärel proovi brauseris olles vajutada `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Proovi nüüd `Super + Shift + T`, et käivitada Activity monitor. See ilmub hõljuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud selle minimeerimiseks, maksimeerimiseks, paigutamiseks ja sulgemiseks. Iga hõljuv aken saab selle, kus see ka ei asuks. Saad selle paigutada selle paigutusnupu või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest paigutatud aknal tiitliriba ei ole). Vajuta nüüd `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navigeerid akna vahel, mille soovid aktiivseks muuta, klahvidega `Super + Arrow`. See vahetab fookuse ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel asuvale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad praegu fookuses oleva rakenduse teisele tööruumile. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab praegu fookuses oleva rakenduse teisele tööruumile sinna ümber lülitumata).

Rohkem kui ühe monitori korral on igal monitoril oma tööruumid 1 kuni 10. `Super + 2` läheb selle monitori teisele tööruumile, millel oled, ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida see parajasti näitab. `Super + Tab` liigub selle monitori tööruumide vahel, millel oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel oled, selles suunas asuvale monitorile, selle tööruumile, mida see näitab, ja `Super + Shift + Alt + Arrows` liigutab tööruumi, millel oled, selles suunas asuvale monitorile, kus see saab sama numbri, kui see on vaba. Monitor säilitab oma tööruumid, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba olemas on, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

Kui hoiad all klahvi `Super` ja kasutad hiirt aknale klõpsamiseks, saad muuta, kus see asub. Kui hoiad all klahvi `Super` ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Sulged akna klahvidega `Super + W` või `Super + Q` (ja sulged kõik aknad klahvidega `Ctrl + Alt + Delete`).

Saad minna ka täisekraanile klahvidega `Super + F` või isegi lihtsalt täislaiusesse (ülemise riba säilitades) klahvidega `Super + Alt + F` või täisekraanile akna sees klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik aknad, mille ühel tööruumil avad, kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Kuid võid ka valida, et muuta tööruum kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, väljaspool ekraani nähtavat serva. Või võid muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

`Super + L` vajutamine muudab üksiku tööruumi hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` läheb neid läbi teistpidi. Aken, mis hõljub niikuinii — selline, mille tõstsid välja klahvidega `Super + T`, või rakendus, mis avaneb alati hõljuvana — jääb hõljuma, kui tööruum läheb tagasi paigutamisele. Ülemine riba märgib tööruumi, millel oled, selle paigutusega: dwindle'i korral ruut, hõljuva korral kolmnurk ja keriva korral ring. Selle märgi klõpsamine vahetab ka paigutust, ja nii teeb ka ekraaniklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik on tööruumi kohta ja see jääb püsima. Nii saad hoida tööruumi 1 dwindle'il sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerivat paigutust vaikepaigutusena, saad selle määrata failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Hõljuvad tööruumid

Hõljuv tööruum toimib nagu traditsiooniline töölaud: aknad kattuvad ja liigutad ning muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paigutamiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua. Klõpsa akent, et tuua see ettepoole. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliriba, et aken maksimeerida, säilitades samal ajal ülemise riba nähtaval, ja uuesti, et saada selle vana suurus tagasi. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööruumil on dokk sinu kinnitatud rakendustega, kõige töötavaga ja iga rakenduse ruudustikuga rakenduste nupu taga, mille avavad ka `Super + Alt + Space` ja Omarchy menüüs _Apps_. Paremklõpsa ruudustikul rakendust või vajuta `Delete`, et see desinstallida. Klõpsa rakendust, et see avada või tuua selle aken ettepoole; klõpsa uuesti, et liikuda selle akende vahel. Files toob tagasi ainult akna tööruumilt, millel oled, ja avab muidu uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb kõigepealt tagasi. Keskmine klõps avab uue akna. Lohista ikooni mööda dokki, et seda liigutada; töötava rakenduse lohistamine teiste sekka hoiab selle seal. Paremklõpsa, et rakendus dokis hoida, see sealt välja võtta või sellest väljuda. Dokk püsib väljas, kuni tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni osuti jõuab selle servani. Täisekraani aken peidab selle täielikult. Lohista rakenduste nuppu ekraani teise serva poole, et dokk sinna liigutada. Paremklõpsa seda valiku _Position_ jaoks, et valida serv, valiku _Layout_ jaoks, et määrata vaikepaigutus, nagu teeb _Appearance > Workspace Layout_, ja valiku _Visibility_ jaoks, et hoida dokk alati sees, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` määrab selle terminalist. Ikoonid seisavad tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken; _Background_ samas menüüs hoiab need selle asemel alati valikuna _Glassy_ või _Clear_, nagu teevad _Appearance > Dock > Dock Background_ ja `omarchy dock background glassy`. Asukoht on ka valiku _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` määrab selle terminalist. Rakendused, mida dokis hoiad, on tuhmid, kuni need ei tööta. Doki väljalülitamiseks kasuta valikut _Appearance > Dock > Dock Visibility > Disable Dock_ või käsku `omarchy dock visibility off`.

Uued tööruumid ja kõik, millele ei ole klahvidega `Super + L` oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab iga akendeta tööruumi sellele, samas kui akendega tööruum säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus. Vali see valiku _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

### Akende rühmitamine

Aknaid saab rühmitada klahvidega `Super + G`. Kui oled rühmas, kuulub iga aken, mille käivitad, kui see on aktiivne, rühma. Saad nende rühmitatud akende vahel liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või `Super + Alt + 1/2/3/4`, et minna otse rühmitatud akende juurde järjekorras.

Saad akna rühmitamisest välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad aknad väljastpoolt rühma selle sisse liigutada klahvidega `Super + Alt + Arrows`.

### Akende välja tõstmine

Saad akna selle tööruumi jaotusest välja tõsta klahvidega `Super + O`. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööruumile sa ka ei läheks. Suurepärane videopleierite ja muu sellise jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-tööruum

On olemas spetsiaalne täissuuruses scratchpad-tööruum, mis katab mis tahes tööruumi, millel parajasti oled. Pääsed sellel olevale juurde klahvidega `Super + S` ja paigutad aknad sinna klahvidega `Super + Alt + S`.

See toimib hästi juhtnuppude või terminali jaoks, millega soovid kiiresti suhelda ilma praeguselt tööruumilt lahkumata.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla selle tööruumi kohale, millel parajasti oled. Lülita see klahvidega `Super + the key above Tab` (grave USA paigutustel) ja paiguta aken sinna klahvidega `Super + Shift + the key above Tab`.

Esimest korda avanedes käivitab see sinu vaikeagendi või palub sul selle valida, kui sa ei ole seda veel valinud. Kui konsoolil on üks aken, langeb see alla tsentreeritud paneelina, mitte ei ulatu üle ekraani. Pane sinna teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas scratchpadilt või konsoolilt ära saada see otse teisele tööruumile millegagi nagu `Super + Shift + 1`.

### See nõuab harjumist!

Võtab veidi aega, et harjuda oma töölaual niimoodi navigeerima, kuid kui oled harjunud, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
