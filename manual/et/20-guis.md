# Töölauarakendused

Need on Omarchyga kaasas olevad graafilised rakendused asjade jaoks, mida sa terminalis teha ei taha. Enamik käivitub Omarchy menüüst (`Super + Space`, seejärel tipi nimi) ja neil, mida iga päev kasutad, on oma kiirklahv. Brauseritel on [oma peatükk](18-browsers.md), nagu ka [veebirakendustel](19-web-apps.md) ja [terminalirakendustel](29-tuis.md).

## Failid ja kettad

### Files

Files (Folio) on graafiline failihaldur. `Super + Shift + F` avab selle ja `Super + Shift + Alt + F` avab selle kataloogis, kus su terminal parasjagu asub, mis säästab palju klõpsimist. `Ctrl + L` laseb sul tee sisse tipida ja `Space` vajutamine mis tahes failil näitab seda täissuuruses eelvaates ilma avamata.

![Files, mis näitab kausta Pictures veergudes koos valitud pildi eelvaate ja üksikasjadega](images/guis-folio.webp)

Ühenda USB-mälupulk või SD-kaart ja see ühendatakse automaatselt, nii et see ilmub lihtsalt külgribale. Millegi põhjalikuma jaoks — ketta vormindamine, SMART tervise kontrollimine, partitsioonide loomine — käivita Omarchy menüüst (`Super + Space`) _Disks_. SMART on ketta enda tervisearuanne.

Krüptitud ketas küsib ühendamisel oma parooli. Et üks neist avaneks iseenesest:

1. Lisa sellele võtmefail käsuga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Leia krüptitud partitsiooni UUID käsuga `lsblk -dno UUID /dev/sdX1`.
3. Pane võtmefail asukohta `~/.config/omarchy/drive-keys/<UUID>`, loetavaks ainult sulle (`chmod 600`).

Kui see võtmefail puudub või lükatakse tagasi, küsitakse sinult nagu tavaliselt parooli.

Topeltklõps järgib mõistlikke vaikevalikuid: pildid, videod ja muusika avanevad Omaviews, PDF-id Document Vieweris, Markdown Omawrites ja lihttekst sinu redaktoris — Plain, kui sa ei vali _Setup > Defaults > Editor_ alt teist.

#### Teised arvutid, võrgukettad ja telefonid

