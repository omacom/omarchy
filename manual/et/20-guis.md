# Töölauarakendused

Need on graafilised rakendused, mis tulevad koos Omarchyga, asjade jaoks, mida sa pigem terminalis ei teeks. Enamik käivitub Omarchy menüüst (`Super + Space`, seejärel sisesta nimi) ja neil, mida iga päev kasutad, on oma kiirklahv. Brauseritel on [oma peatükk](18-browsers.md), nagu ka [veebirakendustel](19-web-apps.md) ja [terminalirakendustel](29-tuis.md).

## Failid ja kettad

### Files

Files (Folio) on graafiline failihaldur. `Super + Shift + F` avab selle ja `Super + Shift + Alt + F` avab selle kataloogis, kus su terminal parasjagu asub, mis säästab palju klõpsamist. `Ctrl + L` laseb sul tee sisestada ja mis tahes failil `Space` vajutamine näitab seda täissuuruses eelvaates ilma seda avamata.

![Files näitamas kausta Pictures veergudes koos valitud pildi eelvaate ja üksikasjadega](images/guis-folio.webp)

Ühenda USB-mälupulk või SD-kaart ja see haagitakse automaatselt, nii et see ilmub lihtsalt külgribale. Millegi põhjalikuma jaoks — draivi vormindamine, SMART-i seisundi kontrollimine, partitsioonide loomine — käivita Omarchy menüüst (`Super + Space`) rakendus _Disks_. SMART on draivi enda tervisearuanne.

Krüptitud draiv küsib ühendamisel oma parooli. Et üks avaneks iseenesest:

1. Lisa sellele võtmefail käsuga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Leia krüptitud partitsiooni UUID käsuga `lsblk -dno UUID /dev/sdX1`.
3. Pane võtmefail asukohta `~/.config/omarchy/drive-keys/<UUID>`, loetavaks ainult sulle (`chmod 600`).

Kui see võtmefail puudub või see tagasi lükatakse, küsitakse sinult parooli nagu tavaliselt.

Topeltklõps järgib mõistlikke vaikeseadeid: pildid, videod ja muusika avanevad rakenduses Omaview, PDF-id rakenduses Document Viewer, Markdown rakenduses Omawrite ja lihttekst sinu redaktoris, Plain, kui sa ei vali teist valiku _Setup > Defaults > Editor_ alt.

#### Teised arvutid, võrgukettad ja telefonid

