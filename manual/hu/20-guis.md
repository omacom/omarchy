# Asztali alkalmazások

Ezek azok a grafikus alkalmazások, amelyek az Omarchyval érkeznek, azokhoz a dolgokhoz, amelyeket inkább nem terminálban intéznél. A legtöbb az Omarchy menüből indul (`Super + Space`, majd beírod a nevét), és azoknak, amelyeket naponta használsz, saját gyorsbillentyűjük van. A böngészőknek [saját fejezetük van](18-browsers.md), ahogy a [webalkalmazásoknak](19-web-apps.md) és a [terminálalkalmazásoknak](29-tuis.md) is.

## Fájlok és lemezek

### Files

A Files (Folio) a grafikus fájlkezelő. A `Super + Shift + F` megnyitja, a `Super + Shift + Alt + F` pedig abban a könyvtárban nyitja meg, amelyben a terminálod éppen áll, ami rengeteg kattintást megspórol. A `Ctrl + L` lehetővé teszi, hogy beírj egy útvonalat, és bármelyik fájlon a `Space` lenyomásával teljes méretben megnézheted az előnézetét anélkül, hogy megnyitnád.

![A Files a Pictures mappát mutatja oszlopokban, a kijelölt kép előnézetével és részleteivel](images/guis-folio.webp)

Dugj be egy USB-meghajtót vagy egy SD-kártyát, és automatikusan csatlakozik, így egyszerűen megjelenik az oldalsávban. Bármi komolyabbhoz — egy meghajtó formázásához, a SMART állapotának ellenőrzéséhez, partíciók létrehozásához — indítsd el a _Disks_ alkalmazást az Omarchy menüből (`Super + Space`). A SMART a meghajtó saját állapotjelentése.

Egy titkosított meghajtó a csatlakoztatásakor kéri a jelszavát. Hogy egy magától feloldódjon:

1. Adj hozzá egy kulcsfájlt ezzel: `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Keresd meg a titkosított partíció UUID-jét ezzel: `lsblk -dno UUID /dev/sdX1`.
3. Tedd a kulcsfájlt ide: `~/.config/omarchy/drive-keys/<UUID>`, csak általad olvashatóan (`chmod 600`).

Ha ez a kulcsfájl hiányzik vagy elutasítják, a rendszer a szokásos módon kéri a jelszót.

A dupla kattintás értelmes alapértelmezéseket követ: a képek, videók és zenék az Omaview-ban nyílnak meg, a PDF-ek a Document Viewerben, a Markdown az Omawrite-ban, az egyszerű szöveg pedig a szerkesztődben, a Plainben, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

#### Más számítógépek, hálózati megosztások és telefonok

A [Tailscale](36-networking.md#tailscale) hálózatodon lévő gépek maguktól megjelennek a Files oldalsávjában, és SFTP-n keresztül nyílnak meg. Így éred el a legegyszerűbben a saját számítógépeidet.

Egy Windows-megosztáshoz vagy egy NAS-hoz először egy parancs kell egy terminálban. Az Omarchy tartalmazza a csatlakoztatásukhoz szükséges dolgokat, de a Filesban nincs erre gomb:

```
gio mount smb://nas.local/photos
```

Felhasználónevet és jelszót kér, ha a megosztás kéri őket. A megosztás ezután mappaként jelenik meg a `/run/user/$UID/gvfs/` alatt, amelyet megnyithatsz a Filesban a `Ctrl + L` lenyomásával és annak az útvonalnak a beírásával, és a `Ctrl + P` billentyűvel rögzítheted, hogy legközelebb egy kattintásra legyen. Az NFS ugyanígy működik a `nfs://server/path` használatával. A `gio mount -u smb://nas.local/photos` leválasztja.

Egy Android-telefon ugyanígy működik USB-kábelen keresztül. Állítsd a telefont _File transfer_ módra, amikor megkérdezi, mire való a kábel, majd futtasd a `gio mount -li` parancsot a címének megtekintéséhez ( `mtp://` előtaggal kezdődik), csatold azt a `gio mount` paranccsal, és a tárhelye ugyanabban a mappában jelenik meg.