Sinu [Tailscale](36-networking.md#tailscale) võrgus olevad masinad ilmuvad Filesi külgribale iseenesest ja avanevad SFTP kaudu. See on kõige lihtsam viis oma arvutiteni jõudmiseks.

Windowsi jagatud kaust või NAS vajab kõigepealt ühte käsku terminalis. Omarchyga on kaasas kõik nende ühendamiseks vajalik, aga Filesil selleks nuppu pole:

```
gio mount smb://nas.local/photos
```

Kui jagatud kaust neid tahab, küsib see kasutajanime ja parooli. Jagatud kaust ilmub seejärel kaustana asukohas `/run/user/$UID/gvfs/`, mille saad Filesis avada, vajutades `Ctrl + L` ja tipides selle tee, ning kinnitada `Ctrl + P` abil, et järgmine kord oleks see ühe klõpsu kaugusel. NFS töötab samamoodi kujul `nfs://server/path`. `gio mount -u smb://nas.local/photos` ühendab selle lahti.

Androidi telefon töötab samamoodi USB-kaabli kaudu. Määra telefonis _File transfer_, kui see küsib, milleks kaabel on, seejärel käivita `gio mount -li`, et näha selle aadressi (see algab kujul `mtp://`), ühenda see käsuga `gio mount` ja selle salvestusruum ilmub samasse kausta.

iPhone'e kaabli kaudu ei toetata. Kasuta selle asemel [LocalSendi](#localsend), mis töötab iga telefoniga samas Wi-Fi võrgus ja ei vaja üldse kaablit.

#### Faili avamine teises rakenduses

Ühe faili avamiseks millegi muuga kui vaikevalikuga tee sellel Filesis paremklõps (või vajuta `Alt + Enter`) ja vali avamine teise rakendusega.

Sinu brauser, terminal ja redaktor valitakse Omarchy menüüs _Setup > Defaults_ alt ja iga rakendus järgib seda valikut.

Mis tahes muud tüüpi faili puhul muudad vaikevalikut terminalist. Oletame, et tahad, et PDF-id avaneksid Document Vieweri asemel Chromes:

1. Küsi, mis tüüpi fail see on: `xdg-mime query filetype ~/Documents/report.pdf` vastab `application/pdf`.
2. Leia rakenduse nimi: `ls /usr/share/applications ~/.local/share/applications` loetleb iga rakenduse `.desktop` failina ja Chrome'i oma on `google-chrome.desktop`.
3. Pane need kaks kokku: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näitab, mis praegu määratud on.

### Disktree

Kui ketas saab täis ja sul pole õrna aimugi, mis seda sööb, käivita Omarchy menüüst (`Super + Space`) [Disktree](https://github.com/tobi/disktree). See näitab sinu kodukataloogi graafilist puukaarti. Suuremad plokid võtavad rohkem ruumi; liigu kataloogidesse klaviatuuri või hiirega, märgi, mis peab minema, ja vaata oma valikud enne millegi eemaldamist üle. Käivita `disktree --disk`, et skannida kogu ketast.

## Kirjutamine ja kontor

### Plain

[Plain](https://github.com/omacom/plain) on Omarchy enda ülilihtne tekstiredaktor konfiguratsioonifailide jaoks, tavaliste klahvidega nagu `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. See on uutel installidel vaikimisi redaktor, nii et see avab konfiguratsiooni- ja tekstifaile, kui sa ei vali _Setup > Defaults > Editor_ alt teist.

![Plain redigeerimas Lua konfiguratsioonifaili, külgribal faililoend](images/guis-plain.webp)

Plaini käivitad klahvidega `Super + Shift + N` või _Text Editor_ nime all Omarchy menüü kaudu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchy enda ülilihtne Markdowni kirjutamisrakendus. Ei mingeid varahoidlaid, ei mingeid pluginaid, ainult sina ja sõnad.

Omawrite'i käivitad klahvidega `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on tasuta ja väga laiendatav märkmete tegemise rakendus, mis kasutab salvestamiseks lihtsaid Markdowni faile.

Obsidian on tasuta kõigil eesmärkidel, sealhulgas isiklikuks, äriliseks ja mittetulunduslikuks kasutamiseks. See pakub ka [ärilist lisandmoodulit sünkroonimiseks](https://obsidian.md/sync) iOS-i ja Androidi mobiilirakendustega (vt [hinnakirja](https://obsidian.md/pricing)).

Obsidiani käivitad klahvidega `Super + Shift + O`. Et see järgiks sinu Omarchy teemat, vali rakenduses _Appearance > Themes_ kaudu Omarchy teema.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täielik kontoripakett tekstitöötluse, arvutustabelite, esitluste, joonistusrakenduse ja muuga. See ühildub Microsoft Office'i failidega, nii et see on suurepärane viis nende Wordi dokumentide avamiseks.

LibreOffice'i käivitad Omarchy menüü kaudu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchy enda esitlusrakendus. Sinu esitlus on üks Markdowni fail, mille kõrval on selle pildid ja videod: kirjuta iga slaid reaalajas eelvaate alla, lohista slaidid järjekorda, seejärel esitle täisekraanil või ekspordi PDF-i ja PowerPointi. See võtab üles isegi sinu Omarchy teema.

![Hype redigeerimas slaidi, slaidi pisipildid vasakul ja slaidi Markdown eelvaate all](images/guis-hype.webp)

Hype'i käivitad Omarchy menüü kaudu (`Super + Space`). Vajuta selle sees `?`, et näha kõiki kiirklahve.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchy enda viis PDF-ide allkirjastamiseks ja täitmiseks. Pane oma salvestatud allkiri, tekst ja tänane kuupäev lehel suvalisse kohta, seejärel salvesta allkirjastatud koopia originaali kõrvale. Kuidas seda teha, vaata jaotisest [Filling out PDFs](21-filling-out-pdfs.md).

![Signed, kus üürileping on täidetud kuupäevade ja allkirjaga](images/guis-signed.webp)

Signedi käivitad Omarchy menüü kaudu (`Super + Space`) või avad sellega failihaldurist PDF-i.

## Pildid, video ja muusika

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchy enda pildivaatur ja meediumipleier: üks aken sinu fotode, videote ja muusika jaoks. Ava foto ja nooleklahvid liiguvad läbi ülejäänud kausta, `N` ja `P` teevad seda kõige puhul ning `Ctrl + M` näitab kogu kausta ruudustikuna. See näitab ka HEIC, AVIF ja JPEG XL fotosid ning jätkab kõike pikka sealt, kus pooleli jäid.

![Omaview näitamas piltide kausta pisipiltide ruudustikuna](images/guis-omaview.webp)

Vajuta `F` täisekraani jaoks, `E` pildi redigeerimiseks Omasnapis või video kärpimiseks Omacutis, `Ctrl + P` pildi printimiseks ja `Delete` faili prügikasti teisaldamiseks (`Ctrl + Z` toob selle tagasi). Vajuta selle sees `?`, et näha kõiki kiirklahve.

Omaview käivitad _Media Viewer_ nime all Omarchy menüü kaudu (`Super + Space`) või tee lihtsalt failihalduris pildil, videol või laulul topeltklõps.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchy enda videokärpija. Kui sul on vaja ainult klipi algus ja lõpp ära lõigata, võidab see täiemahulise videoredaktori käivitamise.

Omacuti käivitad Omarchy menüü kaudu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchy enda veebikaamera salvesti. Vali oma kaamera ja mikrofon üks kord, seejärel vajuta salvestamiseks `Space` ning sama võtte peatamiseks ja jätkamiseks vajuta uuesti. See salvestab alati sinu kaamera kõrgeima eraldusvõimega, reaalajas mikrofoni mõõdikuga, et saaksid enne alustamist oma tasemeid kontrollida.

Peata võte ja see avaneb kohe sisseehitatud redaktoris. Tee klipil selle poolitamiseks topeltklõps, lohista iga osa kärpimiseks käepidemeid ja eemalda osad, mida sa ei taha. Seejärel salvesta see MP4-na. Sinu algne salvestus säilitatakse, kuni sa selle ära viskad, nii et saad alati tagasi tulla ja seda teisiti lõigata.

Monologue'i käivitad Omarchy menüü kaudu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) teeb sinu enda masinas Omarchy [kohalike mudelitega](32-ai.md#local-models) pilte, videoklippe ja laule. Kirjelda pilti ja vaata, kuidas see ilmub, seejärel muuda seda, öeldes, mis muutuma peaks.

![Fantasi näitamas genereeritud pilti, varasemad tulemused küljel allpool](images/guis-fantasi.webp)

Fantasi käivitad Omarchy menüü kaudu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) mängib sinu valitud žanris lõputut muusikat, mille on sinu enda masinas teinud kohalik muusikamudel.

![Flowtunes mängimas lo-fi lugu lainekuju ja taasesituse juhtnuppudega](images/guis-flowtunes.webp)

Flowtunesi käivitad Omarchy menüü kaudu (`Super + Space`).

## Jagamine ja sõnumid

### LocalSend

[LocalSend](https://localsend.org/) laseb sul saata faile teistele samas võrgus rakendust kasutavatele seadmetele, nagu Apple'i AirDrop. See on aga platvormiülene, nii et saad faile saata Windowsi, macOS-i, Androidi, iOS-i ja muidugi Linuxi vahel ning nendesse.

Jagamise menüü saad avada klahvidega `Super + Ctrl + S` või Omarchy menüüs _Trigger > Share_ alt. See annab sulle neli valikut:

- **Clipboard** saadab kõik, mida oled kopeerinud, tekstifailina. Suurepärane lingi või koodijupi telefonile saamiseks ilma endale meili saatmata.
- **File** avab failivalija, kus saad valida mitu korraga.
- **Folder** saadab terve kataloogi.
- **Receive** avab LocalSendi enda, et teine seade saaks sulle midagi saata.

Sama asi töötab terminalist käskudega `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jäta tee ära ja saad valija.

Saata saad ka otse failihaldurist: tee Filesis mis tahes valikul paremklõps ja jaga seda LocalSendiga.

Omarchy tulemüür on vaikimisi suletud, välja arvatud LocalSendi port, nii et see töötab värskel installil kohe karbist võttes. Vt [turvalisust](49-security.md).

### Signal

[Signal](https://signal.org/) on otsast otsani krüptitud sõnumside teerajaja ja suurepärane suhtlusvalik kõigile, kes eelistavad mitte minna läbi ühe suure tehnoloogiakonglomeraadi.

Signali käivitad klahvidega `Super + Shift + G`. See pole baasinstalli osa, nii et esimesel korral, kui seda vajutad, pakub Omarchy selle sinu eest installimist (see on ka Omarchy menüüs _Install > Service_ all).

## Utiliidid ja mängud

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchy enda kalkulaator, mis avaneb hõljuvas aknas.

Omacalci käivitad klahvidega `Super + Shift + Q` (või kalkulaatoriklahviga, kui sinu klaviatuuril selline on).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemarakendus, mis suudab taustapildist värve välja võtta ja muuta need terviklikuks, ühtseks teemaks. See on kõige lihtsam viis [oma teema tegemiseks](43-making-your-own-theme.md).

Aetheri käivitad Omarchy menüü kaudu (`Super + Space`).

### Game Vibes

Game Vibes Omarchy menüüs (`Super + Space`) on koht, kus Omarchy väikesed mängud elavad. Igaüks on üks veebileht, mis järgib sinu teemat:

![Game Vibesi käivitaja, kus Cards on valitud ja paremal on veel mänge](images/guis-game-vibes.webp)

- **Checkmate** on 3D malemäng sõbra või sisseehitatud vastase vastu.
- **Cards** on Klondike pasjanss.
- **Death Wish** on pikslitäpne platvormmäng kümne toa, ogade ja saagidega.
- **Neon Swarm** on arkaadtulistamismäng.

Game Vibes avaneb täisekraanil: `Super + F` teeb sellest akna ja `Super + W` sulgeb selle.

| Klahv | Funktsioon |
| --- | --- |
| Nooled ja `Return` | Vali mäng |
| `Esc` mängu tiitelkuvalt või `Q`, kui see on pausil | Tule loendisse tagasi |
| `N` loendis | Alusta uut mängu oma [agendiga](32-ai.md) |
| `T` loendis | Vaheta käivitaja teemat: Cracktro, Synthwave, Arcade või Terminal |
| `V` mängul | Ava see agendivestlusega selle kõrval ja jätka sellega reaalajas töötamist |

Ka mängud, mida sa agendiga teed, ilmuvad siia: vali agentide paneelil _Vibe Studios > Game_ ja kirjelda ühte või nimeta Game Vibesis juba olev mäng, et sellega edasi töötada. Agent kopeerib selle asukohta `~/Games/vibes`, kus see on sinu oma muuta, ja avab selle, kui valmis on. Selle koopia saad ise teha käsuga `omarchy games vibes copy <game>`.

Mängu, mida keegi teine jagab, installitakse nagu teemat: vali _Install > Gaming > Game Vibes_ ja kleebi selle giti aadress või käivita `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ võtab ühe jälle välja ja _Update > Game Vibes Games_ toob uued versioonid. Mängud kasutavad Omarchyga kaasas olevat three.js koopiat, nii et need mängivad ilma ühenduseta.
