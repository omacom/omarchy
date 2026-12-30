# Monitorid

Peaaegu kõik, mis puudutab teie ekraane, on seatud ühes kohas: ülemise riba ekraanipaneelis, mille avate ekraani ikoonil klõpsates või vajutades `Super + Ctrl + D`. See määrab iga monitori skaala, heleduse, eraldusvõime, värskendussageduse, pööramise ja asendi ning lisaks kogu töölaua teksti suuruse. Selles peatükis käsitletakse paneeli, sellega seotud kiirklahve ja konfiguratsioonifaili nende väheste asjade jaoks, milleni paneel ei ulatu.

![Ekraanipaneel teksti suuruse liuguri, skaalanuppudega 1x kuni 4x ja kahe monitori paigutusega](images/monitors-display-panel.webp)

### Skaleerimine

Skaala on see, kui suurelt kõike joonistatakse. Omarchy laseb Hyprlandil valida iga monitori jaoks skaala, nii et madalama tihedusega ekraani ei sunnita 2x peale. Kui valik ei ole teie maitse järgi, näiteks 27" või 32" 4K puhul, muutke seda:

- Valige ekraanipaneelis skaala (`Super + Ctrl + D`) või
- Astuge läbi peamiste skaalade (1x, 1.25x, 1.5x, 2x, 3x, 4x) `Super + /` abil kõrgemale ja `Super + Alt + /` abil madalamale.

Mõlemal juhul kehtib muudatus ainult monitorile, millele olete fokuseeritud, nii et sülearvuti ekraanil ja välisel ekraanil võib kummalgi olla oma skaala.

Teie valikud paneelis salvestatakse iga füüsilise monitori kohta faili `~/.local/state/omarchy/monitors/settings`, nii et need püsivad taaskäivituse järel ja järgnevad monitorile, millisesse porti või dokki see järgmisena ühendatakse.

#### Kui mõned rakendused tulevad liiga suured

GTK ja X11 rakendused jagavad ühte skaalat kõigi ekraanide jaoks. Omarchy määrab `GDK_SCALE` madalaima ühendatud monitori skaala põhjal, ümardatuna täisarvuni, juba enne ekraanipaneeli avamist. Kahel erineval ekraanil võivad need rakendused tihedamal ekraanil tunduda veidi väikesed.

Kui automaatne skaala on teie ekraani jaoks vale, valige paneelis skaala ja taaskäivitage rakendused, mis tunduvad valed. Kui käivitusprogrammist avatud rakendused kasutavad endiselt varasemat skaalat, logige välja ja uuesti sisse. Võite ka määrata `GDK_SCALE` reaga nagu `hl.env("GDK_SCALE", "1")` failis `~/.config/hypr/monitors.lua`. Paneelis ühendatud monitori jaoks salvestatud skaala on ülimuslik.

### Teksti suuremaks või väiksemaks muutmine

Monitori skaleerimine muudab kõige suurust. Kui soovite ainult suuremat või väiksemat _teksti_, kasutage ekraanipaneelis teksti suuruse liugurit või selle taga olevat käsku:

```
omarchy display text size 14
```

See võtab pikslisuuruse vahemikus 9 kuni 20 ja liigutab Omarchy kesta, GTK rakendusi ja teie terminali koos, nii et kogu töölaud püsib proportsioonis. Käivitage see ilma argumendita, et näha, kus te olete, ja `omarchy display text size reset`, et minna tagasi vaikeväärtusele. Foot on ainus mahajääja: sellel pole võimalust oma konfiguratsiooni uuesti laadida, nii et töötavad terminalid säilitavad oma vana suuruse, kuni avate uue.

### Heleduse reguleerimine

Monitori heledust reguleeritakse spetsiaalsete funktsiooniklahvidega heleduse suurendamiseks/vähendamiseks. Hoidke `Shift` all, kui neid vajutate, et minna maksimaalsele või minimaalsele heledusele. Klahvid reguleerivad ekraani, millele olete fokuseeritud, nii et väliseid monitore reguleeritakse samamoodi nagu sülearvuti ekraani, kas monitori pakutava kerneli taustvalguse kaudu või DDC/CI kaudu (standard monitori juhtimiseks selle kaabli kaudu).

### Sülearvuti ekraanide laiendamine ja peegeldamine

Kui ühendate sülearvutiga välise ekraani, laiendatakse ekraani automaatselt. Saate seda selle asemel peegeldamiseks muuta ekraanipaneelis _Laienda_ | _Peegelda_, Omarchy menüüs _Trigger > Hardware_ või `Super + Ctrl + Alt + Delete` abil. See on eriti kasulik, kui see väline ekraan on projektor ja soovite töötamise ajal midagi näidata.

Kui laiendate, lülitab sülearvuti kaane sulgemine sisemise ekraani automaatselt välja ja kaane avamine lülitab selle uuesti sisse. Saate seda ka käsitsi juhtida Omarchy menüüs _Trigger > Hardware_ abil või `Super + Ctrl + Delete` abil.

Mida kaane sulgemine teeb, sõltub toite ja ekraanidest:

