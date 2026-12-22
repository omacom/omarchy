# Monitorid

Peaaegu kõik sinu ekraanide kohta käiv on seadistatud ühes kohas: ülemise riba kuvaripaneelil, mille avad, kui klõpsad kuvariikoonil või vajutad `Super + Ctrl + D`. See määrab iga monitori skaala, heleduse, eraldusvõime, värskendussageduse, pööramise ja asukoha ning lisaks kogu töölaua teksti suuruse. See peatükk käsitleb paneeli, sellega seotud kiirklahve ja konfiguratsioonifaili nende väheste asjade jaoks, milleni paneel ei ulatu.

![Kuvaripaneel koos teksti suuruse liuguri, skaalanuppudega 1x kuni 4x ja kahe monitori paigutusega](images/monitors-display-panel.webp)

### Skaleerimine

Skaala on see, kui suurena kõike joonistatakse. Omarchy laseb Hyprlandil iga monitori jaoks skaala valida, nii et madalama tihedusega ekraani ei sunnita 2x peale. Kui valik sulle ei meeldi, ütleme 27" või 32" 4K puhul, muuda seda:

- Vali kuvaripaneelil skaala (`Super + Ctrl + D`) või
- Liigu peamiste skaalade (1x, 1.25x, 1.6x, 2x, 3x, 4x) vahel klahviga `Super + /`, et minna suuremaks, ja `Super + Alt + /`, et minna väiksemaks.

Mõlemal juhul kehtib muudatus ainult monitorile, millele oled parajasti fokusseeritud, nii et sülearvuti ekraanil ja välisel ekraanil saab kummalgi olla oma skaala.

Sinu valikud paneelis salvestatakse füüsilise monitori kaupa faili `~/.local/state/omarchy/monitors/settings`, nii et need püsivad ka pärast taaskäivitust ja järgnevad monitorile, millisesse porti või dokki see järgmisena ühendatakse.

#### Kui mõned rakendused tulevad välja liiga suurena

GTK ja X11 rakendused on erand monitoripõhisest skaleerimisest. Neil on kõigi ekraanide jaoks üks ühine skaala, mille määrab keskkonnamuutuja nimega `GDK_SCALE`, ja need joonistatakse alguses 2x ekraani jaoks, kuni valid kuvaripaneelis skaala. Nii et 1080p või 1440p ekraanil võivad need tulla välja liiga suurena.

Parandus on valida selle monitori jaoks paneelis 1x, seejärel sulgeda ja uuesti avada liiga suured rakendused, sest muudatus jõuab ainult pärast seda käivitatud rakendusteni. (Saad kõik aknad korraga sulgeda klahvidega `Ctrl + Alt + Del`!)

Kui oled skaala valinud, järgib `GDK_SCALE` kõige madalama skaalaga monitori, nii et kahe erineva ekraani puhul tulevad need rakendused tihedamal ekraanil pigem veidi väikesena välja, selle asemel et teisel liiga suured olla.

### Teksti suuremaks või väiksemaks tegemine

Monitori skaleerimine muudab kõige suurust. Kui tahad ainult suuremat või väiksemat _teksti_, kasuta kuvaripaneelis teksti suuruse liugurit või selle taga olevat käsku:

```
omarchy display text size 14
```

See võtab pikslisuuruse vahemikus 9 kuni 20 ja liigutab Omarchy kesta, GTK rakendusi ja sinu terminali koos, nii et kogu töölaud püsib proportsioonis. Käivita see ilma argumendita, et näha, kus sa parajasti oled, ja `omarchy display text size reset`, et minna tagasi vaikeväärtuse juurde. Foot on ainus mahajääja: sellel pole võimalust oma konfiguratsiooni uuesti laadida, nii et töötavad terminalid hoiavad oma vana suurust, kuni avad uue.

### Heleduse reguleerimine

Monitori heledust reguleeritakse spetsiaalsete funktsiooniklahvidega heledus üles/alla. Hoia neid vajutades all `Shift`, et minna maksimaalsele või minimaalsele heledusele. Klahvid reguleerivad ekraani, millele oled fokusseeritud, nii et väliseid monitore reguleeritakse samamoodi nagu sülearvuti ekraani, kas monitori pakutava kerneli taustvalguse kaudu või DDC/CI kaudu (standard monitori reguleerimiseks selle kaabli kaudu).

### Sülearvuti ekraanide laiendamine ja peegeldamine

Kui ühendad sülearvutiga välise ekraani, laiendatakse ekraani automaatselt. Saad selle asemel peegeldamiseks muuta kuvaripaneelis _Extend_ | _Mirror_, Omarchy menüüs _Trigger > Hardware_ või klahvidega `Super + Ctrl + Alt + Delete`. See on eriti abiks, kui see väline ekraan on projektor ja sa tahad töötamise ajal midagi näidata.

Kui laiendad, lülitab sülearvuti kaane sulgemine sisemise ekraani automaatselt välja ja kaane avamine lülitab selle uuesti sisse. Saad seda ka käsitsi reguleerida Omarchy menüüs _Trigger > Hardware_ või klahvidega `Super + Ctrl + Delete`.

