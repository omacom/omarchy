# Képernyőképek és felvétel

Minden, amit le lehet kapni a képernyőről, a Print Screen billentyűn lóg. A billentyű önmagában képet készít, a módosítókkal pedig felvételt, színt vagy egy régióban lévő szöveget kapsz. Ha a billentyűzeteden egyáltalán nincs Print Screen billentyű, a `Super + Ctrl + Alt + C` ugyanazt a képernyőképet készíti el, a `Super + Ctrl + C` pedig az egész készletet menüként nyitja meg.

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép |
| `Alt + Print Screen` | Képernyőfelvétel (vagy a futó felvétel leállítása) |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (újabb megnyomásra leáll) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése egy régióból |
| `Super + Ctrl + C` | Rögzítés menü |
| `Super + Ctrl + .` | Kép vagy videó átkódolása |

## Képernyőképek

Nyomd meg a `Print Screen` billentyűt (vagy a `Super + Ctrl + Alt + C` kombinációt), és az Omasnap még azelőtt rögzíti a fókuszban lévő monitort, hogy megjelenne a saját rátéte, így semmi nem mozdul el alattad, miközben célzol. Húzz egy szabad formájú régiót, kattints egy ablakra annak rögzítéséhez, vagy kattints üres területre az egész monitor rögzítéséhez. Gördülő régió rögzítéséhez nyomd meg az `S` billentyűt a rajzolás előtt. Meggondoltad magad? Nyomd meg újra ugyanazt a billentyűt az Omasnap bezárásához.

Miután kiválasztottál egy területet, az Omasnap menti a felvételt, a vágólapra másolja, és értesítést jelenít meg a bélyegképével, ahogy egy mentett képernyőfelvétel is teszi. Válaszd az Open lehetőséget a mentett kép megtekintéséhez a képnézegetődben, vagy az Edit lehetőséget a feliratozásához.

A feliratozó szerkesztővel nyilakat, vonalakat, alakzatokat, kiemeléseket, számozott jelölőket, szöveget és biztonságos kitakarásokat rajzolhatsz; levághatsz vagy kivághatsz egy részt a képből; OCR-rel felismertetheted a szövegét; és hátteret adhatsz hozzá. A szerkesztőben nyomd meg az `Enter` billentyűt a kész PNG másolásához és mentéséhez, a `Ctrl + C` kombinációt a mentés nélküli másolásához, vagy a `Ctrl + S` kombinációt a másolás nélküli mentéséhez.

A mentett képernyőképek alapértelmezetten a `~/Pictures/Screenshots` mappába kerülnek, például ilyen névvel: `screenshot-2026-08-13_14-22-05-firefox.png`. Másik könyvtár használatához állítsd be az `OMASNAP_SCREENSHOT_DIR` változót — lásd [a GYIK-ot](46-faq.md) arról, hova kell tenni a munkamenet környezeti változóit. Az Omasnap az első kép mentésekor létrehozza a könyvtárat. Az automatikus mentés kikapcsolásához állítsd be a `[output] autosave = false` értéket a `~/.config/omasnap/omasnap.conf` fájlban; a felvételek ilyenkor csak a vágólapra kerülnek, és 7 másodpercig megjelennek egy előnézetben, amelyet a rögzítés gombjával vagy a `Ctrl + P` kombinációval a képernyőn tarthatsz.

Terminálból az `omarchy screenshot` ugyanazt a rátétet nyitja meg, és kiválaszthatod a kezdő módját: `omarchy capture screenshot region`, `windows`, `fullscreen` vagy `scroll`. A `copy` vagy `save` második argumentum a képet egyenesen az adott célra küldi. Ha a kimenet előtt szerkeszteni szeretnél, használd az `omarchy screenshot --editor=overlay` parancsot teljes képernyős szerkesztőhöz, vagy az `omarchy screenshot --editor=window` parancsot külön ablakhoz.

### A választó kezelése billentyűzetről

Amíg a kiválasztás fent van, egyáltalán nem kell egeret használnod:

| Billentyű | Funkció |
| --- | -------- |
| `S` | Gördülő régió mód be- és kikapcsolása |
| `Super + Arrow keys` | Mozgás az ablakok között Ablak módban |
| `Return` | A kiemelt ablak rögzítése |
| `Ctrl + A` | A teljes fókuszban lévő monitor rögzítése |
| `R` | Az ebben a munkamenetben utoljára rajzolt régió visszaállítása |
| `Esc` | Az Omasnap bezárása |

Ezek a billentyűkötések csak addig léteznek, amíg az Omasnap nyitva van, így nem ütközhetnek semmivel a saját konfigurációdban.

## Képernyőfelvétel

Az `Alt + Print Screen` megnyitja a _Trigger > Capture > Screenrecord_ menüt, amely megkérdezi, mit szeretnél a hangsávra: hangot semmit, asztali hangot, asztali hangot és mikrofont, vagy asztali hangot, mikrofont és webkamerát. Ez utóbbi csak akkor jelenik meg, ha ténylegesen van csatlakoztatott kamerád. Válassz egyet, és az Omarchy felvételválasztója lehetővé teszi, hogy régiót húzz, vagy ablakra, illetve monitorra kattints. A menü kihagyásához és az azonnali, hang nélküli felvételhez nyomd meg a `Super + Shift + Ctrl + Alt + C` kombinációt.

