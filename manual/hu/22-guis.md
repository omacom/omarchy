# GUI-k

## Files

A Files (Folio) a grafikus fájlkezelő. A `Super + Shift + F` nyitja meg, a `Super + Shift + Alt + F` pedig abban a mappában nyitja meg, amelyben a terminálod éppen áll, ami rengeteg kattintást megspórol. A `Ctrl + L` segítségével beírhatsz egy útvonalat, és ha bármelyik fájlon `Space`-t nyomsz, teljes méretben megmutatja az előnézetét anélkül, hogy megnyitná.

Csatlakoztass egy USB-meghajtót vagy egy SD-kártyát, és automatikusan felcsatolódik, így egyszerűen megjelenik az oldalsávban. Bonyolultabb dolgokhoz — meghajtó formázásához, SMART-állapot ellenőrzéséhez, partíciók létrehozásához — indítsd el a _Disks_ alkalmazást az alkalmazásindítóból (`Super + Space`).

Egy titkosított meghajtó a csatlakoztatásakor kéri a jelszavát. Ha azt szeretnéd, hogy magától feloldódjon, adj hozzá egy kulcsfájlt a `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` paranccsal, és tedd azt a kulcsfájlt a `~/.config/omarchy/drive-keys/<UUID>` helyre, a titkosított partíció `lsblk -dno UUID /dev/sdX1` által kiírt UUID-járól elnevezve, és csak általad olvashatóan (`chmod 600`). Ha ez a kulcsfájl hiányzik vagy elutasítják, a rendszer a szokásos módon kéri a jelszót.

A dupla kattintás értelmes alapértelmezéseket követ: a képek, videók és zenék az Omaview-ban nyílnak meg, a PDF-ek a Document Viewerben, a Markdown az Omawrite-ban, az egyszerű szöveg pedig a szerkesztődben, a Plainben, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

## Disktree

