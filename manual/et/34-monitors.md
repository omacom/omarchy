# Monitorid

Peaaegu kõik sinu ekraanide kohta käiv on seadistatud ühes kohas: ülemise riba kuvapaneelil, mille avad kuvapaneeli ikoonile klõpsates või `Super + Ctrl + D` vajutades. See määrab iga monitori skaala, heleduse, eraldusvõime, värskendussageduse, pööramise ja asukoha ning lisaks kogu töölaua teksti suuruse. Selles peatükis käsitletakse paneeli, sellega seotud kiirklahve ja konfiguratsioonifaili nende väheste asjade jaoks, milleni paneel ei ulatu.

![Kuvapaneel teksti suuruse liuguri, skaalanuppudega 1x kuni 4x ja kahe monitori paigutusega](images/monitors-display-panel.webp)

### Skaleerimine

Skaala on see, kui suurelt kõike joonistatakse. Omarchy laseb Hyprlandil valida iga monitori jaoks skaala, nii et madalama tihedusega ekraan ei ole sunnitud 2x peale. Kui valik ei ole sinu maitse järgi, näiteks 27" või 32" 4K puhul, muuda seda:

- Vali kuvapaneelil skaala (`Super + Ctrl + D`) või
- Liigu peamiste skaalade (1x, 1.25x, 1.5x, 2x, 3x, 4x) vahel klahviga `Super + /` suurema poole ja `Super + Alt + /` väiksema poole.

Mõlemal juhul kehtib muudatus ainult monitorile, millele oled parasjagu keskendunud, nii et sülearvuti ekraanil ja välisel ekraanil saab kummalgi olla oma skaala.

Sinu valikud paneelil salvestatakse iga füüsilise monitori kohta faili `~/.local/state/omarchy/monitors/settings`, nii et need püsivad ka pärast taaskäivitust ja järgnevad monitorile, millisesse porti või dokki see järgmisena ühendatakse.

#### Kui mõned rakendused tulevad välja liiga suurena

GTK ja X11 rakendused on erand monitoripõhise skaleerimise puhul. Neil on kõigi ekraanide jaoks üks ühine skaala, mille määrab keskkonnamuutuja nimega `GDK_SCALE`, ja need joonistatakse alguses 2x ekraani jaoks, kuni valid kuvapaneelil skaala. Nii võivad need 1080p või 1440p ekraanil tulla välja liiga suurena.

Lahendus on valida selle monitori jaoks paneelil 1x, seejärel sulgeda ja uuesti avada liiga suured rakendused, sest muudatus jõuab ainult pärast seda käivitatud rakendusteni. (Kõik aknad saad korraga sulgeda klahvidega `Ctrl + Alt + Del`!)

Kui oled skaala valinud, järgib `GDK_SCALE` kõige madalama skaalaga monitori, nii et kahe erineva ekraani korral tulevad need rakendused tihedamal ekraanil välja pigem veidi väikesena kui teisel liiga suurena.

### Teksti suuremaks või väiksemaks muutmine

Monitori skaleerimine muudab kõige suurust. Kui soovid ainult suuremat või väiksemat _teksti_, kasuta kuvapaneeli teksti suuruse liugurit või selle taga olevat käsku:

```
omarchy display text size 14
```

See võtab pikslisuuruse vahemikus 9 kuni 20 ja liigutab Omarchy kesta, GTK rakendusi ja sinu terminali koos, nii et kogu töölaud püsib proportsioonis. Käivita see ilma argumendita, et näha, kus parasjagu oled, ja `omarchy display text size reset`, et minna tagasi vaikeväärtuse juurde. Foot on ainus mahajääja: sellel ei ole võimalust oma konfiguratsiooni uuesti laadida, nii et töötavad terminalid säilitavad oma vana suuruse, kuni avad uue.

### Heleduse reguleerimine

Monitori heledust reguleeritakse spetsiaalsete funktsiooniklahvidega heleduse suurendamiseks/vähendamiseks. Hoia neid vajutades all `Shift`, et minna maksimaalsele või minimaalsele heledusele. Klahvid reguleerivad ekraani, millele oled parasjagu keskendunud, nii et väliseid monitore reguleeritakse samamoodi nagu sülearvuti ekraani, kas monitori pakutava kerneli taustvalguse kaudu või DDC/CI kaudu (standard monitori reguleerimiseks selle kaabli kaudu).

### Sülearvuti ekraanide laiendamine ja peegeldamine

Kui ühendad sülearvutiga välise ekraani, laiendatakse ekraani automaatselt. Saad selle muuta peegeldamiseks kuvapaneeli valikuga _Extend_ | _Mirror_, Omarchy menüü valikuga _Trigger > Hardware_ või klahvidega `Super + Ctrl + Alt + Delete`. See on eriti kasulik, kui see väline ekraan on projektor ja soovid töötamise ajal midagi näidata.

Laiendamise ajal lülitab sülearvuti kaane sulgemine sisemise ekraani automaatselt välja ja kaane avamine lülitab selle uuesti sisse. Saad seda ka käsitsi reguleerida Omarchy menüü valikuga _Trigger > Hardware_ või klahvidega `Super + Ctrl + Delete`.

