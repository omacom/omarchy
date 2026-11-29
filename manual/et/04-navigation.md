# Navigeerimine

Kõik Omarchys toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa sõna otseses mõttes ainult hiirega mitte midagi teha. Kuid võid vajutada `Super + Space`, et avada Omarchy menüü, ja sealt saad teha peaaegu kõike.

Kuid Omarchy menüü pole isegi mõeldud olema peamine viis süsteemi enamiku ajast kasutada. Saame sellest kiiremini! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht kohe pärast teist ja näed Hyprlandi plaadistamise võlu töös:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvutistesse asenditesse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub hõljuva aknana, mil on tiitliriba, millest seda lohistada, ning nupud selle minimeerimiseks, maksimeerimiseks ja sulgemiseks. Iga hõljuv aken saab selle, kus iganes see ka ei asuks. Saad selle plaadistada klahvidega `Super + T` (ja vajutada seda uuesti, et muuta see jälle hõljuvaks). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Akna, mille soovid aktiivseks teha, vahel liigud klahvidega `Super + Arrow`. See vahetab fookust ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel asuvale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad parajasti fookuses oleva rakenduse teisele tööalale. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab parajasti fookuses oleva rakenduse teisele tööalale, sinna ümber lülitumata).

Mitme monitori korral on igal monitoril omad tööalad 1 kuni 10. `Super + 2` viib sind selle monitori teisele tööalale, millel sa oled, ja iga monitori ülariba näitab selle enda tööalasid ja seda, mida ta parajasti näitab. `Super + Tab` liigub ringiga läbi selle monitori tööalade, millel sa oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas asuvale monitorile, selle näidatavale tööalale, ja `Super + Shift + Alt + Arrows` liigutab tööala, millel sa oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba. Monitor säilitab oma tööalad, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis seal juba on, ja lähevad monitori naastes tagasi oma vanade numbrite alla.

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad selle asukohta ümber paigutada. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged klahvidega `Super + W` või `Super + Q` (ja kõik aknad sulged klahvidega `Ctrl + Alt + Delete`).

Samuti saad minna täisekraanile klahvidega `Super + F` või isegi lihtsalt täislaiusesse (ülariba alles jättes) klahvidega `Super + Alt + F` või akna sees täisekraanile klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik üksikul tööalal avatud aknad kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Kuid võid ka valida, et muuta tööala kerivaks paigutuseks, kus aknad on reastatud kõrvuti, väljapoole ekraani nähtavat serva. Või võid muuta selle hõljuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

`Super + L` vajutamine muudab üksiku tööala hõljuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'i. `Super + Alt + L` läbib need teises suunas. Aken, mis niikuinii hõljub — selline, mille tõstsid välja klahvidega `Super + T`, või rakendus, mis avaneb alati hõljuvana — jääb hõljuma, kui tööala läheb tagasi plaadistamisele. Ülariba märgib tööala, millel sa oled, selle paigutusega: ruut tähistab dwindle'it, kolmnurk hõljuvat ja ring kerivat. Selle märgi klõpsamine vahetab paigutust samuti ringiga, nagu teeb ka ekraaniklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik käib tööala kohta ja see jääb püsima. Nii saad hoida tööala 1 sirvimiseks dwindle'il ja tööala 2 koodi jaoks kerival ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerivat paigutust vaikepaigutusena, saad selle määrata failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Hõljuvad tööalad

Hõljuv tööala töötab nagu traditsiooniline töölaud: aknad kattuvad ning sa liigutad ja määrad nende suuruse ise. Iga aken saab sinu teema värvides tiitliriba koos nuppudega minimeerimiseks, maksimeerimiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua. Klõpsa akent, et tuua see ettepoole. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et maksimeerida aken, jättes ülariba nähtavale, ja uuesti, et saada selle vana suurus tagasi. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööalal on dokk sinu kinnitatud rakendustega, kõigega, mis parajasti töötab, ja rakenduste nupu taga iga rakenduse ruudustikuga, mille avavad ka `Super + Alt + Space` ja Omarchy menüüs _Apps_. Rakenduse desinstallimiseks tee ruudustikus rakendusel paremklõps või vajuta `Delete`. Klõpsa rakendust, et see avada või tuua selle aken ettepoole; klõpsa uuesti, et liikuda ringiga läbi selle akende. Files toob tagasi ainult selle tööala akna, millel sa oled, ja avab muul juhul uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb kõigepealt tagasi. Keskmine klõps avab uue akna. Lohista ikooni mööda dokki, et seda liigutada; töötava rakenduse lohistamine teiste sekka jätab selle sinna. Tee paremklõps, et hoida rakendus dokis, võtta see sealt ära või sellest väljuda. Dokk püsib väljas, kuni tööala on tühi, ja kui tööalal on aken, peidab see end, kuni osuti jõuab selle serva. Täisekraanaken peidab selle täielikult. Lohista rakenduste nuppu ekraani teise serva poole, et liigutada dokk sinna. Tee sellel paremklõps: _Position_ serva valimiseks, _Layout_ vaikepaigutuse määramiseks, nagu teeb _Appearance > Workspace Layout_, ja _Visibility_, et hoida dokk alati sees, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` määrab selle terminalist. Asukoht on samuti valiku _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` määrab selle terminalist. Rakendused, mida dokis hoiad, on tuhmid, kui nad ei tööta. Et hoida dokk ainult hõljuvatel tööaladel, kasuta valikut _Appearance > Dock > Dock Only on Floating_ või käsku `omarchy dock tiling off`.

Uued tööalad ja kõik, millele sa pole klahvidega `Super + L` oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab sellele iga akendeta tööala, kuid akendega tööala säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loetakse endiselt aknaks tööalal, kust see lahkus. Vali see valiku _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

### Akende rühmitamine

Aknad saab rühmitada klahvidega `Super + G`. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena oleku ajal käivitad, rühma. Nende rühmitatud akende vahel saad liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või otse järjekorras rühmitatud akende juurde minna klahvidega `Super + Alt + 1/2/3/4`.

Akna saad rühmast välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad liigutada rühmast väljaspool olevaid aknaid sellesse klahvidega `Super + Alt + Arrows`.

### Akende väljatõstmine

Saad akna selle tööala jaotusest välja tõsta klahvidega `Super + O`. See kinnitab selle hõljuva aknana, mis järgneb sulle, mis tahes tööalale sa ka ei läheks. Suurepärane videopleierite ja muu sarnase jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-tööala

On olemas spetsiaalne täissuuruses Scratchpad-tööala, mis katab selle tööala, millel parajasti oled. Sellel olevale pääsed ligi klahvidega `Super + S` ja paigutad aknad sinna klahvidega `Super + Alt + S`.

See sobib hästi juhtelementide või terminali jaoks, millega soovid kiiresti suhelda, lahkumata praeguselt tööalalt.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla selle tööala peale, millel parajasti oled. Lülita seda klahvidega `Super + the key above Tab` (grave USA paigutustel) ja paiguta aken sinna klahvidega `Super + Shift + the key above Tab`.

Esimesel avamisel käivitab see sinu vaikeagendi või palub sul ühe valida, kui sa pole seda veel valinud. Kui konsool hoiab ühte akent, langeb see alla keskele paigutatud paneelina, mitte ei ulatu üle ekraani. Pane sinna teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas Scratchpadilt või konsoolilt ära saada see otse teisele tööalale näiteks klahvidega `Super + Shift + 1`.

### See nõuab harjumist!

Töölaual niimoodi navigeerimisega harjumine võtab veidi aega, kuid kui sellega ära harjud, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