Amikor a meghajtó megtelik, és fogalmad sincs, mi zabálja fel, indítsd el a [Disktree](https://github.com/tobi/disktree) alkalmazást az alkalmazásindítóból (`Super + Space`). Grafikus treemapet mutat a home mappádról. A nagyobb blokkok több helyet foglalnak; lépj be a mappákba billentyűzettel vagy egérrel, jelöld meg, minek kell mennie, és nézd át a kijelöléseidet, mielőtt bármit eltávolítanál. Futtasd a `disktree --disk` parancsot az egész lemez átvizsgálásához.

## Obsidian

Az [Obsidian](https://obsidian.md/) egy ingyenes és rendkívül bővíthető jegyzetelő alkalmazás, amely egyszerű Markdown-fájlokat használ tárolásra.

Az Obsidian minden célra ingyenes, beleértve a személyes, kereskedelmi és nonprofit használatot is.

Az Obsidian kínál egy [kereskedelmi kiegészítőt a szinkronizáláshoz](https://obsidian.md/sync) is iOS- és Android-mobilalkalmazásokkal. (https://obsidian.md/pricing).

Az Obsidiant a `Super + Shift + O` billentyűkombinációval indítod. A téma-szinkronizálás használatához a beállítások alatt ki kell választanod az `Omarchy` témát.

## Omawrite

Az [Omawrite](https://github.com/omacom-io/omawrite) az Omarchy saját, pofonegyszerű Markdown-író alkalmazása. Nincsenek vaultok, nincsenek pluginek, csak te és a szavak.

Az Omawrite-ot a `Super + Shift + W` billentyűkombinációval indítod.

## Plain

A [Plain](https://github.com/omacom/plain) az Omarchy saját, pofonegyszerű szövegszerkesztője konfigurációs fájlokhoz, olyan megszokott billentyűkkel, mint a `Ctrl + S`, a `Ctrl + Z` és a `Ctrl + F`. Új telepítéseken ez az alapértelmezett szerkesztő, így ez nyitja meg a konfigurációs és szöveges fájlokat, hacsak nem választasz másikat a _Setup > Defaults > Editor_ alatt.

A Plaint a `Super + Shift + N` billentyűkombinációval indítod, vagy _Text Editor_ néven az alkalmazásindítón keresztül (`Super + Space`).

## Fantasi

A [Fantasi](https://github.com/omacom/fantasi) képeket, videoklipeket és dalokat készít a saját gépeden az Omarchy [helyi modelljeivel](17-ai.md#local-models). Írj le egy képet, és figyeld, ahogy megjelenik, majd változtasd meg azzal, hogy elmondod, minek kellene változnia.

A Fantasit az alkalmazásindítón keresztül indítod (`Super + Space`).

## Flowtunes

A [Flowtunes](https://github.com/omacom/flowtunes) végtelen zenét játszik az általad választott műfajban, amelyet a helyi zenemodell készít a saját gépeden.

A Flowtunest az alkalmazásindítón keresztül indítod (`Super + Space`).

## Pinta

A [Pinta](https://www.pinta-project.com/) egy egyszerű képszerkesztő eszköz, amely remekül használható vágáshoz, átméretezéshez és más alapvető műveletekhez. Csak ne várj tőle Photoshop-alternatívát. De azért van benne Magic Wand és rétegek is!

A Pintát az alkalmazásindítón keresztül indítod (`Super + Space`).

## Aether

Az [Aether](https://github.com/bjarneo/aether) egy témázó alkalmazás, amely képes színeket kinyerni egy háttérképből, és azokat egy teljes, összefüggő témává alakítani. Ez a legegyszerűbb módja annak, hogy [elkészítsd a saját témádat](43-making-your-own-theme.md).

Az Aethert az alkalmazásindítón keresztül indítod (`Super + Space`).

## LocalSend

A [LocalSend](https://localsend.org/) lehetővé teszi, hogy fájlokat küldj ugyanazon a hálózaton lévő, az alkalmazást futtató más eszközökre, mint az Apple AirDropja. Viszont platformfüggetlen, így küldhetsz fájlokat Windowsra, macOS-re, Androidra, iOS-re és persze Linuxra, valamint fogadhatsz is onnan.

A Megosztás menüt a `Super + Ctrl + S` billentyűkombinációval, vagy az Omarchy menüben a _Trigger > Share_ alatt nyithatod meg. Négy lehetőséget kínál:

- **Clipboard** elküldi, amit másoltál, szöveges fájlként. Remek arra, hogy egy linket vagy egy kódrészletet a telefonodra juttass anélkül, hogy e-mailt küldenél magadnak.
- **File** megnyit egy fájlválasztót, ahol egyszerre többet is kiválaszthatsz.
- **Folder** egy teljes mappát küld el.
- **Receive** megnyitja magát a LocalSendet, hogy egy másik eszköz küldhessen neked valamit.

Ugyanez működik a terminálból is a `omarchy share clipboard`, a `omarchy share file [path]` és a `omarchy share folder [path]` paranccsal. Hagyd el az útvonalat, és megkapod a választót.

Közvetlenül a fájlkezelőből is küldhetsz: kattints jobb gombbal bármely kijelölésre a Filesban, és oszd meg a LocalSenddel.

Az Omarchy tűzfala alapértelmezetten zárva van, a LocalSend portját kivéve, így ez egy friss telepítésen azonnal működik. Lásd a [biztonság](48-security.md) fejezetet.

## LibreOffice

A [LibreOffice](https://www.libreoffice.org/) egy teljes irodai csomag szövegszerkesztővel, táblázatkezelővel, prezentációkészítővel, rajzolóalkalmazással és még sok mással. Kompatibilis a Microsoft Office fájljaival, így ez remek módja annak, hogy meg tudd nyitni azokat a Word-dokumentumokat.

A LibreOffice-t az alkalmazásindítón keresztül indítod (`Super + Space`).

## Hype

A [Hype](https://github.com/omacom/hype) az Omarchy saját, pofonegyszerű prezentációs alkalmazása. A prezentációd egyetlen Markdown-fájl, mellette a képeivel és videóival: írj meg minden diát egy élő előnézet alatt, húzd a diákat sorrendbe, majd mutasd be teljes képernyőn, vagy exportáld PDF-be és PowerPointba. Még az Omarchy témádat is átveszi.

A Hype-ot az alkalmazásindítón keresztül indítod (`Super + Space`). Nyomd meg benne a `?` billentyűt az összes gyorsbillentyű megtekintéséhez.

## Signed

A [Signed](https://github.com/omacom/signed) az Omarchy saját, pofonegyszerű módja PDF-ek aláírására és kitöltésére. Helyezd el a mentett aláírásodat, szöveget és a mai dátumot bárhová egy oldalon, majd ments egy aláírt példányt az eredeti mellé. A módját lásd a [PDF-ek kitöltése](27-filling-out-pdfs.md) fejezetben.

A Signedet az alkalmazásindítón keresztül indítod (`Super + Space`), vagy nyiss meg vele egy PDF-et a fájlkezelőből.

## Game Vibes

A Game Vibes, az alkalmazásindítóban (`Super + Space`), az a hely, ahol az Omarchy kis játékai élnek: a Checkmate, egy 3D-s sakkjáték egy barát vagy a beépített ellenfél ellen; a Cards, Klondike pasziánsz; a Death Wish, egy pixelpontos platformjáték tíz, tüskékkel és fűrészekkel teli szobával; és a Neon Swarm, egy árkád lövöldözős játék. Mindegyik egyetlen weboldal, amely követi a témádat. Válassz ki egyet a nyilakkal és az `Enter` billentyűvel, és térj vissza a listához az `Esc` billentyűvel egy játék címképernyőjéről, vagy a `Q` billentyűvel, amíg szünetel. Teljes képernyőn nyílik meg: a `Super + F` ablakká alakítja, a `Super + W` pedig bezárja. Nyomd meg az `N` billentyűt a listában, hogy új játékot indíts az ügynököddel, vagy a `V` billentyűt egy játékon, hogy az ügynökcsevegéssel mellette nyisd meg, és élőben dolgozz rajta tovább.

Az ügynökkel készített játékaid is itt jelennek meg: válaszd a _Make something cool → Game_ lehetőséget az ügynökök paneljén, és írj le egyet, vagy nevezz meg egy játékot, amely már a Game Vibesban van, hogy tovább dolgozz rajta. Az ügynök bemásolja a `~/Games/vibes` mappába, ahol a tiéd, megváltoztathatod, és megnyitja, amikor elkészült. Ezt a másolatot magad is elkészítheted az `omarchy games vibes copy <game>` paranccsal. Egy játék, amelyet valaki más oszt meg, úgy települ, mint egy téma: válaszd az _Install > Gaming > Game Vibes_ lehetőséget, és illeszd be a git-címét, vagy futtasd az `omarchy games vibes install <git-repo-url>` parancsot. A _Remove > Gaming_ ismét eltávolít egyet, az _Update > Game Vibes Games_ pedig lekéri az új verziókat. A játékok a three.js Omarchyval érkező példányát használják, így kapcsolat nélkül is játszhatók.

## Omacalc

Az [Omacalc](https://github.com/omacom-io/omacalc) az Omarchy saját, pofonegyszerű számológépe, amely lebegő ablakban nyílik meg.

Az Omacalcot a `Super + Shift + Q` billentyűkombinációval indítod (vagy a számológép billentyűvel, ha a billentyűzeteden van ilyen).

## Signal

A [Signal](https://signal.org/) az E2E-titkosított üzenetküldés úttörője, és remek kommunikációs lehetőség mindenkinek, aki inkább nem valamelyik nagy technológiai konglomerátumon keresztül szeretne kommunikálni.

A Signalt a `Super + Shift + G` billentyűkombinációval indítod. Nem része az alaptelepítésnek, így amikor először megnyomod ezt, az Omarchy felajánlja, hogy telepíti neked (az Omarchy menüben az _Install > Service_ alatt is megtalálod).

## Omaview

Az [Omaview](https://github.com/omacom/omaview) az Omarchy saját, pofonegyszerű képnézegetője és médialejátszója: egyetlen ablak a fotóidhoz, videóidhoz és zenéidhez. Nyiss meg egy fotót, és a nyílbillentyűk végiglépkednek a mappája többi részén, az `N` és a `P` ugyanezt teszi bármivel, a `Ctrl + M` pedig az egész mappát rácsként mutatja. HEIC, AVIF és JPEG XL fotókat is megjelenít, és minden hosszabb tartalomban ott folytatja, ahol abbahagytad.

Nyomd meg az `F` billentyűt a teljes képernyőhöz, az `E` billentyűt egy kép szerkesztéséhez az Omasnapban vagy egy videó vágásához az Omacutban, a `Ctrl + P` billentyűkombinációt egy kép nyomtatásához, a `Delete` billentyűt pedig egy fájl Kukába helyezéséhez (a `Ctrl + Z` visszahozza). Nyomd meg benne a `?` billentyűt az összes gyorsbillentyű megtekintéséhez.

Az Omaview-t _Media Viewer_ néven indítod az alkalmazásindítón keresztül (`Super + Space`), vagy egyszerűen kattints duplán egy képre, videóra vagy dalra a fájlkezelőben.

## Omacut

Az [Omacut](https://github.com/omacom-io/omacut) az Omarchy saját, pofonegyszerű videóvágója. Amikor csak egy klip elejét és végét kell levágnod, ez veri azt, hogy elindíts egy teljes videószerkesztőt.

Az Omacutot az alkalmazásindítón keresztül indítod (`Super + Space`).

## Monologue

A [Monologue](https://github.com/omacom/monologue) az Omarchy saját, pofonegyszerű webkamerás felvevője. Válaszd ki egyszer a kamerádat és a mikrofonodat, majd nyomd meg a `Space` billentyűt a felvételhez, és újra a szüneteltetéshez és ugyanazon felvétel folytatásához. Mindig a kamerád legmagasabb felbontásával rögzít, élő mikrofonmérővel, így még kezdés előtt ellenőrizheted a szinteket.

Állítsd le a felvételt, és azonnal megnyílik egy beépített szerkesztőben. Kattints duplán egy klipre a felosztásához, húzd a fogantyúkat az egyes darabok vágásához, és távolítsd el azokat a részeket, amelyeket nem akarsz. Ezután mentsd MP4-ként. Az eredeti felvételed megmarad, amíg el nem veted, így mindig visszatérhetsz, és másképp vághatod meg.

A Monologue-ot az alkalmazásindítón keresztül indítod (`Super + Space`).