Sinu [Tailscale](36-networking.md#tailscale) võrgus olevad masinad ilmuvad Filesi külgribale iseenesest ja avanevad SFTP kaudu. See on lihtsaim viis oma arvutiteni jõudmiseks.

Windowsi jagatud kaust või NAS nõuab kõigepealt ühte käsku terminalis. Omarchyga on kaasas kõik, mis nende haakimiseks vajalik, aga Filesil pole selle jaoks nuppu:

```
gio mount smb://nas.local/photos
```

See küsib kasutajanime ja parooli, kui jagatud kaust neid nõuab. Jagatud kaust ilmub seejärel kaustana asukohas `/run/user/$UID/gvfs/`, mille saad Filesis avada, vajutades `Ctrl + L` ja sisestades selle tee, ning kinnitada klahvidega `Ctrl + P`, et see oleks järgmine kord ühe klõpsu kaugusel. NFS töötab samamoodi kujul `nfs://server/path`. `gio mount -u smb://nas.local/photos` ühendab selle lahti.

Androidi telefon töötab samamoodi USB-kaabli kaudu. Määra telefonis _File transfer_, kui see küsib, milleks kaabel on, seejärel käivita `gio mount -li`, et näha selle aadressi (see algab prefiksiga `mtp://`), haagi see käsuga `gio mount` ja selle salvestusruum ilmub samasse kausta.

iPhone'e kaabli kaudu ei toetata. Kasuta selle asemel [LocalSendi](#localsend), mis töötab iga telefoniga samas Wi-Fi võrgus ega vaja üldse kaablit.

#### Faili avamine teises rakenduses

Et avada üks fail millegi muuga kui vaikeseadega, tee sellel Filesis paremklõps (või vajuta `Alt + Enter`) ja vali, et avad selle teise rakendusega.

Sinu brauser, terminal ja redaktor valitakse Omarchy menüüs valiku _Setup > Defaults_ alt ja iga rakendus järgib seda valikut.

Mis tahes muud tüüpi faili puhul muudad vaikeseadet terminalist. Oletame, et tahad, et PDF-id avaneksid Document Vieweri asemel Chrome'is:

1. Küsi, mis tüüpi fail see on: `xdg-mime query filetype ~/Documents/report.pdf` vastab `application/pdf`.
2. Leia rakenduse nimi: `ls /usr/share/applications ~/.local/share/applications` loetleb iga rakenduse `.desktop`-failina ja Chrome'i oma on `google-chrome.desktop`.
3. Pane need kaks kokku: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näitab, mis on praegu määratud.

### Disktree

Kui draiv täitub ja sul pole õrna aimugi, mis seda sööb, käivita Omarchy menüüst (`Super + Space`) [Disktree](https://github.com/tobi/disktree). See näitab sinu kodukataloogi graafilist puukaarti. Suuremad plokid võtavad rohkem ruumi; liigu kataloogides klaviatuuri või hiirega, märgi, mis peaks minema, ja vaata oma valikud enne millegi eemaldamist üle. Käivita `disktree --disk`, et skannida kogu ketas.

## Kirjutamine ja kontor

### Plain

[Plain](https://github.com/omacom/plain) on Omarchy enda ülilihtne tekstiredaktor konfiguratsioonifailide jaoks, tavaliste klahvidega nagu `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. See on uutel installidel vaikimisi redaktor, nii et see avab konfiguratsiooni- ja tekstifailid, kui sa ei vali teist valiku _Setup > Defaults > Editor_ alt.

![Plain redigeerimas Lua konfiguratsioonifaili koos faililoendiga külgribal](images/guis-plain.webp)

Käivitad Plaini klahvidega `Super + Shift + N` või kui _Text Editor_ Omarchy menüü kaudu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchy enda ülilihtne Markdowni kirjutamisrakendus. Ei mingeid hoidlaid, ei mingeid pluginaid, ainult sina ja sõnad.

Käivitad Omawrite'i klahvidega `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on tasuta ja väga laiendatav märkmete tegemise rakendus, mis kasutab salvestuseks lihtsaid Markdowni faile.

Obsidian on tasuta kõigeks otstarbeks, sealhulgas isiklikuks, äriliseks ja mittetulunduslikuks kasutuseks. See pakub ka [ärilist lisateenust sünkroonimiseks](https://obsidian.md/sync) iOS-i ja Androidi mobiilirakendustega (vt [hinnakirja](https://obsidian.md/pricing)).

Käivitad Obsidiani klahvidega `Super + Shift + O`. Et see järgiks sinu Omarchy teemat, vali rakenduses valiku _Appearance > Themes_ alt Omarchy teema.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täielik kontoripakett koos tekstitöötluse, arvutustabelite, esitluste, joonistusrakenduse ja muuga. See ühildub Microsoft Office'i failidega, nii et see on suurepärane viis nende Wordi dokumentide avamiseks.

Käivitad LibreOffice'i Omarchy menüü kaudu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchy enda esitlusrakendus. Sinu esitlus on üksik Markdowni fail, mille pildid ja videod on selle kõrval: kirjuta iga slaid reaalajas eelvaate alla, lohista slaidid järjekorda, seejärel esitle täisekraanil või ekspordi PDF-i ja PowerPointi. See võtab isegi sinu Omarchy teema üles.

![Hype redigeerimas slaidi, slaidi pisipildid vasakul ja slaidi Markdown eelvaate all](images/guis-hype.webp)

Käivitad Hype'i Omarchy menüü kaudu (`Super + Space`). Vajuta selle sees `?`, et näha kõiki kiirklahve.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchy enda viis PDF-ide allkirjastamiseks ja täitmiseks. Pane oma salvestatud allkiri, tekst ja tänane kuupäev lehel suvalisse kohta, seejärel salvesta allkirjastatud koopia originaali kõrvale. Vt [PDF-ide täitmine](21-filling-out-pdfs.md), kuidas seda teha.

![Signed koos üürilepinguga, mis on täidetud kuupäevade ja allkirjaga](images/guis-signed.webp)

Käivitad Signedi Omarchy menüü kaudu (`Super + Space`) või avad sellega PDF-i failihaldurist.

## Pildid, video ja muusika

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchy enda pildivaataja ja meediumipleier: üks aken sinu fotode, videote ja muusika jaoks. Ava foto ja nooleklahvid liiguvad läbi selle kausta ülejäänud osa, `N` ja `P` teevad seda kõige puhul ja `Ctrl + M` näitab kogu kausta ruudustikuna. See näitab ka HEIC, AVIF ja JPEG XL fotosid ning jätkab kõiges pikemas sealt, kus pooleli jäid.

![Omaview näitamas piltide kausta pisipiltide ruudustikuna](images/guis-omaview.webp)

Vajuta `F` täisekraani jaoks, `E` pildi redigeerimiseks rakenduses Omasnap või video trimmimiseks rakenduses Omacut, `Ctrl + P` pildi printimiseks ja `Delete` faili prügikasti teisaldamiseks (`Ctrl + Z` toob selle tagasi). Vajuta selle sees `?`, et näha kõiki kiirklahve.

Käivitad Omaview kui _Media Viewer_ Omarchy menüü kaudu (`Super + Space`) või lihtsalt topeltklõpsad failihalduris pilti, videot või laulu.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchy enda videotrimmija. Kui sul on vaja ainult klipi algus ja lõpp ära lõigata, on see parem, kui täielikku videoredaktorit käivitada.

Käivitad Omacuti Omarchy menüü kaudu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchy enda veebikaamera salvestaja. Vali oma kaamera ja mikrofon üks kord, seejärel vajuta salvestamiseks `Space` ja uuesti, et sama võte peatada ja jätkata. See salvestab alati sinu kaamera kõrgeima eraldusvõimega, reaalajas mikrofoni mõõdikuga, et saaksid enne alustamist oma tasemeid kontrollida.

Peata võte ja see avaneb kohe sisseehitatud redaktoris. Topeltklõpsa klippi selle poolitamiseks, lohista käepidemeid iga osa trimmimiseks ja eemalda osad, mida sa ei taha. Seejärel salvesta see MP4-na. Sinu originaalsalvestus säilitatakse, kuni selle ära viskad, nii et saad alati tagasi tulla ja seda teisiti lõigata.

Käivitad Monologue'i Omarchy menüü kaudu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) teeb pilte, videoklippe ja laule sinu enda masinal Omarchy [kohalike mudelitega](32-ai.md#local-models). Kirjelda pilti ja vaata, kuidas see ilmub, seejärel muuda seda, öeldes, mis peaks muutuma.

![Fantasi näitamas genereeritud pilti koos varasemate tulemustega küljel](images/guis-fantasi.webp)

Käivitad Fantasi Omarchy menüü kaudu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) mängib lõputult muusikat sinu valitud žanris, tehtud sinu enda masinal kohaliku muusikamudeli poolt.

![Flowtunes mängimas lo-fi lugu koos lainekuju ja taasesituse juhtnuppudega](images/guis-flowtunes.webp)

Käivitad Flowtunes'i Omarchy menüü kaudu (`Super + Space`).

## Jagamine ja sõnumid

### LocalSend

[LocalSend](https://localsend.org/) laseb sul faile saata teistele seadmetele samas võrgus, kus rakendus töötab, nagu Apple'i AirDrop. See on aga platvormiülene, nii et saad faile saata Windowsi, macOS-i, Androidi, iOS-i ja muidugi Linuxi vahel ning nendesse.

Saad Share menüü avada klahvidega `Super + Ctrl + S` või Omarchy menüüs valiku _Trigger > Share_ alt. See annab sulle neli võimalust:

- **Clipboard** saadab kõik, mida oled kopeerinud, tekstifailina. Suurepärane lingi või koodijupi telefonile saamiseks ilma endale e-kirja saatmata.
- **File** avab failivalija, kus saad korraga mitu valida.
- **Folder** saadab terve kataloogi.
- **Receive** avab LocalSendi enda, et teine seade saaks sulle midagi saata.

Sama toimib terminalist käsuga `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jäta tee ära ja saad valija.

Saad ka otse failihaldurist saata: tee Filesis mis tahes valikul paremklõps ja jaga seda LocalSendiga.

Omarchy tulemüür on vaikimisi suletud, välja arvatud LocalSendi port, nii et see töötab värskel installil kohe karbist välja. Vt [turvalisus](49-security.md).

### Signal

[Signal](https://signal.org/) on otsast otsani krüptitud sõnumside teerajaja ja suurepärane suhtlusvõimalus kõigile, kes eelistaksid mitte minna läbi ühe suure tehnoloogiakonglomeraadi.

Käivitad Signali klahvidega `Super + Shift + G`. See ei ole baasinstalli osa, nii et esimesel korral, kui seda vajutad, pakub Omarchy selle sulle installimist (see on ka Omarchy menüüs valiku _Install > Service_ all).

## Utiliidid ja mängud

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchy enda kalkulaator, mis avaneb hõljuvas aknas.

Käivitad Omacalci klahvidega `Super + Shift + Q` (või kalkulaatori klahviga, kui sinu klaviatuuril selline on).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemarakendus, mis suudab taustapildist värve eraldada ja need täielikuks, sidusaks teemaks muuta. See on lihtsaim viis [oma teema tegemiseks](43-making-your-own-theme.md).

Käivitad Aetheri Omarchy menüü kaudu (`Super + Space`).

### Game Vibes

Game Vibes on Omarchy menüüs (`Super + Space`) koht, kus elavad Omarchy väikesed mängud. Igaüks on üksik veebileht, mis järgib sinu teemat:

![Game Vibes käivitaja, kus on valitud Cards ja paremal rohkem mänge](images/guis-game-vibes.webp)

- **Checkmate** on 3D-malemäng sõbra või sisseehitatud vastase vastu.
- **Cards** on Klondike'i pasjanss.
- **Death Wish** on pikslitäpne platvormimäng kümne ruumiga, mis on täis ogasid ja saage.
- **Neon Swarm** on arkaaditulistamismäng.

Game Vibes avaneb täisekraanil: `Super + F` teeb sellest akna ja `Super + W` sulgeb selle.

| Klahv | Funktsioon |
| --- | --- |
| Nooleklahvid ja `Return` | Mängu valimine |
| `Esc` mängu tiitliekraanilt või `Q`, kui see on pausil | Loendisse tagasi tulek |
| `N` loendis | Uue mängu alustamine oma [agendiga](32-ai.md) |
| `V` mängul | Selle avamine agendi vestlusega selle kõrval ja sellega reaalajas edasi töötamine |

Mängud, mida sa agendiga teed, ilmuvad ka siia: vali agentide paneelil _Make something cool > Game_ ja kirjelda ühte või nimeta Game Vibes'is juba olev mäng, et sellega edasi töötada. Agent kopeerib selle asukohta `~/Games/vibes`, kus see on sinu oma muuta, ja avab selle, kui see valmis on. Saad selle koopia ise teha käsuga `omarchy games vibes copy <game>`.

Mäng, mida keegi teine jagab, installitakse nagu teema: vali _Install > Gaming > Game Vibes_ ja kleebi selle git-aadress või käivita `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eemaldab ühe uuesti ja _Update > Game Vibes Games_ toob uued versioonid. Mängud kasutavad Omarchyga kaasas olevat three.js koopiat, nii et need mängivad ilma ühenduseta.
