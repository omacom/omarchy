# Asztali alkalmazások

Ezek azok a grafikus alkalmazások, amelyek az Omarchyval érkeznek, azokhoz a dolgokhoz, amelyeket inkább nem terminálban intéznél. A legtöbb az Omarchy menüből indul (`Super + Space`, majd kezd el gépelni a nevet), és amelyeket naponta használsz, azoknak saját gyorsbillentyűjük is van. A böngészőknek [külön fejezetük](18-browsers.md) van, ahogy a [webalkalmazásoknak](19-web-apps.md) és a [terminálalkalmazásoknak](29-tuis.md) is.

## Fájlok és lemezek

### Files

A Files (Folio) a grafikus fájlkezelő. A `Super + Shift + F` megnyitja, a `Super + Shift + Alt + F` pedig abban a könyvtárban nyitja meg, amelyben a terminálod éppen áll, ami rengeteg kattintást megspórol. A `Ctrl + L` billentyűkombinációval útvonalat gépelhetsz be, és ha bármelyik fájlon lenyomod a `Space` billentyűt, teljes méretben, megnyitás nélkül tekintheted meg az előnézetét.

![A Files a Pictures mappát mutatja oszlopokban, a kiválasztott kép előnézetével és részleteivel](images/guis-folio.webp)

Csatlakoztass egy USB-meghajtót vagy egy SD-kártyát, és automatikusan csatolódik, így egyszerűen megjelenik az oldalsávban. Bonyolultabb dolgokhoz — meghajtó formázásához, SMART-állapot ellenőrzéséhez, partíciók létrehozásához — indítsd el a _Disks_ alkalmazást az Omarchy menüből (`Super + Space`). A SMART magának a meghajtónak az állapotjelentése.

Egy titkosított meghajtó a csatlakoztatásakor kéri a jelszavát. Ha azt szeretnéd, hogy magától feloldódjon:

1. Adj hozzá egy kulcsfájlt a `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` paranccsal.
2. Keresd meg a titkosított partíció UUID-jét a `lsblk -dno UUID /dev/sdX1` paranccsal.
3. Tedd a kulcsfájlt a `~/.config/omarchy/drive-keys/<UUID>` helyre, csak általad olvashatóan (`chmod 600`).

Ha az a kulcsfájl hiányzik vagy elutasítják, a rendszer a szokásos módon kéri a jelszót.

A dupla kattintás ésszerű alapértelmezéseket követ: a képek, videók és zenék az Omaview alkalmazásban nyílnak meg, a PDF-ek a Document Viewer alkalmazásban, a Markdown az Omawrite alkalmazásban, az egyszerű szöveg pedig a szövegszerkesztődben, a Plain alkalmazásban, hacsak nem választasz másikat az _Setup > Defaults > Editor_ alatt.

#### Más számítógépek, hálózati megosztások és telefonok

