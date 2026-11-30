# Navigeerimine

Kõik Omarchy's toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, ei saa sa sõna otseses mõttes hiirega üksi mitte midagi teha. Aga sa võid vajutada `Super + Space`, et avada Omarchy menüü, ja siit saad teha peaaegu kõike.

Aga Omarchy menüü ei ole isegi mõeldud olema enamasti peamine viis süsteemi kasutada. Me saame sellest kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi teha üht teisele järgi ja näed Hyprlandi paanimise võlu tegevuses:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asenditesse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub ujuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud selle minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. Iga ujuv aken saab sellise, kus iganes see ka ei asuks. Saad selle paanida, kasutades selle paanimisnuppu või klahve `Super + T` (ja vajuta seda uuesti, et muuta see jälle ujuvaks, sest paanitud aknal tiitliriba ei ole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Sa liigud akende vahel, mida soovid aktiivseks muuta, klahvidega `Super + Arrow`. See vahetab fookust ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel asuvale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad parasjagu fookuses oleva rakenduse teisele tööalale. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab parasjagu fookuses oleva rakenduse teisele tööalale, ilma sellele lülitumata).

Rohkem kui ühe monitori korral on igal monitoril omad tööalad 1 kuni 10. `Super + 2` läheb selle monitori teisele tööalale, millel parasjagu oled, ja iga monitori ülemine riba näitab selle enda tööalasid ja seda, mida see parasjagu kuvab. `Super + Tab` liigub ringiga läbi selle monitori tööalade, millel parasjagu oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel oled, selles suunas asuvale monitorile, selle tööalale, mida see parasjagu kuvab, ja `Super + Shift + Alt + Arrows` liigutab tööala, millel oled, selles suunas asuvale monitorile, kus see võtab sama numbri, kui see on vaba. Monitor säilitab oma tööalad, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast sellel juba olevaid, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad selle asukohta ümber korraldada. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged klahvidega `Super + W` või `Super + Q` (ja kõik aknad sulged klahvidega `Ctrl + Alt + Delete`).

Saad minna ka täisekraanile klahvidega `Super + F` või isegi lihtsalt täislaiusesse (ülemist riba säilitades) klahvidega `Super + Alt + F` või akna sees täisekraanile klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõiki aknaid, mille ühel tööalal avad, kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aga sa võid valida ka tööala muutmise kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, väljaspool ekraani nähtavat serva. Või võid muuta selle ujuvaks, kus aknad kattuvad vabalt ja paigutad need ise.

