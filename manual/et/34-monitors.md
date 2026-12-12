# Monitorid

Peaaegu kõike sinu ekraanide kohta saab seadistada ühest kohast: ülemisel ribal asuvalt kuvapaneelilt, mille avad kuvapaneeli ikoonile klõpsates või `Super + Ctrl + D` vajutades. Sellega saab iga monitori puhul määrata mastaabi, heleduse, eraldusvõime, värskendussageduse, pööramise ja asendi, lisaks kogu töölaua teksti suuruse. Selles peatükis käime läbi paneeli, sellega kokku käivad kiirklahvid ja konfiguratsioonifaili nende väheste asjade jaoks, milleni paneel ei ulatu.

![Kuvapaneel teksti suuruse liuguri, skaleerimisnuppudega 1x kuni 4x ja kahe monitori paigutusega](images/monitors-display-panel.webp)

### Skaleerimine

Mastaap on see, kui suurelt kõike joonistatakse. Omarchy laseb Hyprlandil iga monitori jaoks mastaabi valida, nii et madalama tihedusega ekraani ei sunnita 2x peale. Kui valik ei ole sinu maitse järgi, näiteks 27" või 32" 4K puhul, muuda seda:

- Vali kuvapaneelil mastaap (`Super + Ctrl + D`) või
- Liigu peamiste mastaapide (1x, 1.25x, 1.6x, 2x, 3x, 4x) vahel suurema poole `Super + /` ja väiksema poole `Super + Alt + /` abil.

Mõlemal juhul rakendub muudatus ainult monitorile, millel fookus on, nii et sülearvuti ekraanil ja välisel ekraanil võib kummalgi olla oma mastaap.

Paneelil tehtud valikud salvestatakse iga füüsilise monitori kohta faili `~/.local/state/omarchy/monitors/settings`, nii et need püsivad ka pärast taaskäivitust ja järgnevad monitorile, ükskõik millisesse porti või dokki see järgmisena ühendatakse.

#### Kui mõned rakendused tulevad liiga suured

GTK ja X11 rakendused on monitoripõhise skaleerimise erand. Neil on kõigi ekraanide jaoks üks ühine mastaap, mille määrab keskkonnamuutuja `GDK_SCALE`, ja need joonistatakse alguses 2x ekraani jaoks, kuni valid kuvapaneelil mastaabi. Nii võivad need 1080p või 1440p ekraanil liiga suured tulla.

Lahendus on valida paneelil selle monitori jaoks 1x, seejärel liiga suured rakendused sulgeda ja uuesti avada, sest muudatus jõuab ainult pärast seda käivitatud rakendusteni. (Kõik aknad saab korraga sulgeda `Ctrl + Alt + Del` abil!)

Kui oled mastaabi valinud, järgib `GDK_SCALE` kõige madalama mastaabiga monitori, nii et kahe erineva ekraaniga tulevad need rakendused tihedamal ekraanil pigem natuke väiksed kui teisel liiga suured.

### Teksti suuremaks või väiksemaks tegemine

Monitori skaleerimine muudab kõigi asjade suurust. Kui tahad ainult suuremat või väiksemat _teksti_, kasuta kuvapaneeli teksti suuruse liugurit või selle taga olevat käsku:

```
omarchy display text size 14
```

See võtab pikslisuuruse vahemikus 9 kuni 20 ja muudab korraga Omarchy kesta, GTK rakendusi ja sinu terminali, nii et kogu töölaud jääb proportsiooni. Käivita see ilma argumendita, et näha, kus praegu oled, ja `omarchy display text size reset`, et vaikeväärtuse juurde tagasi minna. Foot on ainus mahajääja: sel pole võimalust oma konfiguratsiooni uuesti laadida, nii et juba töötavad terminalid hoiavad vana suurust, kuni avad uue.

### Heleduse juhtimine

Monitori heledust juhitakse spetsiaalsete heleduse tõstmise/langetamise funktsiooniklahvidega. Hoia neid vajutades all `Shift`, et minna maksimaalse või minimaalse heleduseni. Klahvid juhivad ekraani, millel fookus on, nii et väliseid monitore, mis räägivad DDC/CI keelt (monitoriga selle kaabli kaudu suhtlemise standard), reguleeritakse samamoodi nagu sülearvuti ekraani.

### Sülearvuti ekraanide laiendamine ja peegeldamine

Kui ühendad sülearvutiga välise ekraani, laiendatakse kuva automaatselt. Saad selle asemel peegeldamise peale muuta kuvapaneelil valikutega _Extend_ | _Mirror_, Omarchy menüüs _Trigger > Hardware_ alt või `Super + Ctrl + Alt + Delete` abil. See on eriti abiks, kui see väline ekraan on projektor ja tahad töötamise ajal midagi näidata.

Kui laiendad, lülitab sülearvuti kaane sulgemine sisemise ekraani automaatselt välja ja kaane avamine lülitab selle tagasi sisse. Saad seda ka käsitsi juhtida Omarchy menüü _Trigger > Hardware_ alt või `Super + Ctrl + Delete` abil.