iPhone-ok kábelen keresztül nem támogatottak. Használd helyette a [LocalSend](#localsend) alkalmazást, amely bármelyik, ugyanazon a Wi-Fi-n lévő telefonnal működik, és egyáltalán nem kell hozzá kábel.

#### Fájl megnyitása másik alkalmazásban

Ha egy fájlt nem az alapértelmezett alkalmazásban akarsz megnyitni, kattints rá jobb gombbal a Filesban (vagy nyomd le az `Alt + Enter` billentyűkombinációt), és válaszd ki, hogy másik alkalmazással nyitod meg.

A böngésződet, a terminálodat és a szerkesztődet az Omarchy menü _Setup > Defaults_ pontja alatt választod ki, és minden alkalmazás ezt a választást követi.

Bármilyen más fájltípusnál a terminálból változtatod meg az alapértelmezést. Tegyük fel, hogy azt akarod, hogy a PDF-ek a Document Viewer helyett a Chrome-ban nyíljanak meg:

1. Kérdezd meg, milyen típusú a fájl: az `xdg-mime query filetype ~/Documents/report.pdf` erre azt válaszolja, hogy `application/pdf`.
2. Keresd meg az alkalmazás nevét: az `ls /usr/share/applications ~/.local/share/applications` minden alkalmazást `.desktop` fájlként listáz, és a Chrome-é a `google-chrome.desktop`.
3. Tedd össze a kettőt: `xdg-mime default google-chrome.desktop application/pdf`.

Az `xdg-mime query default application/pdf` megmutatja, mi van éppen beállítva.

### Disktree

Amikor a meghajtó megtelik, és fogalmad sincs, mi zabálja fel, indítsd el a [Disktree](https://github.com/tobi/disktree) alkalmazást az Omarchy menüből (`Super + Space`). A saját könyvtárad grafikus fatérképét mutatja. A nagyobb blokkok több helyet foglalnak; billentyűzettel vagy egérrel lépj be a könyvtárakba, jelöld meg, aminek mennie kell, és nézd át a kijelöléseidet, mielőtt bármit eltávolítanál. Futtasd a `disktree --disk` parancsot az egész lemez átvizsgálásához.

## Írás és iroda

### Plain

A [Plain](https://github.com/omacom/plain) az Omarchy saját pofonegyszerű szövegszerkesztője configfájlokhoz, szokásos billentyűkkel, például `Ctrl + S`, `Ctrl + Z` és `Ctrl + F`. Új telepítéseknél ez az alapértelmezett szerkesztő, így ez nyitja meg a config- és szövegfájlokat, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

![A Plain egy Lua configfájlt szerkeszt, az oldalsávban fájllistával](images/guis-plain.webp)

A Plaint a `Super + Shift + N` billentyűvel indítod, vagy _Text Editor_ néven az Omarchy menüből (`Super + Space`).

### Omawrite

Az [Omawrite](https://github.com/omacom-io/omawrite) az Omarchy saját pofonegyszerű Markdown-íróalkalmazása. Nincsenek vaultok, nincsenek pluginek, csak te és a szavak.

Az Omawrite-ot a `Super + Shift + W` billentyűvel indítod.

### Obsidian

Az [Obsidian](https://obsidian.md/) egy ingyenes és nagymértékben bővíthető jegyzetelő alkalmazás, amely egyszerű Markdown-fájlokat használ tárolásra.

Az Obsidian minden célra ingyenes, beleértve a személyes, kereskedelmi és nonprofit használatot is. Kínál egy [kereskedelmi kiegészítőt a szinkronizáláshoz](https://obsidian.md/sync) is az iOS-es és Androidos mobilalkalmazásokkal (lásd az [árazást](https://obsidian.md/pricing)).

Az Obsidiant a `Super + Shift + O` billentyűvel indítod. Hogy kövesse az Omarchy-témádat, válaszd ki az Omarchy témát az alkalmazásban az _Appearance > Themes_ alatt.

### LibreOffice

A [LibreOffice](https://www.libreoffice.org/) egy teljes irodai csomag szövegszerkesztővel, táblázatkezelővel, prezentációkkal, rajzolóalkalmazással és még sok mással. Kompatibilis a Microsoft Office fájljaival, így ez egy remek módja annak, hogy meg tudd nyitni azokat a Word-dokumentumokat.

A LibreOffice-t az Omarchy menüből indítod (`Super + Space`).

### Hype

A [Hype](https://github.com/omacom/hype) az Omarchy saját prezentációs alkalmazása. A paklid egyetlen Markdown-fájl, mellette a képeivel és videóival: minden diát élő előnézet alatt írj meg, húzd a diákat sorrendbe, majd mutasd be teljes képernyőn, vagy exportáld PDF-be és PowerPointba. Még az Omarchy-témádat is átveszi.

![A Hype egy diát szerkeszt, bal oldalt a diák bélyegképeivel, az előnézet alatt pedig a dia Markdownjával](images/guis-hype.webp)

A Hype-ot az Omarchy menüből indítod (`Super + Space`). Nyomd le benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

### Signed

A [Signed](https://github.com/omacom/signed) az Omarchy saját módja a PDF-ek aláírására és kitöltésére. Tedd a mentett aláírásodat, szöveget és a mai dátumot bárhová egy oldalon, majd ments egy aláírt példányt az eredeti mellé. A módját lásd a [PDF-ek kitöltése](21-filling-out-pdfs.md) fejezetben.

![A Signed egy bérleti szerződéssel, dátumokkal és aláírással kitöltve](images/guis-signed.webp)

A Signedet az Omarchy menüből indítod (`Super + Space`), vagy nyiss meg vele egy PDF-et a fájlkezelőből.

## Képek, videó és zene

### Omaview

Az [Omaview](https://github.com/omacom/omaview) az Omarchy saját képnézegetője és médialejátszója: egy ablak a fotóidhoz, videóidhoz és zenéidhez. Nyiss meg egy fotót, és a nyílbillentyűk végiglépkednek a mappája többi elemén, az `N` és a `P` bármivel megteszi ugyanezt, a `Ctrl + M` pedig az egész mappát rácsként mutatja. HEIC, AVIF és JPEG XL fotókat is megjelenít, és bármi hosszúnál ott folytatja, ahol abbahagytad.

![Az Omaview egy képeket tartalmazó mappát mutat bélyegképek rácsában](images/guis-omaview.webp)

Nyomd le az `F` billentyűt a teljes képernyőhöz, az `E` billentyűt egy kép szerkesztéséhez az Omasnapban vagy egy videó vágásához az Omacutban, a `Ctrl + P` billentyűkombinációt egy kép nyomtatásához, és a `Delete` billentyűt egy fájl Kukába mozgatásához (a `Ctrl + Z` visszahozza). Nyomd le benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

Az Omaview-t _Media Viewer_ néven indítod az Omarchy menüből (`Super + Space`), vagy egyszerűen kattints duplán egy képre, videóra vagy dalra a fájlkezelőben.

### Omacut

Az [Omacut](https://github.com/omacom-io/omacut) az Omarchy saját videóvágója. Amikor csak arra van szükséged, hogy levágd egy klip elejét és végét, jobban megéri, mint beindítani egy teljes videószerkesztőt.

Az Omacutot az Omarchy menüből indítod (`Super + Space`).

### Monologue

A [Monologue](https://github.com/omacom/monologue) az Omarchy saját webkamera-rögzítője. Válaszd ki egyszer a kamerádat és a mikrofonodat, majd nyomd le a `Space` billentyűt a rögzítéshez, és újra a szüneteltetéshez és ugyanannak a felvételnek a folytatásához. Mindig a kamerád legnagyobb felbontásában rögzít, élő mikrofonszintmérővel, így kezdés előtt ellenőrizheted a szinteket.

Állítsd le a felvételt, és azonnal megnyílik egy beépített szerkesztőben. Kattints duplán egy klipre a kettévágásához, húzd a fogantyúkat az egyes darabok vágásához, és távolítsd el azokat a részeket, amelyeket nem akarsz. Ezután mentsd el MP4-ként. Az eredeti felvételed megmarad, amíg el nem dobod, így mindig visszatérhetsz, és másképp vághatod meg.

A Monologue-ot az Omarchy menüből indítod (`Super + Space`).

### Fantasi

A [Fantasi](https://github.com/omacom/fantasi) képeket, videoklipeket és dalokat készít a saját gépeden az Omarchy [helyi modelljeivel](32-ai.md#local-models). Írj le egy képet, és nézd, ahogy megjelenik, majd változtasd meg azzal, hogy elmondod, minek kellene megváltoznia.

![A Fantasi egy generált képet mutat, oldalt végig a korábbi eredményekkel](images/guis-fantasi.webp)

A Fantasit az Omarchy menüből indítod (`Super + Space`).

### Flowtunes

A [Flowtunes](https://github.com/omacom/flowtunes) végtelen zenét játszik az általad választott műfajban, amelyet a helyi zenemodell készít a saját gépeden.

![A Flowtunes egy lo-fi dallamot játszik hullámformával és lejátszási vezérlőkkel](images/guis-flowtunes.webp)

A Flowtunes-t az Omarchy menüből indítod (`Super + Space`).

## Megosztás és üzenetküldés

### LocalSend

A [LocalSend](https://localsend.org/) segítségével fájlokat küldhetsz az ugyanazon a hálózaton az alkalmazást futtató más eszközökre, mint az Apple AirDropja. Viszont platformfüggetlen, így fájlokat küldhetsz oda és vissza Windows, macOS, Android, iOS és természetesen Linux között is.

Megnyithatod a Share menüt a `Super + Ctrl + S` billentyűvel vagy az Omarchy menü _Trigger > Share_ pontja alatt. Négy lehetőséget ad:

- **Clipboard** szövegfájlként elküldi, bármit is másoltál. Remekül alkalmas arra, hogy egy linket vagy egy részletet a telefonodra juttass anélkül, hogy e-mailt küldenél magadnak.
- **File** egy fájlválasztót nyit meg, ahol egyszerre többet is kiválaszthatsz.
- **Folder** egy egész könyvtárat küld el.
- **Receive** magát a LocalSendet nyitja meg, hogy egy másik eszköz küldhessen neked valamit.

Ugyanez működik a terminálból a `omarchy share clipboard`, az `omarchy share file [path]` és az `omarchy share folder [path]` parancsokkal. Hagyd el az útvonalat, és megkapod a választót.

Közvetlenül a fájlkezelőből is küldhetsz: kattints jobb gombbal bármelyik kijelölésre a Filesban, és oszd meg a LocalSenddel.

Az Omarchy tűzfala alapértelmezés szerint zárva van, kivéve a LocalSend portját, így ez egy friss telepítésen azonnal működik. Lásd a [biztonság](49-security.md) fejezetet.

### Signal

A [Signal](https://signal.org/) a végpontok közötti titkosított üzenetküldés úttörője, és remek kommunikációs lehetőség mindenkinek, aki inkább nem valamelyik nagy techkonglomerátumon keresztül intézné.

A Signalt a `Super + Shift + G` billentyűvel indítod. Nem része az alaptelepítésnek, így amikor először lenyomod azt, az Omarchy felajánlja, hogy telepíti neked (az Omarchy menü _Install > Service_ pontja alatt is megtalálod).

## Segédprogramok és játékok

### Omacalc

Az [Omacalc](https://github.com/omacom-io/omacalc) az Omarchy saját számológépe, amely lebegő ablakban nyílik meg.

Az Omacalcot a `Super + Shift + Q` billentyűvel indítod (vagy a számológép billentyűvel, ha a billentyűzeteden van olyan).

### Aether

Az [Aether](https://github.com/bjarneo/aether) egy témázó alkalmazás, amely színeket tud kinyerni egy háttérképből, és azokat teljes, egységes témává tudja alakítani. Ez a legegyszerűbb módja annak, hogy [elkészítsd a saját témádat](43-making-your-own-theme.md).

Az Aethert az Omarchy menüből indítod (`Super + Space`).

### Game Vibes

A Game Vibes, az Omarchy menüben (`Super + Space`), az a hely, ahol az Omarchy kis játékai élnek. Mindegyik egyetlen weboldal, amely követi a témádat:

![A Game Vibes indító a Cards kijelölésével és további játékokkal jobbra](images/guis-game-vibes.webp)

- **Checkmate** egy 3D-s sakkjáték egy barát vagy a beépített ellenfél ellen.
- **Cards** a Klondike pasziánsz.
- **Death Wish** egy pixelpontos platformjáték tíz, tüskékkel és fűrészekkel teli szobával.
- **Neon Swarm** egy arcade lövöldözős játék.

A Game Vibes teljes képernyőn nyílik meg: a `Super + F` ablakká teszi, a `Super + W` pedig bezárja.

| Billentyű | Funkció |
| --- | --- |
| Nyilak és `Return` | Játék kiválasztása |
| `Esc` egy játék címképernyőjéről, vagy `Q`, amíg szünetel | Visszatérés a listához |
| `N` a listában | Új játék indítása az [agent](32-ai.md) segítségével |
| `T` a listában | Az indító témájának váltása: Cracktro, Synthwave, Arcade vagy Terminal |
| `V` egy játékon | Megnyitása úgy, hogy mellette ott legyen az agent chat, és továbbdolgozás rajta élőben |

Azok a játékok is itt jelennek meg, amelyeket egy agenttel készítesz: válaszd a _Vibe Studios > Game_ lehetőséget az agents panelen, és írj le egyet, vagy nevezz meg egy már a Game Vibesban lévő játékot, hogy továbbdolgozz rajta. Az agent átmásolja a `~/Games/vibes` könyvtárba, ahol a tiéd, hogy megváltoztasd, és megnyitja, amikor elkészült. Ezt a másolatot magad is elkészítheted az `omarchy games vibes copy <game>` paranccsal.

Egy más által megosztott játék témaként települ: válaszd az _Install > Gaming > Game Vibes_ lehetőséget, és illeszd be a git címét, vagy futtasd az `omarchy games vibes install <git-repo-url>` parancsot. A _Remove > Gaming_ ismét kivesz egyet, az _Update > Game Vibes Games_ pedig új verziókat tölt le. A játékok a three.js Omarchyval érkező példányát használják, így kapcsolat nélkül is játszhatók.