`Super + L` vajutamine muudab üksiku tööala ujuvaks, uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` läbib need teises suunas. Aken, mis ujub niikuinii — mille hüpisid välja klahvidega `Super + T` või rakendus, mis avaneb alati ujuvana — jääb ujuma, kui tööala läheb paanimise juurde tagasi. Ülemine riba tähistab tööala, millel oled, selle paigutusega: ruut tähistab dwindle'it, kolmnurk ujuvat ja ring kerivat. Selle tähise klõpsamine vahetab ka paigutust ringiga, nagu teeb ka ekraaniklahv sülearvutitel, millel selline on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik on tööala kaupa ja see jääb püsima. Nii saad hoida tööala 1 dwindle'il sirvimiseks ja tööala 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerivat paigutust vaikepaigutusena, saad selle määrata failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ujuvad tööalad

Ujuv tööala töötab nagu traditsiooniline töölaud: aknad kattuvad ning sa liigutad ja muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paanimiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendust, et see tagasi tuua. Klõpsa akent, et tuua see ettepoole. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et maksimeerida aken, säilitades samal ajal ülemise riba nähtavana, ja uuesti, et saada selle vana suurus tagasi. Chrome ja teised Chromiumil põhinevad brauserid, Disks ja Document Viewer jätavad tiitliriba vahele ja kasutavad selle asemel oma päist; `Super + Alt + F` maksimeerib need ja `Super + M` minimeerib need.

Igal tööalal on dokk, kus on sinu kinnitatud rakendused, kõik, mis töötab, ja rakenduste nupu taga iga rakenduse ruudustik, mille avavad ka `Super + Alt + Space` ja _Apps_ Omarchy menüüs. Rakenduse desinstallimiseks tee ruudustikul rakendusel paremklõps või vajuta `Delete`. Klõpsa rakendust, et see avada või tuua selle aken ettepoole; klõpsa uuesti, et liikuda ringiga läbi selle akende. Files toob tagasi ainult akna tööalalt, millel parasjagu oled, ja avab muidu uue, ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb esimesena tagasi. Keskmine klõps avab uue akna. Lohista ikooni piki dokki, et seda liigutada; töötava rakenduse lohistamine teiste sekka jätab selle sinna. Tee paremklõps, et hoida rakendust dokis, võtta see sealt välja või see lõpetada. Dokk püsib väljas, kuni tööala on tühi, ja kui tööalal on aken, peidab see end, kuni osuti jõuab selle servani. Täisekraaniaken peidab selle täielikult. Lohista rakenduste nupp ekraani teise serva suunas, et liigutada dokk sinna. Tee sellel paremklõps _Position_ jaoks, et valida serv, _Layout_ jaoks, et määrata vaikepaigutus, nagu teeb _Appearance > Workspace Layout_, ja _Visibility_ jaoks, et hoida dokki alati sees, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` määrab selle terminalist. Asukoht on ka _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` määrab selle terminalist. Rakendused, mida hoiad dokis, on tuhmid, kui need ei tööta. Doki väljalülitamiseks kasuta _Appearance > Dock > Dock Visibility > Disable Dock_ või `omarchy dock visibility off`.

Uued tööalad ja kõik, millele sa pole `Super + L` abil oma paigutust andnud, kasutavad vaikepaigutust. Vaikepaigutuse muutmine lähtestab iga akendeta tööala sellele, samas kui akendega tööala säilitab paigutuse, mis sellel on. Dokki minimeeritud aken loetakse endiselt aknaks tööalal, millelt see lahkus. Vali see _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

### Akende rühmitamine

Aknaid saab rühmitada, kasutades klahve `Super + G`. Kui oled rühmas, kuulub iga aken, mille selle aktiivsena käivitad, rühma. Nende rühmitatud akende vahel saad liikuda, kasutades klahve `Super + Ctrl + Arrow Left/Right` või `Super + Alt + 1/2/3/4`, et minna otse rühmitatud akende juurde järjekorras.

Saad akna rühmitamisest välja liigutada klahvidega `Super + Alt + G` või kogu rühma lahti võtta, vajutades uuesti `Super + G`. Lõpuks saad liigutada rühmast väljaspool olevaid aknaid selle sisse klahvidega `Super + Alt + Arrows`.

### Akende välja hüpitamine

Saad akna selle tööala jaotusest välja hüpitada klahvidega `Super + O`. See kinnitab selle ujuva aknana, mis järgneb sulle, ükskõik millisele tööalale sa lähed. Suurepärane videopleierite ja muu taolise jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-tööala

On olemas spetsiaalne täissuuruses Scratchpad-tööala, mis katab tööala, millel parasjagu oled. Sellel olevale pääsed ligi, kasutades klahve `Super + S`, ja paned aknad sinna, kasutades klahve `Super + Alt + S`.

See töötab hästi juhtelementide või terminali jaoks, millega soovid kiiresti suhelda, lahkumata parasjagu kasutatavalt tööalalt.

### Quake-konsool

Lõpuks on olemas poolkõrge Quake-konsool, mis langeb alla üle tööala, millel parasjagu oled. Lülita seda klahvidega `Super + the key above Tab` (US paigutustel grave) ja pane aken sinna, kasutades klahve `Super + Shift + the key above Tab`.

Esimesel avamisel käivitab see sinu vaikeagendi või palub sul ühe valida, kui sa pole veel ühte valinud. Kui konsool hoiab ühte akent, langeb see alla tsentreeritud paneelina, mitte ei ulatu üle ekraani. Pane sellele teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas Scratchpadilt või konsoolilt ära saada see otse teisele tööalale millegagi nagu `Super + Shift + 1`.

### Sellega tuleb harjuda!

Võtab natuke aega, et harjuda oma töölaual niimoodi navigeerima, aga kui oled harjunud, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
