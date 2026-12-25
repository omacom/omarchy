# Töölauarakendused

Need on graafilised rakendused, mis on Omarchyga kaasas, nende asjade jaoks, mida sa pigem terminalis ei tee. Enamik käivitub Omarchy menüüst (`Super + Space`, seejärel kirjuta nimi) ja neil, mida sa iga päev kasutad, on oma kiirklahv. Brauseritel on [oma peatükk](18-browsers.md), nagu ka [veebirakendustel](19-web-apps.md) ja [terminalirakendustel](29-tuis.md).

## Failid ja kettad

### Files

Files (Folio) on graafiline failihaldur. `Super + Shift + F` avab selle ja `Super + Shift + Alt + F` avab selle kataloogis, kus su terminal parasjagu asub, mis säästab palju klõpsimist. `Ctrl + L` laseb sul tee sisestada ja mis tahes failil `Space` vajutamine kuvab selle eelvaate täissuuruses, ilma seda avamata.

![Files näitab kausta Pictures veergudes koos valitud pildi eelvaate ja üksikasjadega](images/guis-folio.webp)

Ühenda USB-mälupulk või SD-kaart ja see ühendatakse automaatselt, nii et see ilmub lihtsalt külgribale. Millegi põhjalikuma jaoks — draivi vormindamine, SMART-i seisundi kontrollimine, partitsioonide loomine — käivita Omarchy menüüst (`Super + Space`) _Disks_. SMART on draivi enda seisundiraport.

Krüptitud draiv küsib ühendamisel oma parooli. Et üks avaneks iseenesest:

1. Lisa sellele võtmefail käsuga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Leia krüptitud partitsiooni UUID käsuga `lsblk -dno UUID /dev/sdX1`.
3. Pane võtmefail asukohta `~/.config/omarchy/drive-keys/<UUID>`, nii et see oleks loetav ainult sulle (`chmod 600`).

Kui see võtmefail puudub või see lükatakse tagasi, küsitakse sinult tavapäraselt parooli.

Topeltklõps järgib mõistlikke vaikevalikuid: pildid, videod ja muusika avanevad rakenduses Omaview, PDF-id rakenduses Document Viewer, Markdown rakenduses Omawrite ja lihttekst sinu redaktoris, Plain, kui sa ei vali jaotises _Setup > Defaults > Editor_ mõnda muud.

#### Teised arvutid, võrgukettad ja telefonid