Mida kaane sulgemine teeb, sõltub toitest ja ekraanidest:

| Olukord | Kaane sulgemine |
| --- | --- |
| Toitega ühendatud, väline ekraan ühendatud | Sülearvuti püsib ärkvel, isegi kui väline ekraan korraks lahti ühendub |
| Toitega ühendatud, välist ekraani ei ole | Sülearvuti lukustub, kuid ei lähe unerežiimi |
| Akutoitel | Sülearvuti läheb tavapäraselt puhkerežiimi |

### Mitme ekraani paigutamine

Kuvapaneel joonistab sinu ekraanid sinna, kus need asuvad: lohista üks teise külje vastu, et see sinna liigutada, ja paigutus salvestatakse koos iga monitori muude seadistustega.

Kõige jaoks, mida paneel ei kata, lisa kirjed `hl.monitor` faili `~/.config/hypr/monitors.lua`. Failiga on kaasas kommenteeritud näited monitori väljalülitatuna hoidmiseks, režiimide jaoks, mida paneel ei paku, 10-bitise värvi ja muutuva värskendussageduse jaoks ning [Hyprlandi monitoride dokumentatsioonis](https://wiki.hypr.land/Configuring/Basics/Monitors/) on ülejäänu. Võid vaadata ka [Hyprmoni](https://github.com/erans/hyprmon/), kui soovid TUI-d, mis aitaks sind mitme ekraani paigutamisel.

Omarchy ei muuda kunagi faili `monitors.lua` ja paneelil tehtud valikud on ülimuslikud kõigi sama monitori reeglite suhtes selles failis. Kui eelistad seada oma monitorid täielikult selles failis, lisa sinna `omarchy_monitor_panel_settings = false` ja paneeli muudatused kestavad ainult seni, kuni Hyprland uuesti laadib.

### Ekraanide vahel liikumine

Nooleklahvid töötavad monitoride vahel, millel on sinu paigutuses ühine serv. Ekraanid, mis puutuvad kokku ainult nurgast või mille vahel on tühimik, ei ole naabrid, nii et kasuta nende vahel liikumiseks klahve `Ctrl + Alt + Tab`.

| Kiirklahv | Monitoride vahel |
| --- | --- |
| `Super + Arrow` | Liigutab fookuse sellel küljel olevale monitorile, kui selles suunas ei ole enam ühtegi akent |
| `Super + Shift + Arrow` | Vahetab sellel küljel oleval monitoril oleva aknaga |
| `Super + Alt + Arrow` | Liigutab akna sellel küljel oleval monitoril olevasse rühma |
| `Super + Shift + Ctrl + Arrow` | Liigutab akna sellel küljel olevale monitorile, selle näidatavale tööruumile |
| `Super + Shift + Alt + Arrow` | Liigutab tööruumi sellel küljel olevale monitorile, säilitades selle numbri, kui see on vaba |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Liigutab fookuse järgmisele või eelmisele monitorile, paigutusest sõltumata |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Püsivad monitoril, millel oled |

### Tööruumid igal monitoril

Igal monitoril on oma tööruumid 1 kuni 10, nii et `Super + 1` tähendab alati selle monitori esimest tööruumi, millel oled.

Ülejäänut vajad ainult siis, kui kirjutad Hyprlandi [tööruumi reegleid](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) või aknareegleid konkreetse monitori jaoks. Kulisside taga nummerdab Hyprland tööruumid siiski kõigi monitoride lõikes: sinu sülearvuti ekraan (või esimene monitor) saab 1–10, järgmine monitor 11–20 ja nii edasi ning iga monitor säilitab oma ploki iga kord, kui selle ühendad. Kasuta neid numbreid oma reeglites, nii et tööruum 12 on sinu teise monitori teine tööruum. Fail `~/.local/state/omarchy/monitors/workspaces` loetleb, milline plokk igal monitoril on.

### Apple'i ekraanid

Kui kasutad Apple'i ekraani, töötavad tavalised klaviatuuri heledusklahvid automaatselt ka siis, kui oled sellele keskendunud. Seda tehakse kerneli taustvalguse kaudu, kui ekraan seda pakub, ja muul juhul käsu `asdcontrol` kaudu.

Inteli masinatel ühendu Apple'i ekraanidega tavalise Thunderbolt kaabli abil. Teistel Thunderboltita masinatel pead selle tööle saamiseks tavaliselt kasutama [DP + USB-A -> USB-C kaablit](https://www.amazon.com/dp/B0BNX7MS6N). See kaabel paneb ka Studio Display kõlarid ja veebikaamera usaldusväärselt tööle.

Kui kasutad Apple 6K XDR ekraani, võid näha oma `hyprctl monitors` loendis fantoomekraani. Saad selle välja lülitada millegagi nagu `hl.monitor({ output = "DP-2", disabled = true })` failis `~/.config/hypr/monitors.lua`.

### Millist monitori osta

Omarchy on parim 2x-võimekusega retina-klassi ekraanil. Seda vajad, et saada need ilusad, teravad programmeerijafondid, ja selle jaoks on optimeeritud peaaegu kõik uued kõrge eraldusvõimega ekraanidega premium-sülearvutid. Lauaarvutil tähendab see 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) või 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