A felvétel a gpu-screen-recorder programmal fut, amely a GPU-n kódol 60fps sebességgel, és ha kell, visszaesik a CPU-ra. Minden, ami nagyobb 4K-nál, 4K-ban kerül felvételre, így a fájl mindenhol lejátszható. Azokon a GPU-kon, amelyeket nem támogat, például az Apple Silicon gépein, az Omarchy helyette a wf-recorder programmal rögzít. Az eredmény egy MP4 a `~/Videos` mappában, például ezzel a névvel: `screenrecording-2026-08-13_14-22-05.mp4`. Ennek megváltoztatásához állítsd be az `OMARCHY_SCREENRECORD_DIR` változót — de vedd figyelembe, hogy a képernyőképek könyvtárával ellentétben ennek már léteznie kell, különben a felvétel nem hajlandó elindulni.

Felvétel közben egy kis jelző jelenik meg a sávban. A leállításhoz kattints rá. Leállíthatod az `Alt + Print Screen` újbóli megnyomásával is, vagy a _Trigger > Capture > Screenrecord_ alatt található _Stop Screenrecording_ bejegyzéssel, amely csak akkor jelenik meg, amikor ténylegesen fut felvétel.

A leállítás egy kis rendrakást is végez, mielőtt átadná neked a fájlt: az első képkockát levágja, és ha van hang, azt -14 LUFS értékre normalizálja, a PipeWire rögzítés legelején lévő pattogást pedig elnémítja. Ezután megjelenik egy értesítés a felvételből származó bélyegképpel. Válaszd az _Open_ lehetőséget a fájl lejátszásához az Omaview programban, vagy a _Cut_ lehetőséget a megvágásához az Omacut programban.

### A webkamerás rátét

Amikor webkamerával rögzítesz, a kamera rögzített, levágott portréablakként jelenik meg annak a jobb alsó sarkában, amit éppen rögzítesz. Ha valami fölött ül, amire szükséged van, menet közben átméretezheted:

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Super + Alt + [` | A webkamerás rátét kisebbé tétele |
| `Super + Alt + ]` | A webkamerás rátét nagyobbá tétele |

Három méret van — kicsi, közepes és nagy —, és a gyorsbillentyűk ezek között léptetnek. A közepes az alapértelmezett. Arányosak a felvétellel, így a kamera a képkocka ugyanakkora részét foglalja el, akár 1080p monitort, akár 6K monitort rögzítesz. Ha pedig régiót rögzítettél egy teljes kijelző helyett, a rátét annak a régiónak a sarkához horgonyzódik a monitoré helyett, így a felvételen belül marad.

Közvetlenül is meghívhatod az `omarchy-capture-webcam-resize small` paranccsal, vagy a `reset` argumentummal a közepes mérethez való visszatéréshez.

## Szöveg, QR-kódok és színek

A `Super + Ctrl + Print Screen` kiválaszt egy régiót, és OCR-rel a vágólapra teszi a szövegét. Ezt rendesen lefedi a [Szövegkinyerés és diktálás](11-text-extraction-dictation.md) fejezet.

A _Trigger > Capture > QR Code_ ugyanezt a trükköt csinálja QR-kódokkal. Válaszd ki a kódot tartalmazó régiót, és a dekódolt érték a vágólapra kerül. Csak QR-kódokat keres — a sűrű képernyőtartalom egyébként hajlamos tévesen vonalkódnak látszani. Érdemes tudni: a dekódolt érték a vágólapra kerül, és sehova máshova. Nem jelenik meg kinyomtatva, nincs benne az értesítésben, és érzékenyként van megjelölve, így nem ragad bent a [vágólapelőzményekben](08-unified-clipboard-history.md). A QR-kódok rendszeresen hordoznak titkokat — például egy 2FA beállítási kód mögötti `otpauth://` URI-t —, és nem akarod, hogy az egy naplóban kössön ki. A beillesztés továbbra is remekül működik.

A `Super + Print Screen` (vagy a _Trigger > Capture > Color_) a kurzort pipettává alakítja. Kattints bármire a képernyőn, és a szín a vágólapra kerül. Nyomd meg újra a gyorsbillentyűt a kiválasztás nélküli kilépéshez.

## Átkódolás megosztás előtt

Egy 4K képernyőfelvétel vagy egy nyers HEIC a telefonodról gyakran túl nagy ahhoz, hogy csak úgy elküldd. A `Super + Ctrl + .` (vagy a _Trigger > Transcode_) ezt megoldja. Fuzzy fájlválasztót kínál a `~/Pictures` és a `~/Videos` fölött, majd formátumot és méretet kér.

A képek jpg vagy png formátumba mennek magas, közepes vagy alacsony minőségben, amelyek 3160, 2160 és 1080 pixelben korlátozzák a szélességet. A videók mp4 vagy animált gif formátumba mennek 4k, 1080p vagy 720p felbontásban. Az átkódolt fájl az eredeti mellé kerül a felbontással a nevében — `demo-1080p.mp4` —, és az elérési útja fájl URI-ként a vágólapra másolódik, így közvetlenül beillesztheted egy fájldobást fogadó alkalmazásba.

Terminálból is működik, ha már tudod, mit akarsz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Van egy `omarchy transcode ascii` parancs is, amely képet alakít ASCII művészetté — az főleg a [brandinghez](41-branding.md) való.

## Elküldés valahová

Ha megvan a fájl, a `Super + Ctrl + S` megnyitja a Share menüt, és LocalSend segítségével elküldi a hálózatodon lévő másik eszközre. Erről lásd a [GUI-kat](22-guis.md).