Mida kaane sulgemine teeb, sõltub toitest ja ekraanidest:

| Olukord | Kaane sulgemine |
| --- | --- |
| Vooluvõrku ühendatud, väline ekraan küljes | Sülearvuti jääb ärkvele, isegi kui väline ekraan korraks ühenduse kaotab |
| Vooluvõrku ühendatud, välist ekraani pole | Sülearvuti lukustub, kuid ei lähe unerežiimi |
| Aku peal | Sülearvuti läheb nagu tavaliselt peatamisrežiimi |

### Mitme ekraani korraldamine

Kuvaripaneel joonistab sinu ekraanid sinna, kus nad asuvad: lohista üks teise külje vastu, et see sinna liigutada, ja paigutus salvestatakse koos iga monitori muude seadistustega.

Kõige jaoks, mida paneel ei kata, lisa `hl.monitor` kirjed faili `~/.config/hypr/monitors.lua`. Failiga on kaasas kommenteeritud näited monitori väljalülitatuna hoidmise, paneeli poolt pakkumata režiimide, 10-bitise värvi ja muutuva värskendussageduse kohta ning [Hyprlandi monitori dokumentatsioon](https://wiki.hypr.land/Configuring/Basics/Monitors/) sisaldab ülejäänut. Saad vaadata ka [Hyprmoni](https://github.com/erans/hyprmon/), kui soovid TUI-d, mis aitab sind mitme ekraani paigutamisega.

Omarchy ei muuda kunagi faili `monitors.lua` ja paneelis tehtud valikud on ülimuslikud sama monitori iga reegli suhtes selles failis. Kui eelistad oma monitorid seadistada täielikult selles failis, lisa sinna `omarchy_monitor_panel_settings = false` ja paneeli muudatused kestavad ainult seni, kuni Hyprland uuesti laeb.

### Ekraanide vahel liikumine

Nooleklahvid töötavad üle monitoride, mis jagavad sinu paigutuses serva. Ekraanid, mis puudutavad ainult nurgast või mille vahel on vahe, ei ole naabrid, nii et nende vahel liikumiseks kasuta `Ctrl + Alt + Tab`.

| Kiirklahv | Üle monitoride |
| --- | --- |
| `Super + Arrow` | Liigutab fookuse sellel küljel olevale monitorile, kui selles suunas pole enam ühtegi akent jäänud |
| `Super + Shift + Arrow` | Vahetab sellel küljel oleval monitoril oleva aknaga |
| `Super + Alt + Arrow` | Liigutab akna sellel küljel oleval monitoril olevasse rühma |
| `Super + Shift + Ctrl + Arrow` | Liigutab akna sellel küljel olevale monitorile, selle näidatavale tööruumile |
| `Super + Shift + Alt + Arrow` | Liigutab tööruumi sellel küljel olevale monitorile, säilitades selle numbri, kui see on vaba |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Liigutab fookuse järgmisele või eelmisele monitorile, olenemata paigutusest |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Jäävad monitorile, millel oled |

### Tööruumid igal monitoril

Igal monitoril on oma tööruumid 1 kuni 10, nii et `Super + 1` tähendab alati selle monitori esimest tööruumi, millel oled.

Ülejäänut vajad ainult siis, kui kirjutad Hyprlandi [tööruumi reegleid](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) või aknareegleid konkreetse monitori jaoks. Kulisside taga nummerdab Hyprland tööruumid siiski kõigi monitoride lõikes: sinu sülearvuti ekraan (või esimene monitor) saab 1–10, järgmine monitor 11–20 ja nii edasi ning iga monitor säilitab oma ploki iga kord, kui selle ühendad. Kasuta neid numbreid oma reeglites, nii et tööruum 12 on sinu teise monitori teine tööruum. `~/.local/state/omarchy/monitors/workspaces` loetleb, milline plokk igal monitoril on.

### Apple'i ekraanid

Kui kasutad Apple'i ekraani, töötavad tavalised klaviatuuri heledusklahvid automaatselt ka siis, kui oled sellele fokusseeritud. See toimub kerneli taustvalguse kaudu, kui ekraan seda pakub, ja muul juhul käsu `asdcontrol` kaudu.

Intel masinatel ühendu Apple'i ekraanidega tavalise Thunderbolt kaabli abil. Teistel masinatel ilma Thunderboltita pead tavaliselt kasutama [DP + USB-A -> USB-C kaablit](https://www.amazon.com/dp/B0BNX7MS6N), et see tööle saada. See kaabel paneb ka Studio Display kõlarid ja veebikaamera usaldusväärselt tööle.

Kui kasutad Apple 6K XDR ekraani, võid näha oma `hyprctl monitors` loendis fantoomekraani. Saad selle välja lülitada millegagi nagu `hl.monitor({ output = "DP-2", disabled = true })` failis `~/.config/hypr/monitors.lua`.

### Millist monitori osta

Omarchy on parim 2x-võimekusega retina-klassi ekraanil. Seda vajad, et saada need kenad, teravad programmeerijafondid, ja selleks on optimeeritud peaaegu kõik uued kõrge eraldusvõimega ekraanidega premium-sülearvutid. Lauaarvuti puhul tähendab see 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) või 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
