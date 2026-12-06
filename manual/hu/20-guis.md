# Asztali alkalmazások

Ezek azok a grafikus alkalmazások, amelyek az Omarchyval érkeznek azokhoz a dolgokhoz, amelyeket inkább nem terminálban intéznél. A legtöbb az Omarchy menüből indul (`Super + Space`, majd kezd el gépelni a nevét), és azoknak, amelyeket naponta használsz, saját gyorsbillentyűjük is van. A böngészőknek [külön fejezetük](18-browsers.md) van, ahogy a [webalkalmazásoknak](19-web-apps.md) és a [terminálos alkalmazásoknak](29-tuis.md) is.

## Fájlok és lemezek

### Files

A Files (Folio) a grafikus fájlkezelő. A `Super + Shift + F` nyitja meg, a `Super + Shift + Alt + F` pedig abban a könyvtárban nyitja meg, amelyben a terminálod éppen áll, ami rengeteg kattintást megspórol. A `Ctrl + L` segítségével beírhatsz egy elérési utat, és bármelyik fájlon a `Space` megnyomása teljes méretben megmutatja az előnézetét anélkül, hogy megnyitná azt.

![A Files a Pictures mappát mutatja oszlopokban, a kijelölt kép előnézetével és részleteivel](images/guis-folio.webp)

Dugj be egy USB-meghajtót vagy egy SD-kártyát, és automatikusan csatolódik, így egyszerűen megjelenik az oldalsávban. Bármi komolyabbhoz — meghajtó formázásához, SMART-állapot ellenőrzéséhez, partíciók létrehozásához — indítsd el a _Disks_ alkalmazást az Omarchy menüből (`Super + Space`). A SMART a meghajtó saját állapotjelentése.

Egy titkosított meghajtó a jelszavát kéri, amikor bedugják. Hogy egyedül oldja fel magát:

1. Adj hozzá egy kulcsfájlt a `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` paranccsal.
2. Keresd meg a titkosított partíció UUID-jét a `lsblk -dno UUID /dev/sdX1` paranccsal.
3. Tedd a kulcsfájlt a `~/.config/omarchy/drive-keys/<UUID>` helyre, csak általad olvashatóan (`chmod 600`).

Ha ez a kulcsfájl hiányzik vagy elutasításra kerül, a rendszer a szokásos módon kéri a jelszót.

A dupla kattintás ésszerű alapértelmezéseket követ: a képek, videók és zenék az Omaviewban, a PDF-ek a Document Viewerben, a Markdown az Omawrite-ban, az egyszerű szöveg pedig a szerkesztődben nyílik meg, ami a Plain, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

#### Más számítógépek, hálózati megosztások és telefonok

