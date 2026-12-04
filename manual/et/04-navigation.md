# Navigeerimine

Kõik Omarchys toimub klaviatuuri kaudu — _KÕIK!_ Kui süsteem esimest korda käivitub, saad tühja tööruumi koos ülemise riba ja dokiga ning võid klõpsata dokis rakendusel või ribal Omarchy logol. Kiire viis on aga vajutada `Super + Space`, et avada Omarchy menüü, ja sealt saad teha peaaegu kõike.

Aga Omarchy menüü ei ole isegi mõeldud selleks, et see oleks enamiku ajast peamine viis süsteemi kasutada. Me saame sellest veel kiiremaks! Kõik kõige olulisemad rakendused on seotud otse üksikute kiirklahvidega. Terminali käivitad klahvidega `Super + Return` ja brauseri klahvidega `Super + Shift + Return`. Proovi ühte teise järel ja näed Hyprlandi paanide paigutuse võlu tegutsemas:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Seejärel võid vajutada `Super + J`, et laduda need üksteise peale, mitte kõrvuti:

 ![navigation-stacked](images/navigation-stacked.webp)

Vajuta uuesti `Super + J`, et viia need tagasi kõrvuti asendisse. Seejärel proovi brauseris olles `Super + Shift + Arrow Right`, et aknad omavahel vahetada.

Nüüd proovi `Super + Shift + T`, et käivitada Activity monitor. See ilmub ujuva aknana, millel on tiitliriba, millest seda lohistada, ning nupud minimeerimiseks, maksimeerimiseks, paaniks muutmiseks ja sulgemiseks. Iga ujuv aken saab sellise, kus iganes see ka ei oleks. Võid selle paaniks muuta selle paani nupuga või klahvidega `Super + T` (ja vajutada seda uuesti, et muuta see jälle ujuvaks, sest paanina oleval aknal tiitliriba ei ole). Nüüd vajuta `Super + Shift + F`, et avada failihaldur. Sul on korralik neljaosaline paigutus:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Akende vahel, millest soovid aktiivseks muuta, liigud klahvidega `Super + Arrow`. See vahetab fookust ja liigutab kursori uue rakenduse keskele. Ekraani serval liigub see edasi sellel küljel olevale monitorile.

Kui vajutad `Super + Shift + 2`, liigutad parajasti fookuses oleva rakenduse teisele tööruumile. `Super + Shift + 1` liigutab selle tagasi. (Ja `Super + Shift + Alt + 2` liigutab parajasti fookuses oleva rakenduse teisele tööruumile, ilma et ise sinna läheksid).

Kui monitore on rohkem kui üks, on igal monitoril omad tööruumid 1 kuni 10. `Super + 2` läheb selle monitori teisele tööruumile, millel sa parajasti oled, ja iga monitori ülemine riba näitab selle enda tööruume ja seda, mida ta parajasti näitab. `Super + Tab` käib läbi selle monitori tööruumid, millel sa parajasti oled. `Super + Shift + Ctrl + Arrows` liigutab akna, millel sa oled, selles suunas olevale monitorile, tööruumile, mida see parajasti näitab, ja `Super + Shift + Alt + Arrows` liigutab tööruumi, millel sa oled, selles suunas olevale monitorile, kus see saab sama numbri, kui see on vaba. Monitor hoiab oma tööruume alles, kui selle lahti ühendad: need liituvad teise ekraani omadega, nummerdatuna pärast neid, mis sellel juba on, ja lähevad oma vanade numbrite alla tagasi, kui monitor naaseb.

Kui hoiad `Super` all ja klõpsad hiirega aknal, saad ümber korraldada, kus see paikneb. Kui hoiad `Super` all ja kasutad hiire paremat nuppu, saad akna suurust vabalt muuta.

Akna sulged klahvidega `Super + W` või `Super + Q` (ja kõik aknad sulged klahvidega `Ctrl + Alt + Delete`).