A [Tailscale](36-networking.md#tailscale) hálózatodon lévő gépek maguktól megjelennek a Files oldalsávjában, és SFTP-n keresztül nyílnak meg. Ez a legegyszerűbb módja a saját számítógépeid elérésének.

Egy Windows-megosztáshoz vagy egy NAS-hoz először egy parancsra van szükség egy terminálban. Az Omarchyval érkezik minden, ami a csatolásukhoz kell, de a Filesban nincs erre gomb:

```
gio mount smb://nas.local/photos
```

Ha a megosztás kéri, megkérdezi a felhasználónevet és a jelszót. A megosztás ezután mappaként jelenik meg a `/run/user/$UID/gvfs/` alatt, amelyet a Filesban a `Ctrl + L` lenyomásával és az útvonal begépelésével nyithatsz meg, és a `Ctrl + P` billentyűkombinációval rögzíthetsz, hogy legközelebb egy kattintásra legyen. Az NFS ugyanígy működik az `nfs://server/path` formával. A `gio mount -u smb://nas.local/photos` leválasztja.

Egy Android-telefon ugyanígy működik USB-kábelen keresztül. Állítsd a telefont _File transfer_ módra, amikor megkérdezi, mire való a kábel, majd futtasd a `gio mount -li` parancsot a címének megtekintéséhez (ez `mtp://` előtaggal kezdődik), csatold azt a `gio mount` paranccsal, és a tárhelye ugyanabban a mappában jelenik meg.

Az iPhone-ok kábelen keresztül nem támogatottak. Használj helyette [LocalSend](#localsend) alkalmazást, amely bármelyik, ugyanazon a Wi-Fi-n lévő telefonnal működik, és egyáltalán nem kell hozzá kábel.

#### Fájl megnyitása másik alkalmazásban

Ha egy fájlt nem az alapértelmezett alkalmazásban akarsz megnyitni, kattints rá jobb gombbal a Filesban (vagy nyomd le az `Alt + Enter` billentyűkombinációt), és válaszd ki, hogy másik alkalmazással nyitod meg.

A böngésződet, a terminálodat és a szövegszerkesztődet az Omarchy menü _Setup > Defaults_ pontja alatt választhatod ki, és minden alkalmazás ezt a választást követi.

Bármilyen más fájltípus esetén terminálból változtatod meg az alapértelmezést. Tegyük fel, hogy azt szeretnéd, hogy a PDF-ek a Document Viewer helyett a Chrome-ban nyíljanak meg:

1. Kérdezd meg, milyen típusú a fájl: az `xdg-mime query filetype ~/Documents/report.pdf` parancs az `application/pdf` választ adja.
2. Keresd meg az alkalmazás nevét: az `ls /usr/share/applications ~/.local/share/applications` minden alkalmazást `.desktop` fájlként sorol fel, és a Chrome-é a `google-chrome.desktop`.
3. Tedd össze a kettőt: `xdg-mime default google-chrome.desktop application/pdf`.

Az `xdg-mime query default application/pdf` megmutatja, mi van éppen beállítva.

### Disktree

Amikor a meghajtó megtelik, és fogalmad sincs, mi zabálja fel, indítsd el a [Disktree](https://github.com/tobi/disktree) alkalmazást az Omarchy menüből (`Super + Space`). Ez a saját könyvtárad grafikus treemapjét mutatja. A nagyobb blokkok több helyet foglalnak; billentyűzettel vagy egérrel sétálj be a könyvtárakba, jelöld meg, minek kell mennie, és ellenőrizd a kijelöléseidet, mielőtt bármit eltávolítanál. Futtasd a `disktree --disk` parancsot az egész lemez átvizsgálásához.

## Írás és iroda

### Plain

A [Plain](https://github.com/omacom/plain) az Omarchy saját, pofonegyszerű szövegszerkesztője config fájlokhoz, olyan szokásos billentyűkkel, mint a `Ctrl + S`, a `Ctrl + Z` és a `Ctrl + F`. Új telepítéseknél ez az alapértelmezett szövegszerkesztő, tehát ez nyitja meg a config- és szövegfájlokat, hacsak nem választasz másikat az _Setup > Defaults > Editor_ alatt.

![A Plain egy Lua config fájlt szerkeszt, az oldalsávban fájllistával](images/guis-plain.webp)

A Plain alkalmazást a `Super + Shift + N` billentyűkombinációval indítod, vagy _Text Editor_ néven az Omarchy menüből (`Super + Space`).

### Omawrite

Az [Omawrite](https://github.com/omacom-io/omawrite) az Omarchy saját, pofonegyszerű Markdown-íróalkalmazása. Nincsenek vaultok, nincsenek pluginek, csak te és a szavak.

Az Omawrite alkalmazást a `Super + Shift + W` billentyűkombinációval indítod.

### Obsidian

Az [Obsidian](https://obsidian.md/) egy ingyenes és nagymértékben bővíthető jegyzetelő alkalmazás, amely egyszerű Markdown-fájlokat használ tárolásra.

Az Obsidian minden célra ingyenes, beleértve a személyes, kereskedelmi és nonprofit használatot is. Kínál továbbá egy [kereskedelmi kiegészítőt a szinkronizáláshoz](https://obsidian.md/sync) iOS-es és androidos mobilalkalmazásokkal (lásd az [árazást](https://obsidian.md/pricing)).

Az Obsidian alkalmazást a `Super + Shift + O` billentyűkombinációval indítod. Ha azt szeretnéd, hogy kövesse az Omarchy-témádat, válaszd ki az Omarchy témát az alkalmazáson belül az _Appearance > Themes_ alatt.

### LibreOffice

A [LibreOffice](https://www.libreoffice.org/) egy teljes irodai csomag szövegszerkesztővel, táblázatkezelővel, prezentációkkal, rajzolóalkalmazással és még sok mással. Kompatibilis a Microsoft Office fájljaival, tehát ez nagyszerű módja annak, hogy meg tudd nyitni azokat a Word-dokumentumokat.

A LibreOffice-t az Omarchy menüből indítod (`Super + Space`).

### Hype

A [Hype](https://github.com/omacom/hype) az Omarchy saját prezentációs alkalmazása. A prezentációd egyetlen Markdown-fájl, mellette a képeivel és videóival: minden diát élő előnézet alatt írj meg, húzd a diákat sorrendbe, majd mutasd be teljes képernyőn, vagy exportáld PDF-be és PowerPointba. Még az Omarchy-témádat is átveszi.

![A Hype egy diát szerkeszt, bal oldalt dia-bélyegképekkel, az előnézet alatt pedig a dia Markdownjával](images/guis-hype.webp)

A Hype alkalmazást az Omarchy menüből indítod (`Super + Space`). Nyomd le benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

### Signed

A [Signed](https://github.com/omacom/signed) az Omarchy saját módja PDF-ek aláírására és kitöltésére. Tedd az elmentett aláírásodat, szöveget és a mai dátumot bárhová egy oldalon, majd ments egy aláírt példányt az eredeti mellé. Lásd a [Filling out PDFs](21-filling-out-pdfs.md) fejezetet arról, hogyan kell.

![A Signed egy bérleti szerződéssel, dátumokkal és aláírással kitöltve](images/guis-signed.webp)

A Signed alkalmazást az Omarchy menüből indítod (`Super + Space`), vagy megnyitsz vele egy PDF-et a fájlkezelőből.

## Képek, videó és zene

### Omaview

Az [Omaview](https://github.com/omacom/omaview) az Omarchy saját képnézegetője és médialejátszója: egyetlen ablak a fotóidhoz, videóidhoz és zenéidhez. Nyiss meg egy fotót, és a nyílbillentyűk a mappája többi elemén lépkednek végig, az `N` és a `P` bármi esetén megteszi ezt, a `Ctrl + M` pedig az egész mappát rácsként mutatja. HEIC, AVIF és JPEG XL fotókat is megjelenít, és ott folytatja, ahol bármi hosszúban abbahagytad.

![Az Omaview egy képeket tartalmazó mappát mutat bélyegképek rácsában](images/guis-omaview.webp)

Nyomd le az `F` billentyűt a teljes képernyőhöz, az `E` billentyűt egy kép Omasnapban való szerkesztéséhez vagy egy videó Omacutban való vágásához, a `Ctrl + P` billentyűkombinációt egy kép nyomtatásához, és a `Delete` billentyűt egy fájl Kukába mozgatásához (a `Ctrl + Z` visszahozza). Nyomd le benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

Az Omaview alkalmazást _Media Viewer_ néven indítod az Omarchy menüből (`Super + Space`), vagy egyszerűen dupla kattintással egy képre, videóra vagy dalra a fájlkezelőben.

### Omacut

Az [Omacut](https://github.com/omacom-io/omacut) az Omarchy saját videóvágója. Amikor csak egy klip elejét és végét kell levágnod, ez veri azt, hogy beizzíts egy teljes videószerkesztőt.

Az Omacut alkalmazást az Omarchy menüből indítod (`Super + Space`).

### Monologue

A [Monologue](https://github.com/omacom/monologue) az Omarchy saját webkamerás felvevője. Válaszd ki egyszer a kamerádat és a mikrofonodat, majd nyomd le a `Space` billentyűt a felvételhez, és ismét a szüneteltetéshez és ugyanazon felvétel folytatásához. Mindig a kamerád legmagasabb felbontásában rögzít, élő mikrofonszintjelzővel, hogy kezdés előtt ellenőrizhesd a szinteket.

Állítsd le a felvételt, és azonnal megnyílik egy beépített szerkesztőben. Kattints duplán egy klipre a felosztásához, húzd a fogantyúkat az egyes darabok vágásához, és távolítsd el azokat a részeket, amelyeket nem akarsz. Ezután mentsd el MP4-ként. Az eredeti felvételed megmarad, amíg el nem veted, tehát mindig visszatérhetsz és másképp vághatod meg.

A Monologue alkalmazást az Omarchy menüből indítod (`Super + Space`).

### Fantasi

A [Fantasi](https://github.com/omacom/fantasi) képeket, videoklipeket és dalokat készít a saját gépeden az Omarchy [helyi modelljeivel](32-ai.md#local-models). Írj le egy képet, és figyeld, ahogy megjelenik, majd változtasd meg azzal, hogy elmondod, minek kell változnia.

![A Fantasi egy generált képet mutat, mellette korábbi eredményekkel](images/guis-fantasi.webp)

A Fantasi alkalmazást az Omarchy menüből indítod (`Super + Space`).

### Flowtunes

A [Flowtunes](https://github.com/omacom/flowtunes) végtelen zenét játszik az általad választott műfajban, amelyet a helyi zenei modell készít a saját gépeden.

![A Flowtunes egy lo-fi dallamot játszik hullámformával és lejátszási vezérlőkkel](images/guis-flowtunes.webp)

A Flowtunes alkalmazást az Omarchy menüből indítod (`Super + Space`).

## Megosztás és üzenetküldés

### LocalSend

A [LocalSend](https://localsend.org/) lehetővé teszi, hogy fájlokat küldj ugyanazon a hálózaton lévő, az alkalmazást futtató más eszközökre, mint az Apple AirDropja. Viszont platformfüggetlen, tehát Windowsra és Windowsról, macOS-re és macOS-ről, Androidra és Androidról, iOS-re és iOS-ről, és persze Linuxra és Linuxról is küldhetsz fájlokat.

A Share menüt a `Super + Ctrl + S` billentyűkombinációval vagy az Omarchy menü _Trigger > Share_ pontja alatt nyithatod meg. Négy lehetőséget kínál:

- A **Clipboard** szövegfájlként küldi el azt, amit másoltál. Nagyszerű arra, hogy egy linket vagy egy kódrészletet a telefonodra juttass anélkül, hogy e-mailt küldenél magadnak.
- A **File** egy fájlválasztót nyit meg, ahol egyszerre többet is kiválaszthatsz.
- A **Folder** egy teljes könyvtárat küld el.
- A **Receive** magát a LocalSend alkalmazást nyitja meg, hogy egy másik eszköz küldhessen neked valamit.

Ugyanez működik a terminálból az `omarchy share clipboard`, az `omarchy share file [path]` és az `omarchy share folder [path]` parancsokkal. Hagyd el az útvonalat, és megkapod a választót.

Közvetlenül a fájlkezelőből is küldhetsz: kattints jobb gombbal bármelyik kijelölésre a Filesban, és oszd meg a LocalSenddel.

Az Omarchy tűzfala alapértelmezetten zárva van, kivéve a LocalSend portját, tehát ez egy friss telepítésen azonnal működik. Lásd a [security](49-security.md) fejezetet.

### Signal

A [Signal](https://signal.org/) a végpontok közötti titkosított üzenetküldés úttörője, és nagyszerű kommunikációs lehetőség bárkinek, aki inkább nem valamelyik nagy technológiai konglomerátumon keresztül intézné.

A Signal alkalmazást a `Super + Shift + G` billentyűkombinációval indítod. Nem része az alaptelepítésnek, tehát amikor először lenyomod ezt, az Omarchy felajánlja, hogy telepíti neked (megtalálható az Omarchy menü _Install > Service_ pontja alatt is).

## Segédprogramok és játékok

### Omacalc

Az [Omacalc](https://github.com/omacom-io/omacalc) az Omarchy saját számológépe, amely lebegő ablakban nyílik meg.

Az Omacalc alkalmazást a `Super + Shift + Q` billentyűkombinációval indítod (vagy a számológép-billentyűvel, ha a billentyűzeteden van ilyen).

### Aether

Az [Aether](https://github.com/bjarneo/aether) egy témázó alkalmazás, amely színeket tud kinyerni egy háttérképből, és azokat teljes, összefüggő témává alakítja. Ez a legegyszerűbb módja annak, hogy [elkészítsd a saját témádat](43-making-your-own-theme.md).

Az Aether alkalmazást az Omarchy menüből indítod (`Super + Space`).

### Game Vibes

A Game Vibes az Omarchy menüben (`Super + Space`) az a hely, ahol az Omarchy kis játékai élnek. Mindegyik egyetlen weboldal, amely követi a témádat:

![A Game Vibes indító a Cards játékkal kiválasztva, és még több játékkal jobbra](images/guis-game-vibes.webp)

- A **Checkmate** egy 3D-s sakkjáték egy barát vagy a beépített ellenfél ellen.
- A **Cards** a Klondike pasziánsz.
- A **Death Wish** egy pixelpontos platformjáték tíz, tüskékkel és fűrészekkel teli szobával.
- A **Neon Swarm** egy árkád lövöldözős játék.

A Game Vibes teljes képernyőn nyílik meg: a `Super + F` ablakká teszi, a `Super + W` pedig bezárja.

| Billentyű | Funkció |
| --- | --- |
| Nyilak és `Return` | Játék kiválasztása |
| `Esc` egy játék címképernyőjéről, vagy `Q`, miközben szünetel | Visszatérés a listához |
| `N` a listában | Új játék indítása az [agent](32-ai.md) ügynököddel |
| `T` a listában | Az indító témájának váltása: Cracktro, Synthwave, Arcade vagy Terminal |
| `V` egy játékon | Megnyitása mellette az agent chattel, és élő továbbdolgozás rajta |

Az agenttel készített játékaid is megjelennek itt: válaszd az agents panelen a _Make something cool > Game_ lehetőséget, és írj le egyet, vagy nevezz meg egy játékot, amely már benne van a Game Vibes kínálatában, hogy tovább dolgozz rajta. Az agent átmásolja a `~/Games/vibes` helyre, ahol a tiéd, hogy megváltoztasd, és megnyitja, amikor elkészült. Ezt a másolatot magad is elkészítheted az `omarchy games vibes copy <game>` paranccsal.

Egy játék, amelyet valaki más oszt meg, témaként települ: válaszd az _Install > Gaming > Game Vibes_ lehetőséget, és illeszd be a git címét, vagy futtasd az `omarchy games vibes install <git-repo-url>` parancsot. A _Remove > Gaming_ ismét kivesz egyet, az _Update > Game Vibes Games_ pedig új verziókat tölt le. A játékok az Omarchyval érkező three.js példányát használják, tehát kapcsolat nélkül is játszhatók.
