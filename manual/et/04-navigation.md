# Navigeerimine

Kõik Omarchys toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa ainuüksi hiirega sõna otseses mõttes mitte midagi teha. Kuid võid vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

Kuid Omarchy menüü ei ole isegi mõeldud olema enamasti peamine viis süsteemi kasutada. Me saame kiiremini! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht pärast teist ja näed Hyprlandi paanide paigutuse võlu tegevuses:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need kõrvuti seismise asemel üksteise peale:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub hõljuva aknana koos tiitliribaga, millest seda lohistada, ning nuppudega selle minimeerimiseks, maksimeerimiseks, paanina paigutamiseks ja sulgemiseks. Iga hõljuv aken saab selle, kus iganes see asub. Saad selle paanina paigutada selle paanina paigutamise nupuga või klahvidega `Super + T` (ja vajuta seda uuesti, et muuta see uuesti hõljuvaks, sest paanina paigutatud aknal tiitliriba ei ole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Akende vahel, mille soovid aktiivseks muuta, navigeerid klahvidega `Super + Arrow`. See vahetab fookust ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel asuvale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad parajasti fookuses oleva rakenduse teisele tööalale. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab parajasti fookuses oleva rakenduse teisele tööalale sinna ümber lülitumata).

Mitme monitori korral on igal monitoril oma tööalad 1 kuni 10. `Super + 2` läheb selle monitori teisele tööalale, millel sa oled, ja iga monitori ülemine riba näitab selle oma tööalasid ja seda, mida see parajasti kuvab. `Super + Tab` liigub ringiga läbi selle monitori tööalade, millel sa oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas asuvale monitorile, selle kuvatavale tööalale, ja `Super + Shift + Alt + Arrows` liigutab tööala, millel sa oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba. Monitor säilitab oma tööalad, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad monitori naastes tagasi oma vanade numbrite alla.

Kui hoiad all klahvi `Super` ja klõpsad hiirega aknal, saad ümber korraldada, kus see asub. Kui hoiad all klahvi `Super` ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged klahvidega `Super + W` või `Super + Q` (ja kõik aknad sulged klahvidega `Ctrl + Alt + Delete`).

Võid ka minna täisekraanile klahvidega `Super + F` või isegi ainult täislaiusesse (ülemist riba säilitades) klahvidega `Super + Alt + F` või täisekraanile akna sees klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõiki aknaid, mille ühel tööalal avad, kogu aeg nähtaval, isegi kui peab neid väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Kuid võid ka valida tööala muutmise kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, väljaspool ekraani nähtavat serva. Või võid muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

