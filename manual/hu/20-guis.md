# Asztali alkalmazások

Ezek az Omarchyval érkező grafikus appok azokhoz a dolgokhoz, amiket inkább nem terminálban intéznél. A legtöbb az Omarchy menüből indul (`Super + Space`, majd írd be a nevet), és amelyeket naponta használsz, azoknak saját gyorsbillentyűjük is van. A böngészőknek [saját fejezetük](18-browsers.md) van, ahogy a [webappoknak](19-web-apps.md) és a [terminálappoknak](29-tuis.md) is.

## Fájlok és lemezek

### Files

A Files (Folio) a grafikus fájlkezelő. A `Super + Shift + F` nyitja meg, a `Super + Shift + Alt + F` pedig abban a könyvtárban nyitja meg, amelyben a terminálod éppen áll, ami rengeteg kattintást megspórol. A `Ctrl + L` segítségével beírhatsz egy útvonalat, és ha bármelyik fájlon lenyomod a `Space` billentyűt, teljes méretben előnézetet kapsz róla anélkül, hogy megnyitnád.

![A Files a Pictures mappát mutatja oszlopokban, a kijelölt kép előnézetével és részleteivel](images/guis-folio.webp)

Dugj be egy USB-sticket vagy egy SD-kártyát, és automatikusan csatlakozik, így egyszerűen megjelenik az oldalsávban. Bármi komolyabbhoz — meghajtó formázásához, a SMART állapot ellenőrzéséhez, partíciók létrehozásához — indítsd el a _Disks_ appot az Omarchy menüből (`Super + Space`). A SMART a meghajtó saját állapotjelentése.

Egy titkosított meghajtó a jelszavát kéri, amikor bedugod. Ha azt szeretnéd, hogy magától feloldódjon:

1. Adj hozzá egy kulcsfájlt a `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` paranccsal.
2. Keresd meg a titkosított partíció UUID értékét a `lsblk -dno UUID /dev/sdX1` paranccsal.
3. Tedd a kulcsfájlt a `~/.config/omarchy/drive-keys/<UUID>` helyre úgy, hogy csak te olvashasd (`chmod 600`).

Ha az a kulcsfájl hiányzik vagy elutasítják, a rendszer a szokásos módon kéri a jelszót.

A dupla kattintás ésszerű alapértelmezéseket követ: a képek, videók és zenék az Omaview appban nyílnak meg, a PDF-ek a Document Viewer appban, a Markdown az Omawrite appban, az egyszerű szöveg pedig a szerkesztődben, a Plain appban, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

#### Más számítógépek, hálózati megosztások és telefonok

