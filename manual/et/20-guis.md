# Töölauarakendused

Need on graafilised rakendused, mis Omarchyga kaasa tulevad, asjade jaoks, mida sa meelsamini terminalis ei teeks. Enamik käivitub Omarchy menüüst (`Super + Space`, seejärel sisesta nimi) ja neil, mida iga päev kasutad, on oma kiirklahv. Brauseritel on [oma peatükk](18-browsers.md), nagu ka [veebirakendustel](19-web-apps.md) ja [terminalirakendustel](29-tuis.md).

## Failid ja kettad

### Files

Files (Folio) on graafiline failihaldur. `Super + Shift + F` avab selle ja `Super + Shift + Alt + F` avab selle kataloogis, kus su terminal parasjagu on, mis säästab palju klõpsamist. `Ctrl + L` laseb sul tee sisestada ja mis tahes failil `Space` vajutamine näitab seda täissuuruses eelvaates ilma avamata.

![Files näitab Pictures kausta veergudes, valitud pildi eelvaate ja üksikasjadega](images/guis-folio.webp)

Ühenda USB-mälupulk või SD-kaart ja see ühendatakse automaatselt, nii et see ilmub lihtsalt külgribale. Millegi põhjalikuma jaoks — draivi vormindamine, SMART-i tervise kontrollimine, partitsioonide loomine — käivita Omarchy menüüst (`Super + Space`) _Disks_. SMART on draivi enda tervisearuanne.

Krüptitud draiv küsib ühendamisel oma parooli. Et üks lukustuks ise lahti:

1. Lisa sellele võtmefail käsuga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Leia krüptitud partitsiooni UUID käsuga `lsblk -dno UUID /dev/sdX1`.
3. Pane võtmefail asukohta `~/.config/omarchy/drive-keys/<UUID>`, loetavaks ainult sulle (`chmod 600`).

Kui see võtmefail puudub või sellest keeldutakse, küsitakse sinult nagu tavaliselt parooli.

Topeltklõps järgib mõistlikke vaikevalikuid: pildid, videod ja muusika avanevad rakenduses Omaview, PDF-id rakenduses Document Viewer, Markdown rakenduses Omawrite ja lihttekst sinu redaktoris, Plain, kui sa ei vali _Setup > Defaults > Editor_ alt teist.

#### Teised arvutid, võrgukettad ja telefonid