| Olukord | Kaane sulgemine |
| --- | --- |
| Vooluvõrku ühendatud, väline ekraan ühendatud | Sülearvuti jääb ärkvel, isegi kui väline ekraan korraks lahti ühendub |
| Vooluvõrku ühendatud, välist ekraani pole | Sülearvuti lukustub, kuid ei uinu |
| Akutoitel | Sülearvuti peatub tavapäraselt |

### Mitme ekraani paigutamine

Ekraanipaneel joonistab teie ekraanid sinna, kus nad asuvad: lohistage üks teise külje vastu, et see sinna liigutada, ja paigutus salvestatakse koos iga monitori muude seadistustega.

Kõige jaoks, mida paneel ei kata, lisage `hl.monitor` kirjed faili `~/.config/hypr/monitors.lua`. Failiga on kaasas kommenteeritud näited monitori väljalülitatuna hoidmiseks, režiimide jaoks, mida paneel ei paku, 10-bitise värvi ja muutuva värskendussageduse jaoks ning [Hyprlandi monitoride dokumentatsioonil](https://wiki.hypr.land/Configuring/Basics/Monitors/) on ülejäänu. Võite vaadata ka [Hyprmon](https://github.com/erans/hyprmon/), kui soovite TUI-d, mis aitab teil mitme ekraani positsioneerimisel.

Omarchy ei muuda kunagi faili `monitors.lua` ja paneelis tehtud valikud on ülimuslikud sama monitori mis tahes reegli suhtes selles. Kui eelistate seada oma monitorid täielikult selles failis, lisage sinna `omarchy_monitor_panel_settings = false` ja paneeli muudatused kestavad ainult seni, kuni Hyprland uuesti laadib.

### Ekraanide vahel liikumine

Nooleklahvid töötavad üle monitoride, mis jagavad teie paigutuses serva. Ekraanid, mis puudutavad ainult nurgast või mille vahel on tühimik, ei ole naabrid, nii et kasutage nende vahel liikumiseks `Ctrl + Alt + Tab`.

| Kiirklahv | Üle monitoride |
| --- | --- |
| `Super + Arrow` | Liigutab fookuse sellel küljel olevale monitorile, kui selles suunas pole enam akent |
| `Super + Shift + Arrow` | Vahetab sellel küljel oleval monitoril oleva aknaga |
| `Super + Alt + Arrow` | Liigutab akna sellel küljel oleval monitoril olevasse rühma |
| `Super + Shift + Ctrl + Arrow` | Liigutab akna sellel küljel olevale monitorile, tööalale, mida see näitab |
| `Super + Shift + Alt + Arrow` | Liigutab tööala sellel küljel olevale monitorile, säilitades selle numbri, kui see on vaba |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Liigutab fookuse järgmisele või eelmisele monitorile, olenemata paigutusest |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Jäävad monitorile, millel olete |

### Tööalad igal monitoril

Igal monitoril on oma tööalad 1 kuni 10, nii et `Super + 1` tähendab alati selle monitori esimest tööala, millel olete.

Ülejäänut vajate ainult siis, kui kirjutate Hyprlandi [tööalade reegleid](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) või aknareegleid konkreetse monitori jaoks. Kulisside taga nummerdab Hyprland endiselt tööalasid kõigi monitoride lõikes: teie sülearvuti ekraan (või esimene monitor) saab 1–10, järgmine monitor 11–20 ja nii edasi ning iga monitor säilitab oma ploki iga kord, kui selle ühendate. Kasutage neid numbreid oma reeglites, nii et tööala 12 on teie teise monitori teine tööala. `~/.local/state/omarchy/monitors/workspaces` loetleb, milline plokk igal monitoril on.

### Apple'i ekraanid

Kui kasutate Apple'i ekraani, töötavad tavalised klaviatuuri heleduse klahvid automaatselt ka siis, kui olete sellele fokuseeritud. Seda tehakse kerneli taustvalguse kaudu, kui ekraan seda pakub, ja muul juhul käsu `asdcontrol` kaudu.

Inteli masinatel ühendage Apple'i ekraanidega tavalise Thunderbolt kaabli abil. Teistel masinatel ilma Thunderboltita peate tavaliselt kasutama [DP + USB-A -> USB-C kaablit](https://www.amazon.com/dp/B0BNX7MS6N), et see töötaks. See kaabel on ka see, mis paneb Studio Display kõlarid ja veebikaamera usaldusväärselt tööle.

Kui kasutate Apple'i 6K XDR ekraani, võite näha oma `hyprctl monitors` loendis fantoomekraani. Saate selle välja lülitada millegagi nagu `hl.monitor({ output = "DP-2", disabled = true })` failis `~/.config/hypr/monitors.lua`.

### Millist monitori osta

Omarchy on parim 2x-võimekusega retina-klassi ekraanil. Seda vajate, et saada need kenad, teravad programmeerija fondid, ja selle jaoks on optimeeritud peaaegu kõik uued kõrge eraldusvõimega ekraanidega premium-sülearvutid. Lauaarvutil tähendab see 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) või 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