A [Tailscale](36-networking.md#tailscale) hálózatodon lévő gépek maguktól megjelennek a Files oldalsávjában, és SFTP-n keresztül nyílnak meg. Ez a legegyszerűbb módja annak, hogy elérd a saját számítógépeidet.

Egy Windows-megosztáshoz vagy egy NAS-hoz először egy parancs kell a terminálban. Az Omarchyval megvan minden, ami a csatlakoztatásukhoz kell, de a Filesban nincs erre gomb:

```
gio mount smb://nas.local/photos
```

Ha a megosztás kér ilyet, megkérdezi a felhasználónevet és a jelszót. A megosztás ezután mappaként jelenik meg a `/run/user/$UID/gvfs/` alatt, amit megnyithatsz a Filesban, ha lenyomod a `Ctrl + L` billentyűt és beírod azt az útvonalat, és rögzítheted a `Ctrl + P` billentyűvel, hogy legközelebb egy kattintásra legyen. Az NFS ugyanígy működik az `nfs://server/path` formával. A `gio mount -u smb://nas.local/photos` leválasztja.

Egy Android telefon ugyanígy működik USB-kábelen keresztül. Állítsd a telefont _File transfer_ módra, amikor megkérdezi, mire való a kábel, majd futtasd a `gio mount -li` parancsot a címének megtekintéséhez (ez `mtp://` előtaggal kezdődik), csatlakoztasd azt a `gio mount` paranccsal, és a tárhelye ugyanabban a mappában jelenik meg.

Az iPhone-ok kábelen keresztül nem támogatottak. Használd helyette a [LocalSend](#localsend) appot, ami bármelyik telefonnal működik ugyanazon a Wi-Fi-n, és egyáltalán nem kell hozzá kábel.

#### Fájl megnyitása másik appban

Ha egy fájlt nem az alapértelmezett appban szeretnél megnyitni, kattints rá jobb gombbal a Filesban (vagy nyomd le az `Alt + Enter` billentyűt), és válaszd ki, hogy másik appal nyitod meg.

A böngésződet, a terminálodat és a szerkesztődet az Omarchy menü _Setup > Defaults_ pontja alatt választod ki, és minden app azt a választást követi.

Bármilyen más fájltípushoz a terminálból változtatod meg az alapértelmezést. Tegyük fel, hogy a PDF-eket a Chrome-ban szeretnéd megnyitni a Document Viewer helyett:

1. Kérdezd meg, milyen típusú a fájl: az `xdg-mime query filetype ~/Documents/report.pdf` az `application/pdf` választ adja.
2. Keresd meg az app nevét: az `ls /usr/share/applications ~/.local/share/applications` minden appot `.desktop` fájlként listáz, és a Chrome-é a `google-chrome.desktop`.
3. Tedd össze a kettőt: `xdg-mime default google-chrome.desktop application/pdf`.

Az `xdg-mime query default application/pdf` megmutatja, mi van éppen beállítva.

### Disktree

Amikor megtelik a meghajtó, és fogalmad sincs, mi zabálja fel, indítsd el a [Disktree](https://github.com/tobi/disktree) appot az Omarchy menüből (`Super + Space`). Grafikus fa térképet mutat a saját könyvtáradról. A nagyobb blokkok több helyet foglalnak; lépj be a könyvtárakba a billentyűzettel vagy az egérrel, jelöld meg, minek kell mennie, és nézd át a kijelöléseidet, mielőtt bármit eltávolítasz. Futtasd a `disktree --disk` parancsot az egész lemez átvizsgálásához.

## Írás és iroda

### Plain

A [Plain](https://github.com/omacom/plain) az Omarchy saját pofonegyszerű szövegszerkesztője konfigurációs fájlokhoz, olyan megszokott billentyűkkel, mint a `Ctrl + S`, a `Ctrl + Z` és a `Ctrl + F`. Ez az alapértelmezett szerkesztő az új telepítéseken, így ez nyitja meg a konfigurációs és szöveges fájlokat, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

![A Plain egy Lua konfigurációs fájlt szerkeszt, az oldalsávban fájllistával](images/guis-plain.webp)

A Plaint a `Super + Shift + N` billentyűvel indítod, vagy _Text Editor_ néven az Omarchy menüből (`Super + Space`).

### Omawrite

Az [Omawrite](https://github.com/omacom-io/omawrite) az Omarchy saját pofonegyszerű Markdown íróappja. Nincsenek vaultok, nincsenek pluginek, csak te és a szavak.

Az Omawrite-ot a `Super + Shift + W` billentyűvel indítod.

### Obsidian

Az [Obsidian](https://obsidian.md/) egy ingyenes és rendkívül bővíthető jegyzetelő alkalmazás, amely egyszerű Markdown fájlokat használ tárolásra.

Az Obsidian minden célra ingyenes, beleértve a személyes, kereskedelmi és nonprofit használatot is. Kínál egy [kereskedelmi kiegészítőt is a szinkronizáláshoz](https://obsidian.md/sync) iOS-es és Androidos mobilappokkal (lásd az [árazást](https://obsidian.md/pricing)).

Az Obsidiant a `Super + Shift + O` billentyűvel indítod. Ha azt szeretnéd, hogy kövesse az Omarchy témádat, válaszd ki az Omarchy témát az appon belül az _Appearance > Themes_ alatt.

### LibreOffice

A [LibreOffice](https://www.libreoffice.org/) egy teljes irodai csomag szövegszerkesztővel, táblázatkezelővel, prezentációkkal, rajzalkalmazással és még sok mással. Kompatibilis a Microsoft Office fájljaival, így ez remek módja annak, hogy meg tudd nyitni azokat a Word-dokumentumokat.

A LibreOffice-t az Omarchy menüből indítod (`Super + Space`).

### Hype

A [Hype](https://github.com/omacom/hype) az Omarchy saját prezentációs appja. A prezentációd egyetlen Markdown fájl, mellette a képeivel és videóival: írj meg minden diát élő előnézet alatt, húzd a diákat sorrendbe, majd mutasd be teljes képernyőn, vagy exportáld PDF-be és PowerPointba. Még az Omarchy témádat is átveszi.

![A Hype egy diát szerkeszt, bal oldalt dia bélyegképekkel, az előnézet alatt pedig a dia Markdown szövegével](images/guis-hype.webp)

A Hype-ot az Omarchy menüből indítod (`Super + Space`). Nyomd meg benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

### Signed

A [Signed](https://github.com/omacom/signed) az Omarchy saját módja PDF-ek aláírására és kitöltésére. Tedd a mentett aláírásodat, szöveget és a mai dátumot bárhová egy oldalon, majd ments egy aláírt példányt az eredeti mellé. A módját lásd a [Filling out PDFs](21-filling-out-pdfs.md) fejezetben.

![A Signed egy bérleti szerződéssel, dátumokkal és aláírással kitöltve](images/guis-signed.webp)

A Signedet az Omarchy menüből indítod (`Super + Space`), vagy megnyitsz vele egy PDF-et a fájlkezelőből.

## Képek, videó és zene

### Omaview

Az [Omaview](https://github.com/omacom/omaview) az Omarchy saját képmegjelenítője és médialejátszója: egyetlen ablak a fotóidhoz, videóidhoz és zenéidhez. Nyiss meg egy fotót, és a nyílbillentyűk lépkednek a mappája többi része között, az `N` és a `P` bármihez megteszi ugyanezt, a `Ctrl + M` pedig az egész mappát rácsként mutatja. A HEIC, AVIF és JPEG XL fotókat is megjeleníti, és ott folytatja, ahol abbahagytad bármi hosszúban.

![Az Omaview képek mappáját mutatja bélyegképek rácsában](images/guis-omaview.webp)

Nyomd meg az `F` billentyűt a teljes képernyőhöz, az `E` billentyűt egy kép szerkesztéséhez az Omasnap appban vagy egy videó vágásához az Omacut appban, a `Ctrl + P` billentyűt egy kép nyomtatásához, és a `Delete` billentyűt egy fájl Kukába mozgatásához (a `Ctrl + Z` visszahozza). Nyomd meg benne a `?` billentyűt minden gyorsbillentyű megtekintéséhez.

Az Omaview-t _Media Viewer_ néven indítod az Omarchy menüből (`Super + Space`), vagy egyszerűen dupla kattintással egy képre, videóra vagy dalra a fájlkezelőben.

### Omacut

Az [Omacut](https://github.com/omacom-io/omacut) az Omarchy saját videóvágója. Amikor csak arra van szükséged, hogy levágd egy klip elejét és végét, veri egy teljes videószerkesztő elindítását.

Az Omacutot az Omarchy menüből indítod (`Super + Space`).

### Monologue

A [Monologue](https://github.com/omacom/monologue) az Omarchy saját webkamerás rögzítője. Válaszd ki egyszer a kamerádat és a mikrofonodat, majd nyomd meg a `Space` billentyűt a rögzítéshez, és újra a szüneteltetéshez és ugyanannak a felvételnek a folytatásához. Mindig a kamerád legmagasabb felbontásában rögzít, élő mikrofonszintmérővel, hogy ellenőrizhesd a szintjeidet, mielőtt elkezded.

Állítsd le a felvételt, és azonnal megnyílik egy beépített szerkesztőben. Kattints duplán egy klipre a felosztásához, húzd a fogantyúkat az egyes darabok vágásához, és távolítsd el azokat a részeket, amelyeket nem akarsz. Ezután mentsd el MP4-ként. Az eredeti felvételed megmarad, amíg el nem dobod, így mindig visszatérhetsz és másképp vághatod meg.

A Monologue-ot az Omarchy menüből indítod (`Super + Space`).

### Fantasi

A [Fantasi](https://github.com/omacom/fantasi) képeket, videoklipeket és dalokat készít a saját gépeden az Omarchy [helyi modelljeivel](32-ai.md#local-models). Írj le egy képet, és nézd, ahogy megjelenik, majd változtasd meg azzal, hogy elmondod, minek kell változnia.

![A Fantasi egy generált képet mutat, mellette korábbi eredményekkel](images/guis-fantasi.webp)

A Fantasit az Omarchy menüből indítod (`Super + Space`).

### Flowtunes

A [Flowtunes](https://github.com/omacom/flowtunes) végtelen zenét játszik az általad választott műfajban, a saját gépeden készítve a helyi zenemodellel.

![A Flowtunes egy lo-fi dallamot játszik hullámformával és lejátszásvezérlőkkel](images/guis-flowtunes.webp)

A Flowtunes-t az Omarchy menüből indítod (`Super + Space`).

## Megosztás és üzenetküldés

### LocalSend

A [LocalSend](https://localsend.org/) lehetővé teszi, hogy fájlokat küldj ugyanazon a hálózaton lévő, az appot futtató más eszközöknek, mint az Apple AirDropja. Viszont platformfüggetlen, így küldhetsz fájlokat Windowsra, macOS-re, Androidra, iOS-re és persze Linuxra, illetve fogadhatsz is róluk.

Megnyithatod a Share menüt a `Super + Ctrl + S` billentyűvel vagy az Omarchy menü _Trigger > Share_ pontja alatt. Négy lehetőséget ad:

- A **Clipboard** elküldi szöveges fájlként, amit másoltál. Remek arra, hogy egy linket vagy egy kódrészletet a telefonodra juttass anélkül, hogy magadnak e-maileznéd.
- A **File** megnyit egy fájlválasztót, ahol egyszerre többet is kiválaszthatsz.
- A **Folder** egy teljes könyvtárat küld el.
- A **Receive** megnyitja magát a LocalSendet, hogy egy másik eszköz küldhessen neked valamit.

Ugyanez a terminálból is működik az `omarchy share clipboard`, az `omarchy share file [path]` és az `omarchy share folder [path]` parancsokkal. Hagyd le az útvonalat, és megkapod a választót.

Közvetlenül a fájlkezelőből is küldhetsz: kattints jobb gombbal bármelyik kijelölésre a Filesban, és oszd meg a LocalSenddel.

Az Omarchy tűzfala alapból zárva van a LocalSend portját kivéve, így ez egy friss telepítésen azonnal működik. Lásd a [security](49-security.md) fejezetet.

### Signal

A [Signal](https://signal.org/) a végpontok közötti titkosított üzenetküldés úttörője, és remek kommunikációs lehetőség mindenkinek, aki inkább nem valamelyik nagy technológiai konglomerátumon keresztül menne.

A Signalt a `Super + Shift + G` billentyűvel indítod. Nem része az alaptelepítésnek, így amikor először megnyomod azt, az Omarchy felajánlja, hogy telepíti neked (az Omarchy menü _Install > Service_ pontja alatt is ott van).

## Segédprogramok és játékok

### Omacalc

Az [Omacalc](https://github.com/omacom-io/omacalc) az Omarchy saját számológépe, amely lebegő ablakban nyílik meg.

Az Omacalcot a `Super + Shift + Q` billentyűvel indítod (vagy a számológép billentyűvel, ha a billentyűzeteden van olyan).

### Aether

Az [Aether](https://github.com/bjarneo/aether) egy témázó alkalmazás, amely színeket tud kinyerni egy háttérképből, és azokat teljes, összefüggő témává tudja alakítani. Ez a legegyszerűbb módja annak, hogy [elkészítsd a saját témádat](43-making-your-own-theme.md).

Az Aethert az Omarchy menüből indítod (`Super + Space`).

### Game Vibes

A Game Vibes az Omarchy menüben (`Super + Space`) az a hely, ahol az Omarchy apró játékai élnek. Mindegyik egyetlen weboldal, amely követi a témádat:

![A Game Vibes indító a Cards játékkal kijelölve, és további játékokkal jobbra](images/guis-game-vibes.webp)

- A **Checkmate** egy 3D sakkjáték egy barát vagy a beépített ellenfél ellen.
- A **Cards** Klondike pasziánsz.
- A **Death Wish** egy pixelpontos platformjáték tíz szobával, tele tüskékkel és fűrészekkel.
- A **Neon Swarm** egy árkád lövöldözős játék.

A Game Vibes teljes képernyőn nyílik meg: a `Super + F` ablakká teszi, a `Super + W` pedig bezárja.

| Billentyű | Funkció |
| --- | --- |
| Nyilak és `Return` | Játék kiválasztása |
| `Esc` egy játék címképernyőjéről, vagy `Q`, miközben szünetel | Visszatérés a listához |
| `N` a listában | Új játék indítása az [agenteddel](32-ai.md) |
| `V` egy játékon | Megnyitása az agentcsevegéssel mellette, és élő munka folytatása rajta |

Azok a játékok, amelyeket egy agenttel készítesz, itt is megjelennek: válaszd a _Make something cool > Game_ lehetőséget az agentek paneljén, és írj le egyet, vagy nevezz meg egy játékot, amely már ott van a Game Vibesban, hogy tovább dolgozz rajta. Az agent átmásolja a `~/Games/vibes` helyre, ahol a tiéd, hogy megváltoztasd, és megnyitja, amikor elkészült. Ezt a másolatot magad is elkészítheted az `omarchy games vibes copy <game>` paranccsal.

Egy játék, amelyet valaki más oszt meg, témaként települ: válaszd az _Install > Gaming > Game Vibes_ lehetőséget, és illeszd be a git címét, vagy futtasd az `omarchy games vibes install <git-repo-url>` parancsot. A _Remove > Gaming_ újra kivesz egyet, az _Update > Game Vibes Games_ pedig lekéri az új verziókat. A játékok a three.js Omarchyval érkező példányát használják, így kapcsolat nélkül is játszanak.