A [Tailscale](36-networking.md#tailscale) hálózatodon lévő gépek maguktól megjelennek a Files oldalsávjában, és SFTP-n keresztül nyílnak meg. Ez a legegyszerűbb módja annak, hogy elérd a saját számítógépeidet.

Egy Windows-megosztáshoz vagy egy NAS-hoz először egy parancs kell a terminálban. Az Omarchyval érkezik minden, ami a csatolásukhoz kell, de a Filesban nincs erre gomb:

```
gio mount smb://nas.local/photos
```

Felhasználónevet és jelszót kér, ha a megosztás kéri őket. A megosztás ezután mappaként jelenik meg a `/run/user/$UID/gvfs/` alatt, amelyet megnyithatsz a Filesban a `Ctrl + L` megnyomásával és az elérési út beírásával, és rögzítheted a `Ctrl + P` billentyűvel, hogy legközelebb egy kattintás legyen. Az NFS ugyanígy működik az `nfs://server/path` formával. A `gio mount -u smb://nas.local/photos` leválasztja.

Egy Android telefon ugyanígy működik USB-kábelen keresztül. Állítsd a telefont _File transfer_ módra, amikor megkérdezi, mire való a kábel, majd futtasd a `gio mount -li` parancsot a címének megnézéséhez (ez `mtp://` kezdetű), csatold azt a `gio mount` paranccsal, és a tárhelye ugyanabban a mappában jelenik meg.

Az iPhone-ok kábelen keresztül nem támogatottak. Használj helyette [LocalSend](#localsend) alkalmazást, amely bármelyik telefonnal működik ugyanazon a Wi-Fi-n, és egyáltalán nem kell hozzá kábel.

#### Fájl megnyitása másik alkalmazásban

Ha egy fájlt nem az alapértelmezett alkalmazással akarsz megnyitni, kattints rá jobb gombbal a Filesban (vagy nyomd meg az `Alt + Enter` billentyűkombinációt), és válaszd ki, hogy másik alkalmazással nyitod meg.

A böngésződet, a terminálodat és a szerkesztődet a _Setup > Defaults_ alatt választhatod ki az Omarchy menüben, és minden alkalmazás ezt a választást követi.

Minden más fájltípusnál a terminálból változtatod meg az alapértelmezést. Tegyük fel, hogy a PDF-eket a Chrome-ban akarod megnyitni a Document Viewer helyett:

1. Kérdezd meg, milyen fájltípusról van szó: az `xdg-mime query filetype ~/Documents/report.pdf` az `application/pdf` választ adja.
2. Keresd meg az alkalmazás nevét: az `ls /usr/share/applications ~/.local/share/applications` minden alkalmazást `.desktop` fájlként sorol fel, a Chrome-é pedig a `google-chrome.desktop`.
3. Tedd össze a kettőt: `xdg-mime default google-chrome.desktop application/pdf`.

Az `xdg-mime query default application/pdf` megmutatja, mi van éppen beállítva.

### Disktree

Amikor a meghajtó megtelik, és fogalmad sincs, mi zabálja fel, indítsd el a [Disktree](https://github.com/tobi/disktree) alkalmazást az Omarchy menüből (`Super + Space`). A saját könyvtárad grafikus fatérképét mutatja meg. A nagyobb blokkok több helyet foglalnak; járj be könyvtárakat a billentyűzettel vagy az egérrel, jelöld meg, minek kell mennie, és nézd át a kijelöléseidet, mielőtt bármit törölnél. Futtasd a `disktree --disk` parancsot az egész lemez átvizsgálásához.

## Írás és iroda

### Plain

A [Plain](https://github.com/omacom/plain) az Omarchy saját, pofonegyszerű szövegszerkesztője config fájlokhoz, olyan megszokott billentyűkkel, mint a `Ctrl + S`, a `Ctrl + Z` és a `Ctrl + F`. Új telepítéseken ez az alapértelmezett szerkesztő, így ez nyitja meg a config és szöveges fájlokat, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

![A Plain egy Lua config fájlt szerkeszt, az oldalsávban fájllistával](images/guis-plain.webp)

A Plaint a `Super + Shift + N` billentyűkombinációval indítod, vagy _Text Editor_ néven az Omarchy menüből (`Super + Space`).

### Omawrite

Az [Omawrite](https://github.com/omacom-io/omawrite) az Omarchy saját, pofonegyszerű Markdown íróalkalmazása. Nincsenek vaultok, nincsenek pluginek, csak te és a szavak.

Az Omawrite-ot a `Super + Shift + W` billentyűkombinációval indítod.

### Obsidian

Az [Obsidian](https://obsidian.md/) ingyenes és nagymértékben bővíthető jegyzetelő alkalmazás, amely egyszerű Markdown fájlokat használ tárolásra.

Az Obsidian minden célra ingyenes, beleértve a személyes, kereskedelmi és nonprofit használatot is. Kínál továbbá egy [kereskedelmi kiegészítőt a szinkronizáláshoz](https://obsidian.md/sync) iOS-es és Androidos mobilalkalmazásokkal (lásd az [árazást](https://obsidian.md/pricing)).

Az Obsidiant a `Super + Shift + O` billentyűkombinációval indítod. Hogy kövesse az Omarchy témádat, válaszd ki az Omarchy témát az alkalmazáson belül az _Appearance > Themes_ alatt.

### LibreOffice

A [LibreOffice](https://www.libreoffice.org/) teljes irodai csomag szövegszerkesztővel, táblázatkezelővel, prezentációkkal, rajzolóalkalmazással és még sok mással. Kompatibilis a Microsoft Office fájljaival, így remek módja annak, hogy meg tudd nyitni azokat a Word-dokumentumokat.

A LibreOffice-t az Omarchy menüből indítod (`Super + Space`).

### Hype

A [Hype](https://github.com/omacom/hype) az Omarchy saját prezentációs alkalmazása. A prezentációd egyetlen Markdown fájl, mellette a képeivel és videóival: minden diát egy élő előnézet alatt írj meg, húzd a diákat sorrendbe, majd mutasd be teljes képernyőn, vagy exportáld PDF-be és PowerPointba. Még az Omarchy témádat is átveszi.

![A Hype egy diát szerkeszt, bal oldalt dia-miniatűrökkel, az előnézet alatt pedig a dia Markdownjával](images/guis-hype.webp)

A Hype-ot az Omarchy menüből indítod (`Super + Space`). Nyomd meg benne a `?` billentyűt az összes gyorsbillentyű megnézéséhez.

### Signed

A [Signed](https://github.com/omacom/signed) az Omarchy saját módja PDF-ek aláírására és kitöltésére. Helyezd el a mentett aláírásodat, szöveget és a mai dátumot bárhová egy oldalon, majd ments egy aláírt másolatot az eredeti mellé. A hogyanját lásd a [PDF-ek kitöltése](21-filling-out-pdfs.md) fejezetben.

![A Signed egy bérleti szerződéssel, dátumokkal és aláírással kitöltve](images/guis-signed.webp)

A Signedet az Omarchy menüből indítod (`Super + Space`), vagy nyiss meg vele egy PDF-et a fájlkezelőből.

## Képek, videó és zene

### Omaview

Az [Omaview](https://github.com/omacom/omaview) az Omarchy saját képnézegetője és médialejátszója: egyetlen ablak a fotóidhoz, videóidhoz és zenéidhez. Nyiss meg egy fotót, és a nyílbillentyűk végiglépkednek a mappája többi elemén, az `N` és a `P` ugyanezt teszi bármivel, a `Ctrl + M` pedig az egész mappát rácsként mutatja meg. HEIC, AVIF és JPEG XL fotókat is megmutat, és ott folytatja, ahol abbahagytad bármi hosszút.

![Az Omaview egy képeket tartalmazó mappát mutat miniatűrök rácsában](images/guis-omaview.webp)

Nyomd meg az `F` billentyűt a teljes képernyőhöz, az `E` billentyűt egy kép szerkesztéséhez az Omasnapban vagy egy videó megvágásához az Omacutban, a `Ctrl + P` billentyűkombinációt egy kép nyomtatásához, és a `Delete` billentyűt egy fájl Kukába helyezéséhez (a `Ctrl + Z` visszahozza). Nyomd meg benne a `?` billentyűt az összes gyorsbillentyű megnézéséhez.

Az Omaview-t _Media Viewer_ néven indítod az Omarchy menüből (`Super + Space`), vagy egyszerűen kattints duplán egy képre, videóra vagy dalra a fájlkezelőben.

### Omacut

Az [Omacut](https://github.com/omacom-io/omacut) az Omarchy saját videóvágója. Amikor csak egy klip elejét és végét kell levágnod, veri egy teljes videószerkesztő beindítását.

Az Omacutot az Omarchy menüből indítod (`Super + Space`).

### Monologue

A [Monologue](https://github.com/omacom/monologue) az Omarchy saját webkamera-rögzítője. Válaszd ki egyszer a kamerádat és a mikrofonodat, majd nyomd meg a `Space` billentyűt a rögzítéshez, és újra ugyanannak a felvételnek a szüneteltetéséhez és folytatásához. Mindig a kamerád legmagasabb felbontásában rögzít, élő mikrofonszintmérővel, hogy kezdés előtt ellenőrizhesd a szinteket.

Állítsd le a felvételt, és azonnal megnyílik egy beépített szerkesztőben. Kattints duplán egy klipre a kettévágásához, húzd a fogantyúkat az egyes darabok megvágásához, és távolítsd el azokat a részeket, amelyeket nem akarsz. Ezután mentsd el MP4-ként. Az eredeti felvételed megmarad, amíg el nem dobod, így mindig visszatérhetsz, és másképp vághatod meg.

A Monologue-ot az Omarchy menüből indítod (`Super + Space`).

### Pinta

A [Pinta](https://www.pinta-project.com/) egyszerű képszerkesztő eszköz, amely remek vágáshoz, átméretezéshez és más alapvető műveletekhez. Csak ne várj tőle Photoshop-alternatívát. De azért van benne Magic Wand és rétegek is!

A Pintát az Omarchy menüből indítod (`Super + Space`).

### Fantasi

A [Fantasi](https://github.com/omacom/fantasi) képeket, videóklipeket és dalokat készít a saját gépeden az Omarchy [helyi modelljeivel](32-ai.md#local-models). Írj le egy képet, és nézd, ahogy megjelenik, majd változtasd meg azzal, hogy megmondod, minek kell változnia.

![A Fantasi egy generált képet mutat, oldalt lefelé a korábbi eredményekkel](images/guis-fantasi.webp)

A Fantasit az Omarchy menüből indítod (`Super + Space`).

### Flowtunes

A [Flowtunes](https://github.com/omacom/flowtunes) végtelen zenét játszik az általad választott műfajban, amelyet a saját gépeden készít a helyi zenemodell.

![A Flowtunes egy lo-fi dallamot játszik hullámformával és lejátszási vezérlőkkel](images/guis-flowtunes.webp)

A Flowtunes-t az Omarchy menüből indítod (`Super + Space`).

## Megosztás és üzenetküldés

### LocalSend

A [LocalSend](https://localsend.org/) lehetővé teszi, hogy fájlokat küldj ugyanazon a hálózaton lévő, az alkalmazást futtató más eszközökre, mint az Apple AirDropja. Viszont platformfüggetlen, így fájlokat küldhetsz Windowsra, macOS-re, Androidra, iOS-re és persze Linuxra, és fogadhatsz is róluk.

A Share menüt a `Super + Ctrl + S` billentyűkombinációval, vagy az Omarchy menüben a _Trigger > Share_ alatt nyithatod meg. Négy lehetőséget kínál:

- **Clipboard** szöveges fájlként küldi el, bármit is másoltál. Remek arra, hogy egy linket vagy egy részletet a telefonodra juttass anélkül, hogy e-mailt küldenél magadnak.
- **File** megnyit egy fájlválasztót, ahol egyszerre többet is kiválaszthatsz.
- **Folder** egy teljes könyvtárat küld el.
- **Receive** megnyitja magát a LocalSendet, hogy egy másik eszköz küldhessen neked valamit.

Ugyanez működik a terminálból is az `omarchy share clipboard`, az `omarchy share file [path]` és az `omarchy share folder [path]` paranccsal. Hagyd el az elérési utat, és megkapod a választót.

Közvetlenül a fájlkezelőből is küldhetsz: kattints jobb gombbal bármilyen kijelölésre a Filesban, és oszd meg a LocalSenddel.

Az Omarchy tűzfala alapértelmezés szerint zárva van a LocalSend portjának kivételével, így ez egy friss telepítésen azonnal működik. Lásd a [biztonság](49-security.md) fejezetet.

### Signal

A [Signal](https://signal.org/) a végpontok közötti titkosított üzenetküldés úttörője, és remek kommunikációs lehetőség mindenkinek, aki inkább nem valamelyik nagy technológiai konglomerátumon keresztül intézné.

A Signalt a `Super + Shift + G` billentyűkombinációval indítod. Nem része az alaptelepítésnek, így amikor először megnyomod ezt, az Omarchy felajánlja, hogy telepíti neked (az Omarchy menüben az _Install > Service_ alatt is ott van).

## Segédprogramok és játékok

### Omacalc

Az [Omacalc](https://github.com/omacom-io/omacalc) az Omarchy saját számológépe, amely lebegő ablakban nyílik meg.

Az Omacalcot a `Super + Shift + Q` billentyűkombinációval indítod (vagy a számológép billentyűvel, ha a billentyűzeteden van olyan).

### Aether

Az [Aether](https://github.com/bjarneo/aether) témázó alkalmazás, amely színeket tud kinyerni egy háttérképből, és teljes, összefüggő témává tudja alakítani őket. Ez a legegyszerűbb módja annak, hogy [elkészítsd a saját témádat](43-making-your-own-theme.md).

Az Aethert az Omarchy menüből indítod (`Super + Space`).

### Game Vibes

A Game Vibes az Omarchy menüben (`Super + Space`) az a hely, ahol az Omarchy apró játékai élnek. Mindegyik egyetlen weboldal, amely követi a témádat:

![A Game Vibes indító a Cards kiválasztva, jobbra további játékokkal](images/guis-game-vibes.webp)

- **Checkmate** 3D sakkjáték egy barát vagy a beépített ellenfél ellen.
- **Cards** Klondike pasziánsz.
- **Death Wish** pixeltökéletes platformjáték tíz, tüskékkel és fűrészekkel teli szobával.
- **Neon Swarm** arcade lövöldözős játék.

A Game Vibes teljes képernyőn nyílik meg: a `Super + F` ablakká teszi, a `Super + W` pedig bezárja.

| Billentyű | Funkció |
| --- | --- |
| Nyilak és `Return` | Játék kiválasztása |
| `Esc` egy játék címképernyőjéről, vagy `Q`, miközben szünetel | Visszatérés a listához |
| `N` a listában | Új játék indítása az [agenteddel](32-ai.md) |
| `V` egy játékon | Megnyitása úgy, hogy az agent chat mellette van, és élőben tovább dolgozhatsz rajta |

Azok a játékok is itt jelennek meg, amelyeket egy agenttel készítesz: válaszd az _Make something cool > Game_ lehetőséget az agents panelen, és írj le egyet, vagy nevezz meg egy játékot, amely már a Game Vibesban van, hogy tovább dolgozz rajta. Az agent bemásolja a `~/Games/vibes` mappába, ahol a tiéd, megváltoztathatod, és megnyitja, amikor elkészült. Ezt a másolatot magad is elkészítheted az `omarchy games vibes copy <game>` paranccsal.

Egy játék, amelyet valaki más oszt meg, úgy települ, mint egy téma: válaszd az _Install > Gaming > Game Vibes_ lehetőséget, és illeszd be a git címét, vagy futtasd az `omarchy games vibes install <git-repo-url>` parancsot. A _Remove > Gaming_ megint kivesz egyet, az _Update > Game Vibes Games_ pedig lekéri az új verziókat. A játékok a three.js Omarchyval érkező másolatát használják, így kapcsolat nélkül is játszhatók.
