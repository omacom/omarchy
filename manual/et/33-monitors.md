# Monitorid

Omarchy on parim 2x suutlikkusega retina-klassi ekraanil. Seda on sul vaja, et saada need kenad, teravad programmeerijafondid. Selleks on optimeeritud peaaegu kõik uued kõrge resolutsiooniga ekraanidega premium-klassi sülearvutid. Seda tahaksid sa kasutada 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) või 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) puhul.

Omarchy laseb Hyprlandil valida iga monitori jaoks skaala, nii et madalama tihedusega ekraani ei sunnita 2x peale. Kui valik ei ole sinu maitse järgi, näiteks 27" või 32" 4K puhul, vali murdosa skaala ülariba ekraanipaneelilt (`Super + Ctrl + D`) või määra vaikeväärtus iga monitori jaoks, avades `~/.config/hypr/monitors.lua` ja lülitudes selle kombinatsiooni jaoks soovitatule:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK ja X11 rakendused on erand: need käivituvad alguses 2x ekraani jaoks joonistatuna, kuni valid ekraanipaneelil skaala. Kui kasutad 1080p või 1440p ekraani ja need tulevad välja liiga suured, vali paneelil 1x või määra see ise:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` muudatused kehtivad rakendustele, mis käivitatakse pärast muudatust (ja GTK arvestab ainult täisarve, nii et hoia see oma monitori skaala lähima täisarvu juures). Nii et veendu, et sulged aknad, mis sul pärast muudatust liiga suured on (või sulge kõik aknad `Ctrl + Alt + Del` abil!).

Sa saad ka kiiresti liikuda peamiste monitori skaleerimissuhete (1x, 1.25x, 1.6x, 2x, 3x, 4x) vahel, kasutades kõrgemale liikumiseks `Super + /` ja madalamale liikumiseks `Super + Alt + /`, või valida ühe ülariba ekraanipaneelilt. Need muudavad ainult monitori, millele oled keskendunud, nii et sülearvuti ekraanil ja välisel ekraanil võib kummalgi olla oma skaala. Paneel määrab ka iga monitori heleduse, resolutsiooni, värskendussageduse ja pööramise ning sellel on allpool kirjeldatud teksti suuruse liugur. Sinu valikud salvestatakse selle füüsilise monitori jaoks faili `~/.local/state/omarchy/monitors/settings`, nii et need püsivad pärast taaskäivitust ja järgnevad monitorile, millisesse porti või dokki see järgmisena ühendatakse. Need on ülimuslikud sama monitori mis tahes reegli suhtes failis `~/.config/hypr/monitors.lua`, mida Omarchy kunagi ei muuda. Kui eelistad määrata oma monitorid täielikult selles failis, lisa sinna `omarchy_monitor_panel_settings = false` ja paneeli muudatused kestavad ainult kuni Hyprland uuesti laeb. Kuna `GDK_SCALE` on üks väärtus kõigi ekraanide jaoks, määrab valitud skaala selle madalaima skaalaga monitori järgi, nii et X11 rakendused tulevad tihedamal ekraanil välja veidi väikesed, mitte teisel liiga suured.

### Teksti suuremaks või väiksemaks tegemine

Monitori skaleerimine muudab kõige suurust. Kui tahad ainult suuremat või väiksemat _teksti_, on selleks üksainus nupp:

```
omarchy display text size 14
```

See võtab pikslisuuruse vahemikus 9 kuni 20 ja liigutab Omarchy kesta, GTK rakendusi ja sinu terminali koos, nii et kogu töölaud jääb proportsiooni. Käivita see ilma argumendita, et näha, kus sa oled, ja `omarchy display text size reset`, et minna tagasi vaikeväärtuse juurde. Foot on ainus mahajääja: sellel pole võimalust oma konfiguratsiooni uuesti laadida, nii et töötavad terminalid säilitavad oma vana suuruse, kuni avad uue.

### Sülearvuti ekraanide laiendamine ja peegeldamine

Kui ühendad sülearvutiga välise ekraani, laiendatakse ekraani automaatselt. Kuid sa saad selle muuta hoopis peegeldamiseks valikuga _Extend_ | _Mirror_ ülariba ekraanipaneelil, _Trigger > Hardware_ Omarchy menüüs või `Super + Ctrl + Alt + Delete`. See on eriti kasulik, kui see väline ekraan on projektor ja sa tahad töötamise ajal midagi näidata.

Kui laiendad, lülitab sülearvuti kaane sulgemine sisemise ekraani automaatselt välja. Kaane avamine lülitab selle tagasi sisse. Sa saad seda ka käsitsi juhtida Omarchy menüü _Trigger > Hardware_ kaudu või `Super + Ctrl + Delete` abil.

Kuni sülearvuti on vooluvõrku ühendatud, ei pane kaane sulgemine seda kunagi magama, nii et dokitud sülearvuti jääb ärkvel isegi siis, kui väline ekraan korraks lahti ühendub. Kui välist ekraani pole ühendatud, lukustab kaane sulgemine vooluvõrgus olles selle lihtsalt. Aku pealt töötades peatab kaane sulgemine tavapäraselt sülearvuti töö.

### Mitme ekraani paigutamine

Hyprland töötab mitme ekraaniga suurepäraselt. Ülariba ekraanipaneel joonistab need sinna, kus nad asuvad: lohista üks teise külje vastu, et see sinna liigutada, ja paigutus salvestatakse koos iga monitori muude seadistustega. Kõige selle kohta, mida paneel ei kata, loe lähemalt nende paigutamise kohta [Hyprlandi monitori dokumentatsioonist](https://wiki.hypr.land/Configuring/Basics/Monitors/). Omarchys lähevad need faili `~/.config/hypr/monitors.lua` kui `hl.monitor` kirjed — failis on kaasas kommenteeritud näited monitori väljalülitamiseks, režiimide kohta, mida paneel ei paku, 10-bitise värvi ja muutuva värskendussageduse kohta.

Igal monitoril on oma tööruumid 1 kuni 10, nii et `Super + 1` tähendab alati selle monitori esimest tööruumi, millel sa oled. Kulisside taga nummerdab Hyprland tööruume ikkagi kõigi monitoride lõikes: sinu sülearvuti ekraan (või esimene monitor) saab 1–10, järgmine monitor 11–20 ja nii edasi, ja iga monitor säilitab oma ploki iga kord, kui selle ühendad. Kasuta neid numbreid, kui kirjutad konkreetse monitori jaoks [tööruumi reegleid](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) või aknareegleid, nii et tööruum 12 on sinu teise monitori teine tööruum. `~/.local/state/omarchy/monitors/workspaces` loetleb, milline plokk igal monitoril on.

Nooleklahvid töötavad üle monitoride, mis jagavad sinu paigutuses serva. Ekraanid, mis puutuvad kokku ainult nurgast või mille vahel on vahe, ei ole naabrid, nii et kasuta nende vahel liikumiseks `Ctrl + Alt + Tab`.

| Kiirklahv | Monitoride vahel |
| --- | --- |
| `Super + Arrow` | Liigutab fookuse sellel küljel olevale monitorile, kui selles suunas pole enam akent |
| `Super + Shift + Arrow` | Vahetab sellel küljel oleva monitori aknaga |
| `Super + Alt + Arrow` | Liigutab akna sellel küljel oleva monitori gruppi |
| `Super + Shift + Ctrl + Arrow` | Liigutab akna sellel küljel olevale monitorile, selle näidatavale tööruumile |
| `Super + Shift + Alt + Arrow` | Liigutab tööruumi sellel küljel olevale monitorile, säilitades selle numbri, kui see on vaba |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Liigutab fookuse järgmisele või eelmisele monitorile, olenemata paigutusest |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Jäävad monitorile, millel sa oled |

Sa võid vaadata ka [Hyprmon](https://github.com/erans/hyprmon/), kui tahad TUI-d, mis aitab sul mitme ekraani paigutamisega.

### Heleduse juhtimine

Monitori heledust juhitakse spetsiaalsete heleduse suurendamise/vähendamise funktsiooniklahvidega. Kui hoiad nende vajutamise ajal all Shift-klahvi, lähed maksimaalsele või minimaalsele heledusele. Klahvid juhivad ekraani, millele oled keskendunud, nii et DDC/CI-d rääkivaid väliseid monitore reguleeritakse samamoodi nagu sülearvuti ekraani.

### Apple'i ekraanid

Kui kasutad Apple'i ekraani, töötavad tavalised klaviatuuri heledusklahvid ka automaatselt, kui oled Apple'i ekraanile keskendunud. Seda tehakse `asdcontrol` käsu kaudu.

Pane tähele, et kui kasutad Apple 6K XDR ekraani, võid näha oma `hyprctl monitors` loendis fantoomekraani. Sa saad selle välja lülitada millegagi nagu `hl.monitor({ output = "DP-2", disabled = true })` failis `~/.config/hypr/monitors.lua`.

Inteli masinatel peaksid ühenduma Apple'i ekraanidega tavalise Thunderbolt kaabli abil. Teistel Thunderboltita masinatel pead tavaliselt kasutama, et see tööle hakkaks, [DP + USB-A -> USB-C kaablit](https://www.amazon.com/dp/B0BNX7MS6N).