Sinu [Tailscale](36-networking.md#tailscale) võrgus olevad masinad ilmuvad Filesi külgribale iseenesest ja avanevad SFTP kaudu. See on kõige lihtsam viis oma arvutiteni jõudmiseks.

Windowsi jagatud kaust või NAS nõuab kõigepealt ühte käsku terminalis. Omarchyga on kaasas kõik nende ühendamiseks vajalik, aga Filesil selle jaoks nuppu pole:

```
gio mount smb://nas.local/photos
```

See küsib kasutajanime ja parooli, kui jagatud kaust neid nõuab. Seejärel ilmub jagatud kaust kaustana asukohas `/run/user/$UID/gvfs/`, mille saad Filesis avada, kui vajutad `Ctrl + L` ja sisestad selle tee, ning kinnitada klahviga `Ctrl + P`, et see oleks järgmine kord ühe klõpsu kaugusel. NFS töötab samamoodi aadressiga `nfs://server/path`. Käsk `gio mount -u smb://nas.local/photos` ühendab selle lahti.

Androidi telefon töötab USB-kaabli kaudu samamoodi. Määra telefonis valikuks _File transfer_, kui see küsib, milleks kaabel on, seejärel käivita selle aadressi nägemiseks käsk `gio mount -li` (see algab prefiksiga `mtp://`), ühenda see käsuga `gio mount` ja selle salvestusruum ilmub samasse kausta.

iPhone'e kaabli kaudu ei toetata. Kasuta selle asemel rakendust [LocalSend](#localsend), mis töötab iga telefoniga samas Wi-Fi võrgus ega vaja üldse mingit kaablit.

#### Faili avamine teises rakenduses

Ühe faili avamiseks millegi muu kui vaikerakendusega tee sellel Filesis paremklõps (või vajuta `Alt + Enter`) ja vali selle avamine teise rakendusega.

Sinu brauser, terminal ja redaktor valitakse Omarchy menüüs jaotises _Setup > Defaults_ ja iga rakendus järgib seda valikut.

Mis tahes muud tüüpi faili puhul muudad vaikerakendust terminalist. Oletame, et soovid, et PDF-id avaneksid Document Vieweri asemel Chrome'is:

1. Küsi, mis tüüpi failiga on tegu: `xdg-mime query filetype ~/Documents/report.pdf` vastab `application/pdf`.
2. Leia rakenduse nimi: `ls /usr/share/applications ~/.local/share/applications` loetleb iga rakenduse `.desktop` failina ja Chrome'i oma on `google-chrome.desktop`.
3. Pane need kaks kokku: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näitab, mis on praegu määratud.

### Disktree

Kui draiv täis saab ja sul pole aimugi, mis seda sööb, käivita Omarchy menüüst (`Super + Space`) rakendus [Disktree](https://github.com/tobi/disktree). See näitab sinu kodukataloogi graafilist puukaarti. Suuremad plokid võtavad rohkem ruumi; liigu kataloogidesse klaviatuuri või hiirega, märgi, mis peab minema, ja vaata oma valikud enne millegi eemaldamist üle. Kogu ketta skannimiseks käivita käsk `disktree --disk`.

## Kirjutamine ja kontor

### Plain

[Plain](https://github.com/omacom/plain) on Omarchy enda ülilihtne tekstiredaktor konfiguratsioonifailide jaoks, tavaliste klahvidega nagu `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. See on uutel installidel vaikeredaktor, nii et see avab konfiguratsiooni- ja tekstifailid, kui sa ei vali jaotises _Setup > Defaults > Editor_ mõnda muud.

![Plain redigeerib Lua konfiguratsioonifaili, külgribal on failide loend](images/guis-plain.webp)

Plaini käivitad klahviga `Super + Shift + N` või Omarchy menüü (`Super + Space`) kaudu nime all _Text Editor_.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchy enda ülilihtne Markdowni kirjutamisrakendus. Ei mingeid hoidlaid, ei mingeid pistikprogramme, ainult sina ja sõnad.

Omawrite'i käivitad klahviga `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on tasuta ja väga laiendatav märkmete tegemise rakendus, mis kasutab salvestamiseks lihtsaid Markdowni faile.

Obsidian on tasuta kõigeks otstarbeks, sealhulgas isiklikuks, äriliseks ja mittetulunduslikuks kasutamiseks. See pakub ka [tasulist lisandmoodulit sünkroonimiseks](https://obsidian.md/sync) iOS-i ja Androidi mobiilirakendustega (vt [hinnakiri](https://obsidian.md/pricing)).

Obsidiani käivitad klahviga `Super + Shift + O`. Et see järgiks sinu Omarchy teemat, vali rakenduses jaotises _Appearance > Themes_ Omarchy teema.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on terviklik kontoripakett tekstitöötluse, arvutustabelite, esitluste, joonistusrakenduse ja muuga. See ühildub Microsoft Office'i failidega, nii et see on suurepärane võimalus nende Wordi dokumentide avamiseks.

LibreOffice'i käivitad Omarchy menüü (`Super + Space`) kaudu.

### Hype

[Hype](https://github.com/omacom/hype) on Omarchy enda esitlusrakendus. Sinu esitlus on üks Markdowni fail, mille pildid ja videod on selle kõrval: kirjuta iga slaid reaalajas eelvaate alla, lohista slaidid õigesse järjekorda, seejärel esitle täisekraanil või ekspordi PDF-i ja PowerPointi. See võtab isegi sinu Omarchy teema üle.

![Hype redigeerib slaidi, vasakul on slaidide pisipildid ja eelvaate all slaidi Markdown](images/guis-hype.webp)

Hype'i käivitad Omarchy menüü (`Super + Space`) kaudu. Kõigi kiirklahvide nägemiseks vajuta selle sees klahvi `?`.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchy enda viis PDF-ide allkirjastamiseks ja täitmiseks. Aseta oma salvestatud allkiri, tekst ja tänane kuupäev lehel suvalisse kohta, seejärel salvesta allkirjastatud koopia originaali kõrvale. Kuidas seda teha, vaata jaotisest [PDF-ide täitmine](21-filling-out-pdfs.md).

![Signed, kus üürileping on täidetud kuupäevade ja allkirjaga](images/guis-signed.webp)

Signedi käivitad Omarchy menüü (`Super + Space`) kaudu või avad sellega failihaldurist PDF-i.

## Pildid, video ja muusika

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchy enda pildivaatur ja meediumipleier: üks aken sinu fotode, videote ja muusika jaoks. Ava foto ja nooleklahvid liiguvad läbi selle kausta ülejäänud sisu, `N` ja `P` teevad seda kõige puhul ning `Ctrl + M` näitab kogu kausta ruudustikuna. See näitab ka HEIC-, AVIF- ja JPEG XL fotosid ning jätkab kõiges pikemas sealt, kus pooleli jäid.

![Omaview näitab piltide kausta pisipiltide ruudustikuna](images/guis-omaview.webp)

Vajuta täisekraani jaoks `F`, pildi redigeerimiseks rakenduses Omasnap või video kärpimiseks rakenduses Omacut `E`, pildi printimiseks `Ctrl + P` ja faili prügikasti teisaldamiseks `Delete` (`Ctrl + Z` toob selle tagasi). Kõigi kiirklahvide nägemiseks vajuta selle sees klahvi `?`.

Omaview käivitad Omarchy menüü (`Super + Space`) kaudu nime all _Media Viewer_ või teed failihalduris lihtsalt topeltklõpsu pildil, videol või laulul.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchy enda videokärpija. Kui sul on vaja ainult klipi algus ja lõpp maha lõigata, on see parem kui täismahus videoredaktori käivitamine.

Omacuti käivitad Omarchy menüü (`Super + Space`) kaudu.

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchy enda veebikaamera salvesti. Vali oma kaamera ja mikrofon üks kord, seejärel vajuta salvestamiseks `Space` ja sama võtte peatamiseks ja jätkamiseks uuesti. See salvestab alati sinu kaamera kõrgeima eraldusvõimega, reaalajas mikrofoni tasemenäidikuga, et saaksid enne alustamist oma tasemeid kontrollida.

Peata võte ja see avaneb kohe sisseehitatud redaktoris. Tee klipil selle poolitamiseks topeltklõps, lohista iga osa kärpimiseks käepidemeid ja eemalda osad, mida sa ei taha. Seejärel salvesta see MP4-na. Sinu algne salvestus säilitatakse seni, kuni sa selle ära viskad, nii et saad alati tagasi tulla ja seda teisiti lõigata.

Monologue'i käivitad Omarchy menüü (`Super + Space`) kaudu.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) teeb sinu enda masinas Omarchy [kohalike mudelitega](32-ai.md#local-models) pilte, videoklippe ja laule. Kirjelda pilti ja vaata, kuidas see ilmub, seejärel muuda seda, öeldes, mis peaks muutuma.

![Fantasi näitab genereeritud pilti, varasemad tulemused on küljel allpool](images/guis-fantasi.webp)

Fantasi käivitad Omarchy menüü (`Super + Space`) kaudu.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) mängib lõputult sinu valitud žanris muusikat, mille kohalik muusikamudel sinu enda masinas teeb.

![Flowtunes mängib lo-fi pala lainekuju ja taasesituse juhtnuppudega](images/guis-flowtunes.webp)

Flowtunes'i käivitad Omarchy menüü (`Super + Space`) kaudu.

## Jagamine ja sõnumid

### LocalSend

[LocalSend](https://localsend.org/) laseb sul saata faile teistesse samas võrgus olevatesse seadmetesse, kus rakendus töötab, nagu Apple'i AirDrop. See on aga platvormiülene, nii et saad faile saata Windowsi, macOS-i, Androidi, iOS-i ja muidugi Linuxiga ning neist kõigist vastu võtta.

Jagamise menüü saad avada klahviga `Super + Ctrl + S` või Omarchy menüüs jaotises _Trigger > Share_. See annab sulle neli valikut:

- **Clipboard** saadab kõik, mille oled kopeerinud, tekstifailina. Suurepärane lingi või koodijupi telefoni saamiseks, ilma et peaksid endale e-kirja saatma.
- **File** avab failivalija, kus saad korraga mitu valida.
- **Folder** saadab terve kataloogi.
- **Receive** avab LocalSendi enda, et teine seade saaks sulle midagi saata.

Sama asi töötab terminalist käskudega `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jäta tee ära ja saad failivalija.

Saata saad ka otse failihaldurist: tee Filesis mis tahes valikul paremklõps ja jaga seda LocalSendiga.

Omarchy tulemüür on vaikimisi suletud, välja arvatud LocalSendi port, nii et see töötab värskel installil kohe karbist võttes. Vaata [turvalisus](49-security.md).

### Signal

[Signal](https://signal.org/) on otsast lõpuni krüptitud sõnumside teerajaja ja suurepärane suhtlusvõimalus kõigile, kes eelistaksid mitte minna läbi ühe suure tehnoloogiakonglomeraadi.

Signali käivitad klahviga `Super + Shift + G`. See ei kuulu baasinstalli hulka, nii et esimesel korral, kui seda vajutad, pakub Omarchy selle sinu eest installimist (see on ka Omarchy menüüs jaotises _Install > Service_). 

## Utiliidid ja mängud

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchy enda kalkulaator, mis avaneb hõljuvas aknas.

Omacalci käivitad klahviga `Super + Shift + Q` (või kalkulaatori klahviga, kui sinu klaviatuuril selline on).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemarakendus, mis suudab taustapildilt värvid eraldada ja neist tervikliku, ühtse teema teha. See on kõige lihtsam viis [oma teema tegemiseks](43-making-your-own-theme.md).

Aetheri käivitad Omarchy menüü (`Super + Space`) kaudu.

### Game Vibes

Game Vibes Omarchy menüüs (`Super + Space`) on koht, kus Omarchy väikesed mängud elavad. Igaüks neist on üks veebileht, mis järgib sinu teemat:

![Game Vibesi käivitaja, kus Cards on valitud ja paremal on veel mänge](images/guis-game-vibes.webp)

- **Checkmate** on 3D malemäng sõbra või sisseehitatud vastase vastu.
- **Cards** on Klondike pasjanss.
- **Death Wish** on pikslitäpne platvormimäng kümne toaga, mis on täis ogasid ja saage.
- **Neon Swarm** on arkaadtulistamismäng.

Game Vibes avaneb täisekraanil: `Super + F` teeb sellest akna ja `Super + W` sulgeb selle.

| Klahv | Funktsioon |
| --- | --- |
| Nooled ja `Return` | Vali mäng |
| `Esc` mängu tiitelkuvalt või `Q`, kui see on peatatud | Tule loendisse tagasi |
| `N` loendis | Alusta uut mängu oma [agendiga](32-ai.md) |
| `T` loendis | Vaheta käivitaja teemat: Cracktro, Synthwave, Arcade või Terminal |
| `V` mängul | Ava see agendi vestlusega selle kõrval ja jätka sellega reaalajas töötamist |

Mängud, mille sa agendiga teed, ilmuvad ka siia: vali agentide paneelil _Make something cool > Game_ ja kirjelda ühte või nimeta Game Vibesis juba olev mäng, et sellega edasi töötada. Agent kopeerib selle kausta `~/Games/vibes`, kus see on sinu oma muuta, ja avab selle, kui see valmis on. Selle koopia saad ise teha käsuga `omarchy games vibes copy <game>`.

Mäng, mida keegi teine jagab, installitakse nagu teema: vali _Install > Gaming > Game Vibes_ ja kleebi selle giti aadress või käivita käsk `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eemaldab selle jälle ja _Update > Game Vibes Games_ toob uued versioonid. Mängud kasutavad three.js-i koopiat, mis on Omarchyga kaasas, nii et need mängivad ilma ühenduseta.