Mida kaane sulgemine teeb, sõltub voolust ja ekraanidest:

| Olukord | Kaane sulgemine |
| --- | --- |
| Vooluvõrku ühendatud, väline ekraan küljes | Sülearvuti jääb ärkvele, isegi kui väline ekraan korraks lahti ühendub |
| Vooluvõrku ühendatud, välist ekraani pole | Sülearvuti lukustub, aga ei jää magama |
| Aku peal | Sülearvuti uinub nagu tavaliselt |

### Mitme ekraani paigutamine

Kuvapaneel joonistab sinu ekraanid sinna, kus nad asuvad: lohista üks teise külje vastu, et see sinna liigutada, ja paigutus salvestatakse koos iga monitori muude seadistustega.

Kõige selle jaoks, mida paneel ei kata, lisa `hl.monitor` kirjed faili `~/.config/hypr/monitors.lua`. Failis on kaasas kommenteeritud näited monitori väljalülitatuna hoidmise, paneeli poolt pakkumata režiimide, 10-bitise värvi ja muutuva värskendussageduse kohta ning ülejäänu leiab [Hyprlandi monitoride dokumentatsioonist](https://wiki.hypr.land/Configuring/Basics/Monitors/). Võid vaadata ka [Hyprmoni](https://github.com/erans/hyprmon/), kui tahad TUI abi mitme ekraani paigutamisel.

Omarchy ei muuda kunagi faili `monitors.lua` ja paneelil tehtud valikud on ülemad kõigist seal sama monitori kohta käivatest reeglitest. Kui eelistad monitore seadistada täielikult selles failis, lisa sinna `omarchy_monitor_panel_settings = false` ja paneeli muudatused kestavad ainult seni, kuni Hyprland uuesti laadib.

### Ekraanide vahel liikumine

Nooleklahvid töötavad üle monitoride, millel on sinu paigutuses ühine serv. Ekraanid, mis puudutavad ainult nurgast või mille vahel on vahe, ei ole naabrid, nii et kasuta nende vahel liikumiseks `Ctrl + Alt + Tab`.

| Kiirklahv | Monitoride vahel |
| --- | --- |
| `Super + Arrow` | Liigutab fookuse sellel küljel olevale monitorile, kui selles suunas pole enam ühtegi akent |
| `Super + Shift + Arrow` | Vahetab sellel küljel oleval monitoril oleva aknaga |
| `Super + Alt + Arrow` | Liigutab akna sellel küljel oleval monitoril olevasse rühma |
| `Super + Shift + Ctrl + Arrow` | Liigutab akna sellel küljel olevale monitorile, selle näidatavale tööruumile |
| `Super + Shift + Alt + Arrow` | Liigutab tööruumi sellel küljel olevale monitorile, säilitades selle numbri, kui see on vaba |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Liigutab fookuse järgmisele või eelmisele monitorile, paigutusest sõltumata |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Jäävad monitorile, millel oled |

### Tööruumid igal monitoril

Igal monitoril on oma tööruumid 1 kuni 10, nii et `Super + 1` tähendab alati selle monitori esimest tööruumi, millel oled.

Ülejäänut on sul vaja ainult siis, kui kirjutad Hyprlandi [tööruumi reegleid](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) või aknareegleid konkreetse monitori jaoks. Kulisside taga nummerdab Hyprland tööruumid ikkagi kõigi monitoride üleselt: sinu sülearvuti ekraan (või esimene monitor) saab 1–10, järgmine monitor 11–20 ja nii edasi ning iga monitor säilitab oma ploki iga kord, kui selle ühendad. Kasuta neid numbreid oma reeglites, nii et tööruum 12 on sinu teise monitori teine tööruum. Fail `~/.local/state/omarchy/monitors/workspaces` loetleb, milline plokk igal monitoril on.

### Apple'i ekraanid

Kui kasutad Apple'i ekraani, töötavad ka tavalised klaviatuuri heleduse klahvid automaatselt, kui fookus on sellel. Seda tehakse käsu `asdcontrol` kaudu.

Inteli masinatel ühendu Apple'i ekraanidega tavalise Thunderbolti kaabli abil. Teistel masinatel, millel Thunderbolti pole, tuleb selle toimima saamiseks tavaliselt kasutada [DP + USB-A -> USB-C kaablit](https://www.amazon.com/dp/B0BNX7MS6N). See kaabel paneb usaldusväärselt tööle ka Studio Display kõlarid ja veebikaamera.

Kui kasutad Apple'i 6K XDR ekraani, võid oma `hyprctl monitors` loendis näha fantoomekraani. Saad selle välja lülitada millegagi nagu `hl.monitor({ output = "DP-2", disabled = true })` failis `~/.config/hypr/monitors.lua`.

### Millist monitori osta

Omarchy on parim 2x-võimekusega retina-klassi ekraanil. Seda on sul vaja, et saada need mõnusad, teravad programmeerijafondid, ja selleks on optimeeritud peaaegu kõik uued kõrge eraldusvõimega ekraanidega premium-sülearvutid. Lauaarvuti puhul tähendab see 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) või 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