Võid minna ka täisekraanile klahvidega `Super + F` või isegi lihtsalt täislaiusesse (ülemise riba alles jättes) klahvidega `Super + Alt + F` või akna sees täisekraanile klahvidega `Super + Ctrl + F` (hea YouTube'i jaoks!).

### Dwindle vs keriv paigutus

Omarchy vaikepaigutust nimetatakse dwindle'iks. See hoiab kõik aknad, mille ühel tööruumil avad, kogu aeg nähtaval, isegi kui peab neid selleks väiksemaks kahandama.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aga võid ka valida, et muuta tööruum kerivaks paigutuseks, kus aknad on rivistatud kõrvuti, kaugemale kui ekraani nähtav serv. Või võid muuta selle ujuvaks, kus aknad kattuvad vabalt ja paigutad neid ise.

`Super + L` vajutamine muudab ühe tööruumi ujuvaks, selle uuesti vajutamine muudab selle kerivaks ja kolmas vajutus viib selle tagasi dwindle'isse. `Super + Alt + L` käib need läbi teistpidi. Aken, mis ujub nagunii — selline, mille tõstsid välja klahvidega `Super + T`, või rakendus, mis avaneb alati ujuvana — jääb ujuvaks, kui tööruum läheb tagasi paanide paigutusse. Ülemine riba tähistab tööruumi, millel sa oled, selle paigutusega: dwindle'i puhul ruut, ujuva puhul kolmnurk ja keriva puhul ring. Selle märgi klõpsamine vahetab ka paigutust ning sama teeb kuvaklahv sülearvutitel, millel see on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valik on tööruumi kaupa ja see jääb püsima. Nii võid hoida tööruumi 1 dwindle'il sirvimiseks ja tööruumi 2 kerival koodi jaoks ning need tulevad pärast taaskäivitust samamoodi tagasi.

Kui soovid kasutada kerivat paigutust vaikeväärtusena, võid selle määrata failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Ujuvad tööruumid

Ujuv tööruum töötab nagu traditsiooniline töölaud: aknad kattuvad ja sa liigutad ning muudad nende suurust ise. Iga aken saab tiitliriba sinu teema värvides, nuppudega minimeerimiseks, maksimeerimiseks, paaniks muutmiseks ja sulgemiseks. `Super + M` minimeerib ka fookuses oleva akna. Minimeeritud aken ootab dokis; klõpsa selle rakendusel, et see tagasi tuua. Klõpsa aknal, et tuua see ettepoole. Muuda selle suurust mis tahes servast või nurgast. Topeltklõpsa tiitliribal, et maksimeerida aken, jättes ülemise riba nähtavale, ja uuesti, et saada selle vana suurus tagasi. Chrome ja teised Chromiumil põhinevad brauserid saavad sama tiitliriba, sest Omarchy määrab neile süsteemi tiitliriba kasutamise. Brauser, mille oled lülitanud tagasi selle enda raamile, jätab tiitliriba vahele ja kasutab selle asemel oma päist; `Super + Alt + F` maksimeerib selle ja `Super + M` minimeerib selle.

Igal tööruumil on dokk koos sinu kinnitatud rakendustega, kõigega, mis parajasti töötab, ja iga rakenduse ruudustikuga rakenduste nupu taga, mille avavad ka `Super + Alt + Space` ja Omarchy menüüs _Apps_. Rakenduse ruudustikul paremklõpsa või vajuta `Delete`, et see desinstallida. Klõpsa rakendusel, et see avada või tuua selle aken ettepoole; klõpsa uuesti, et käia läbi selle aknad. Files toob tagasi ainult akna tööruumilt, millel sa parajasti oled, ja avab muidu uue ning Terminal ja Agent käivitavad alati uue, kuigi minimeeritud aken tuleb enne tagasi. Keskmise nupuga klõps avab uue akna. Lohista ikooni mööda dokki, et seda liigutada; töötava rakenduse teiste sekka lohistamine jätab selle sinna. Paremklõpsa, et hoida rakendust dokis, võtta see sealt ära või see lõpetada. Doki jääb välja, kui tööruum on tühi, ja kui tööruumil on aken, peidab see end, kuni kursor jõuab selle servani. Täisekraanaken peidab selle täielikult. Lohista rakenduste nuppu ekraani teise serva suunas, et liigutada dokk sinna. Paremklõpsa sellel valiku _Position_ jaoks, et valida serv, valiku _Layout_ jaoks, et määrata vaikepaigutus nii, nagu teeb _Appearance > Workspace Layout_, ja valiku _Visibility_ jaoks, et hoida dokk alati sees, lasta esimesel rakendusel see peita või hoida see alati peidetuna. `omarchy dock visibility always` määrab selle terminalist. Ikoonid seisavad tühjal tööruumil paljalt ja klaasjal riiulil, mis hägustab kõike nende taga, kui tööruumil on aken; samas menüüs olev _Background_ hoiab need selle asemel alati _Glassy_ või _Clear_, nagu teevad _Appearance > Dock > Dock Background_ ja `omarchy dock background glassy`. Asukoht on ka valiku _Appearance > Dock > Dock Position_ all ja `omarchy dock position left` määrab selle terminalist. Rakendused, mida dokis hoiad, on tuhmid, kui nad ei tööta. Doki väljalülitamiseks kasuta valikut _Appearance > Dock > Dock Visibility > Disable Dock_ või käsku `omarchy dock visibility off`.

Uued tööruumid ja kõik, millele sa ei ole klahvidega `Super + L` oma paigutust andnud, kasutavad vaikepaigutust. Vaikeväärtuse muutmine lähtestab sellele iga akendeta tööruumi, samas kui akendega tööruum hoiab paigutust, mis sellel on. Dokki minimeeritud aken loeb endiselt aknaks tööruumil, millelt see lahkus. Vali see valiku _Appearance > Workspace Layout_ alt: Tiling, Floating või Scrolling. `omarchy hyprland workspace layout default scrolling` määrab selle terminalist.

### Akende grupeerimine

Aknaid saab grupeerida klahvidega `Super + G`. Kui oled grupis, kuulub iga aken, mille käivitad sel ajal, kui see on aktiivne, gruppi. Nende grupeeritud akende vahel saad liikuda klahvidega `Super + Ctrl + Arrow Left/Right` või `Super + Alt + 1/2/3/4`, et minna otse grupeeritud akende juurde järjekorras.

Võid liigutada akna grupeeringust välja klahvidega `Super + Alt + G` või võtta kogu grupi lahti, vajutades uuesti `Super + G`. Lõpuks võid liigutada grupist väljaspool olevaid aknaid selle sisse klahvidega `Super + Alt + Arrows`.

### Akende välja tõstmine

Võid akna selle tööruumi paigutusest välja tõsta klahvidega `Super + O`. See kinnitab selle ujuva aknana, mis järgneb sulle, mis tahes tööruumile sa ka ei läheks. Suurepärane videopleierite ja muu säärase jaoks.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpadi tööruum

On olemas spetsiaalne täissuuruses scratchpadi tööruum, mis katab selle tööruumi, millel sa parajasti oled. Sellel olevale pääsed ligi klahvidega `Super + S` ja paigutad sinna aknaid klahvidega `Super + Alt + S`.

See sobib hästi juhtnuppude või terminali jaoks, millega soovid kiiresti suhelda, lahkumata parajasti kasutatavalt tööruumilt.

### Quake konsool

Lõpuks on olemas poole kõrgusega Quake konsool, mis langeb alla selle tööruumi kohale, millel sa parajasti oled. Lülita seda klahvidega `Super + the key above Tab` (USA paigutustel grave) ja paiguta sinna aken klahvidega `Super + Shift + the key above Tab`.

Esimest korda avanedes käivitab see sinu vaikeagendi või palub sul selle valida, kui sa ei ole seda veel valinud. Kui konsoolil on üksainus aken, langeb see alla keskele paigutatud paneelina, mitte ei ulatu üle ekraani. Pane sinna teine rakendus ja see läheb tagasi täislaiusesse, nii et neil kahel on ruumi kõrvuti istuda.

Akna liigutamiseks kas scratchpadilt või konsoolilt ära saada see otse teisele tööruumile millegagi nagu `Super + Shift + 1`.

### Sellega tuleb veidi harjuda!

Võtab veidi aega, et harjuda oma töölaual niimoodi navigeerima, aga kui oled sellega harjunud, on raske minna tagasi traditsioonilise hiirega juhitava töölauakogemuse juurde!