`Super + L` vajutamine muudab ühe tööala hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` käib need läbi teistpidi. Aken, mis hõljub niikuinii — mille tõstsid välja klahvidega `Super + T` või rakendus, mis avaneb alati hõljuvana — jääb hõljuma, kui tööala läheb tagasi paanina paigutusele. Ülemine riba tähistab tööala, millel oled, selle paigutusega: dwindle'i puhul ruut, hõljuva puhul kolmnurk ja keriva puhul ring. Selle märgi klõpsamine vahetab paigutust samuti ringiga läbi, nagu teeb seda ka ekraaniklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik kehtib tööala kaupa ja see jääb püsima. Nii saad hoida tööala 1 dwindle'i peal sirvimiseks ja tööala 2 kerival paigutusel koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerivat paigutust vaikepaigutusena, saad selle määrata failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Hõljuvad tööalad

Hõljuv tööala töötab nagu traditsiooniline töölaud: aknad kattuvad ning liigutad ja muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides koos nuppudega minimeerimiseks, maksimeerimiseks, paanina paigutamiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua. Klõpsa akent, et tuua see ettepoole. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et maksimeerida aken, jättes ülemise riba nähtavale, ja uuesti, et saada selle vana suurus tagasi. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööalal on dokk koos sinu kinnitatud rakendustega, kõigega, mis parajasti töötab, ja iga rakenduse ruudustikuga rakenduste nupu taga, mille avavad ka `Super + Alt + Space` ja Omarchy menüüs _Apps_. Rakenduse desinstallimiseks tee ruudustikul rakendusel paremklõps või vajuta `Delete`. Klõpsa rakendust, et see avada või tuua selle aken ettepoole; klõpsa uuesti, et liikuda ringiga läbi selle akende. Files toob tagasi ainult selle tööala akna, millel sa oled, ja avab muul juhul uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb kõigepealt tagasi. Keskmine klõps avab uue akna. Lohista ikooni piki dokki, et seda liigutada; töötava rakenduse lohistamine teiste sekka jätab selle sinna. Tee paremklõps, et hoida rakendust dokis, võtta see sealt välja või see sulgeda. Doki jääb välja, kuni tööala on tühi, ja kui tööalal on aken, peidab see end, kuni osuti jõuab selle serva. Täisekraanaken peidab selle täielikult. Lohista rakenduste nuppu ekraani teise serva suunas, et liigutada dokk sinna. Tee sellel paremklõps valiku _Position_ jaoks, et valida serv, valiku _Layout_ jaoks, et määrata vaikepaigutus, nagu teeb _Appearance > Workspace Layout_, ja valiku _Visibility_ jaoks, et hoida dokk alati sees, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` määrab selle terminalist. Ikoonid seisavad paljalt selle peal, mis nende taga on; samas menüüs olev _Backdrop_ paneb nende alla hägustatud riiuli, nagu teevad _Appearance > Dock > Dock Backdrop_ ja `omarchy dock backdrop on`. Asukoht on ka valiku _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` määrab selle terminalist. Rakendused, mida dokis hoiad, on tuhmid, kui need ei tööta. Doki väljalülitamiseks kasuta _Appearance > Dock > Dock Visibility > Disable Dock_ või `omarchy dock visibility off`.

Uued tööalad ja kõik, millele sa ei ole klahvidega `Super + L` oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab iga akendeta tööala sellele, samas kui akendega tööala säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loeb endiselt aknana tööalal, millelt see lahkus. Vali see valiku _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

### Akende rühmitamine

Aknaid saab rühmitada klahvidega `Super + G`. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena olles käivitad, rühma. Nende rühmitatud akende vahel saad liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või klahvidega `Super + Alt + 1/2/3/4`, et minna otse rühmitatud akende juurde järjekorras.

Akna saad rühmitusest välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad liigutada väljaspool rühma olevaid aknaid selle sisse klahvidega `Super + Alt + Arrows`.

### Akende välja tõstmine

Akna saad selle tööala jaotusest välja tõsta klahvidega `Super + O`. See kinnitab selle hõljuva aknana, mis järgneb sulle, ükskõik millisele tööalale lähed. Suurepärane videopleierite ja muu sarnase jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpadi tööala

On olemas spetsiaalne täissuuruses scratchpadi tööala, mis katab selle tööala, millel parajasti oled. Sellel olevale pääsed ligi klahvidega `Super + S` ja aknaid paigutad sinna klahvidega `Super + Alt + S`.

See töötab hästi juhtelementide või terminali jaoks, millega soovid kiiresti suhelda, lahkumata parajasti kasutatavalt tööalalt.

### Quake'i konsool

Lõpuks on olemas poole kõrgusega Quake'i konsool, mis langeb alla selle tööala peale, millel parajasti oled. Lülita seda klahvidega `Super + the key above Tab` (USA paigutustel graavis) ja paiguta sinna aken klahvidega `Super + Shift + the key above Tab`.

Esimest korda avanedes käivitab see sinu vaikeagendi või palub sul selle valida, kui sa ei ole seda veel valinud. Kui konsoolil on üks aken, langeb see alla keskele paigutatud paneelina, selle asemel et ulatuda üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks scratchpadilt või konsoolilt ära saada see otse teisele tööalale näiteks klahvidega `Super + Shift + 1`.

### Sellega harjumine võtab aega!

Sellisel viisil töölaual navigeerimisega harjumine võtab veidi aega, kuid kui sellega harjud, on raske minna tagasi traditsioonilise hiirega juhitava töölaua kogemuse juurde!