Sinu [Tailscale](36-networking.md#tailscale) võrgus olevad masinad ilmuvad Filesi külgribale iseenesest ja avanevad SFTP kaudu. See on lihtsaim viis oma arvutiteni jõudmiseks.

Windowsi jagatud kausta või NAS-i jaoks on esmalt vaja ühte käsku terminalis. Omarchyga on kaasas kõik, mida nende ühendamiseks vaja, aga Filesil pole selle jaoks nuppu:

```
gio mount smb://nas.local/photos
```

See küsib kasutajanime ja parooli, kui jagatud kaust neid tahab. Jagatud kaust ilmub seejärel kaustana asukohas `/run/user/$UID/gvfs/`, mille saad Filesis avada, vajutades `Ctrl + L` ja sisestades selle tee, ning kinnitada klahvidega `Ctrl + P`, et see oleks järgmine kord ühe klõpsu kaugusel. NFS töötab samamoodi kujul `nfs://server/path`. `gio mount -u smb://nas.local/photos` ühendab selle lahti.

Androidi telefon töötab USB-kaabli kaudu samamoodi. Määra telefonis _File transfer_, kui see küsib, milleks kaabel on, seejärel käivita `gio mount -li`, et näha selle aadressi (see algab kujuga `mtp://`), ühenda see käsuga `gio mount` ja selle salvestusruum ilmub samasse kausta.

iPhone'e kaabli kaudu ei toetata. Kasuta selle asemel [LocalSend](#localsend), mis töötab iga telefoniga samas Wi-Fi võrgus ja ei vaja üldse kaablit.

#### Faili avamine teises rakenduses

Et avada üks fail millegi muuga kui vaikevalikuga, tee sellel Filesis paremklõps (või vajuta `Alt + Enter`) ja vali, et avada see teise rakendusega.

Sinu brauser, terminal ja redaktor valitakse Omarchy menüüs _Setup > Defaults_ alt ja iga rakendus järgib seda valikut.

Mis tahes muu failitüübi puhul muudad vaikevalikut terminalist. Oletame, et tahad, et PDF-id avaneksid Document Vieweri asemel Chrome'is:

1. Küsi, mis liiki fail see on: `xdg-mime query filetype ~/Documents/report.pdf` vastab `application/pdf`.
2. Leia rakenduse nimi: `ls /usr/share/applications ~/.local/share/applications` loetleb iga rakenduse `.desktop` failina ja Chrome'i oma on `google-chrome.desktop`.
3. Pane need kaks kokku: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näitab, mis on praegu määratud.

### Disktree

Kui draiv täis saab ja sul pole aimugi, mis seda sööb, käivita Omarchy menüüst (`Super + Space`) [Disktree](https://github.com/tobi/disktree). See näitab sinu kodukataloogi graafilist puukaarti. Suuremad plokid võtavad rohkem ruumi; liigu kataloogides klaviatuuri või hiirega, märgi, mis peab minema, ja vaata oma valikud enne läbi, kui midagi eemaldad. Käivita `disktree --disk`, et skannida kogu ketas.

## Kirjutamine ja kontor

### Plain

[Plain](https://github.com/omacom/plain) on Omarchy enda ülilihtne tekstiredaktor konfiguratsioonifailide jaoks, tavaliste klahvidega nagu `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. See on uutel installidel vaikeredaktor, nii et see avab konfiguratsiooni- ja tekstifaile, kui sa ei vali _Setup > Defaults > Editor_ alt teist.

![Plain redigeerib Lua konfiguratsioonifaili, külgribal failide loend](images/guis-plain.webp)

Käivitad Plaini klahvidega `Super + Shift + N` või _Text Editor_ nime all Omarchy menüü kaudu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchy enda ülilihtne Markdowni kirjutamisrakendus. Ei mingeid hoidlaid, ei mingeid lisamooduleid, ainult sina ja sõnad.

Käivitad Omawrite'i klahvidega `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on tasuta ja väga laiendatav märkmete tegemise rakendus, mis kasutab salvestamiseks lihtsaid Markdowni faile.

Obsidian on tasuta kõigeks otstarbeks, sealhulgas isiklikuks, äriliseks ja mittetulunduslikuks kasutuseks. See pakub ka [ärilist lisamoodulit sünkroonimiseks](https://obsidian.md/sync) iOS-i ja Androidi mobiilirakendustega (vt [hinnakiri](https://obsidian.md/pricing)).

Käivitad Obsidiani klahvidega `Super + Shift + O`. Et see järgiks sinu Omarchy teemat, vali rakenduses _Appearance > Themes_ alt Omarchy teema.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täielik kontoripakett tekstitöötluse, arvutustabelite, esitluste, joonistusrakenduse ja muuga. See ühildub Microsoft Office'i failidega, nii et see on suurepärane viis nende Wordi dokumentide avamiseks.

Käivitad LibreOffice'i Omarchy menüü kaudu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchy enda esitlusrakendus. Sinu esitlus on üks Markdowni fail, mille pildid ja videod on selle kõrval: kirjuta iga slaid reaalajas eelvaate alla, lohista slaidid järjekorda, seejärel esitle täisekraanil või ekspordi PDF-i ja PowerPointi. See võtab isegi sinu Omarchy teema üle.

![Hype redigeerib slaidi, slaidide pisipildid vasakul ja slaidi Markdown eelvaate all](images/guis-hype.webp)

Käivitad Hype'i Omarchy menüü kaudu (`Super + Space`). Vajuta selles `?`, et näha kõiki kiirklahve.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchy enda viis PDF-ide allkirjastamiseks ja täitmiseks. Pane oma salvestatud allkiri, tekst ja tänane kuupäev lehel kuhu tahes, seejärel salvesta allkirjastatud koopia originaali kõrvale. Kuidas seda teha, vt [PDF-ide täitmine](21-filling-out-pdfs.md).

![Signed, üürileping täidetud kuupäevade ja allkirjaga](images/guis-signed.webp)

Käivitad Signedi Omarchy menüü kaudu (`Super + Space`) või avad sellega PDF-i failihaldurist.

## Pildid, video ja muusika

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchy enda pildivaataja ja meediumipleier: üks aken sinu fotode, videote ja muusika jaoks. Ava foto ja nooleklahvid liiguvad läbi ülejäänud selle kausta, `N` ja `P` teevad seda kõige puhul ning `Ctrl + M` näitab kogu kausta ruudustikuna. See näitab ka HEIC, AVIF ja JPEG XL fotosid ning jätkab kõiges pikemas sealt, kus pooleli jäid.

![Omaview näitab piltide kausta pisipiltide ruudustikuna](images/guis-omaview.webp)

Vajuta `F` täisekraani jaoks, `E` pildi redigeerimiseks rakenduses Omasnap või video kärpimiseks rakenduses Omacut, `Ctrl + P` pildi printimiseks ja `Delete` faili prügikasti teisaldamiseks (`Ctrl + Z` toob selle tagasi). Vajuta selles `?`, et näha kõiki kiirklahve.

Käivitad Omaview' _Media Viewer_ nime all Omarchy menüü kaudu (`Super + Space`) või teed lihtsalt failihalduris pildil, videol või laulul topeltklõpsu.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchy enda videokärpija. Kui sul on vaja ainult klipi algus ja lõpp maha lõigata, võidab see täiemahulise videoredaktori käivitamise.

Käivitad Omacuti Omarchy menüü kaudu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchy enda veebikaamera salvesti. Vali oma kaamera ja mikrofon üks kord, seejärel vajuta salvestamiseks `Space` ning uuesti sama võtte peatamiseks ja jätkamiseks. See salvestab alati sinu kaamera kõrgeima eraldusvõimega, reaalajas mikrofoni mõõdikuga, et saaksid enne alustamist oma tasemeid kontrollida.

Peata võte ja see avaneb kohe sisseehitatud redaktoris. Tee klipil selle poolitamiseks topeltklõps, lohista iga tüki kärpimiseks pidemeid ja eemalda osad, mida sa ei taha. Seejärel salvesta see MP4-na. Sinu algne salvestis säilitatakse, kuni selle ära viskad, nii et saad alati tagasi tulla ja seda teisiti lõigata.

Käivitad Monologue'i Omarchy menüü kaudu (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) on lihtne pilditöötlustööriist, mis sobib suurepäraselt kärpimiseks, suuruse muutmiseks ja muudeks lihtsateks töötlusteks. Ära lihtsalt oota Photoshopi alternatiivi. Aga sellel on ikkagi Magic Wand ja kihid!

Käivitad Pinta Omarchy menüü kaudu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) teeb pilte, videoklippe ja laule sinu enda masinas Omarchy [kohalike mudelitega](32-ai.md#local-models). Kirjelda pilti ja vaata, kuidas see ilmub, seejärel muuda seda, öeldes, mis peaks muutuma.

![Fantasi näitab loodud pilti, varasemad tulemused külgribal](images/guis-fantasi.webp)

Käivitad Fantasi Omarchy menüü kaudu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) mängib lõputult sinu valitud žanris muusikat, mille kohalik muusikamudel sinu enda masinas teeb.

![Flowtunes mängib lo-fi lugu lainekuju ja taasesituse juhtelementidega](images/guis-flowtunes.webp)

Käivitad Flowtunes'i Omarchy menüü kaudu (`Super + Space`).

## Jagamine ja sõnumid

### LocalSend

[LocalSend](https://localsend.org/) laseb sul saata faile teistesse sama võrgu seadmetesse, kus rakendus töötab, nagu Apple'i AirDrop. See on aga platvormiülene, nii et saad faile saata Windowsi, macOS-i, Androidi, iOS-i ja muidugi Linuxiga ning nendest.

Saad avada Share menüü klahvidega `Super + Ctrl + S` või Omarchy menüüs _Trigger > Share_ alt. See annab sulle neli valikut:

- **Clipboard** saadab kõik, mille oled kopeerinud, tekstifailina. Suurepärane lingi või jupi telefonile saamiseks ilma endale e-kirja saatmata.
- **File** avab failivalija, kus saad valida korraga mitu.
- **Folder** saadab terve kataloogi.
- **Receive** avab LocalSendi enda, et teine seade saaks sulle midagi saata.

Sama asi töötab terminalist käsuga `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jäta tee ära ja saad valija.

Saad saata ka otse failihaldurist: tee Filesis mis tahes valikul paremklõps ja jaga seda LocalSendiga.

Omarchy tulemüür on vaikimisi suletud, välja arvatud LocalSendi port, nii et see töötab värskel installil kohe karbist võttes. Vt [turvalisus](49-security.md).

### Signal

[Signal](https://signal.org/) on otsast otsani krüptitud sõnumside pioneer ja suurepärane suhtlusvalik kõigile, kes eelistaksid mitte minna läbi ühe suure tehnoloogiakonglomeraadi.

Käivitad Signali klahvidega `Super + Shift + G`. See ei ole baasinstalli osa, nii et esimesel korral, kui seda vajutad, pakub Omarchy selle sinu eest installida (see on ka Omarchy menüüs _Install > Service_ all).

## Utiliidid ja mängud

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchy enda kalkulaator, mis avaneb hõljuvas aknas.

Käivitad Omacalci klahvidega `Super + Shift + Q` (või kalkulaatori klahviga, kui sinu klaviatuuril see on).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemarakendus, mis suudab taustapildilt värvid eraldada ja need täielikuks, ühtseks teemaks muuta. See on lihtsaim viis [oma teema tegemiseks](43-making-your-own-theme.md).

Käivitad Aetheri Omarchy menüü kaudu (`Super + Space`).

### Game Vibes

Game Vibes, Omarchy menüüs (`Super + Space`), on koht, kus Omarchy väikesed mängud elavad. Igaüks on üks veebileht, mis järgib sinu teemat:

![Game Vibesi käivitaja, valitud Cards ja rohkem mänge paremal](images/guis-game-vibes.webp)

- **Checkmate** on 3D malemäng sõbra või sisseehitatud vastase vastu.
- **Cards** on Klondike pasjanss.
- **Death Wish** on pikslitäpne platvormimäng kümne naelu ja saage täis toaga.
- **Neon Swarm** on arkaaditulistamismäng.

Game Vibes avaneb täisekraanil: `Super + F` teeb sellest akna ja `Super + W` sulgeb selle.

| Klahv | Funktsioon |
| --- | --- |
| Nooled ja `Return` | Vali mäng |
| `Esc` mängu tiitelkuvalt või `Q`, kui see on peatatud | Tule loendisse tagasi |
| `N` loendis | Alusta uut mängu oma [agendiga](32-ai.md) |
| `V` mängul | Ava see agendi vestlusega selle kõrval ja jätka sellega reaalajas töötamist |

Mängud, mille sa agendiga teed, ilmuvad ka siia: vali agentide paneelil _Make something cool > Game_ ja kirjelda ühte või nimeta Game Vibesis juba olev mäng, et sellega edasi töötada. Agent kopeerib selle asukohta `~/Games/vibes`, kus see on sinu muuta, ja avab selle, kui see valmis on. Saad selle koopia ise teha käsuga `omarchy games vibes copy <game>`.

Teise jagatud mäng installitakse nagu teema: vali _Install > Gaming > Game Vibes_ ja kleebi selle giti aadress või käivita `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ võtab ühe jälle välja ja _Update > Game Vibes Games_ toob uued versioonid. Mängud kasutavad three.js koopiat, mis Omarchyga kaasas on, nii et need mängivad ilma ühenduseta.
