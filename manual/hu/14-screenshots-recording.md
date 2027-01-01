# Képernyőképek és felvétel

Minden, amit le tudsz szedni a képernyőről, a `Print Screen` billentyűn lóg. A billentyű önmagában képet készít, a módosítók pedig felvételt, színt vagy egy terület szövegét adják. Ha a billentyűzeteden egyáltalán nincs `Print Screen` billentyű, a `Super + Ctrl + Alt + C` ugyanazt a képernyőképet készíti el, a `Super + Ctrl + C` pedig az egész készletet megnyitja menüként.

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép |
| `Alt + Print Screen` | Képernyőfelvétel (vagy a futó felvétel leállítása) |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (nyomd meg újra a leállításhoz) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése egy területről |
| `Super + Ctrl + C` | Rögzítési menü |
| `Super + Ctrl + .` | Kép vagy videó átkódolása |

## Képernyőképek

Nyomd meg a `Print Screen` billentyűt (vagy a `Super + Ctrl + Alt + C` kombinációt), és az Omasnap, az Omarchy képernyőkép-készítő eszköze még az átfedő felület megjelenése előtt rögzíti a fókuszált monitort, így semmi sem mozdul el alattad, miközben célzol. Húzz ki egy szabad alakú területet, kattints egy ablakra a rögzítéséhez, vagy kattints üres területre az egész monitor rögzítéséhez. Görgethető terület rögzítéséhez rajzolás előtt nyomd meg az `S` billentyűt. Meggondoltad magad? Nyomd meg újra ugyanazt a billentyűt az Omasnap bezárásához.

Miután kiválasztottál egy területet, az Omasnap elmenti a felvételt, a vágólapra másolja, és értesítést jelenít meg a bélyegképével, ahogyan egy elmentett képernyőfelvétel is teszi. Válaszd a Megnyitás lehetőséget a mentett kép képnézegetőben való megtekintéséhez, vagy a Szerkesztés lehetőséget a feliratozásához.

A feliratszerkesztő tud nyilakat, vonalakat, alakzatokat, kiemeléseket, számozott jelölőket, szöveget és biztonságos kitakarásokat rajzolni. Ki is tud vágni vagy kivágni a kép egy részét, ki tudja nyerni a szövegét, és hátteret tud hozzáadni. A szerkesztőben nyomd meg a `Return` billentyűt a kész PNG másolásához és mentéséhez, a `Ctrl + C` kombinációt a mentés nélküli másolásához, vagy a `Ctrl + S` kombinációt a másolás nélküli mentéséhez.

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek, például `screenshot-2026-08-13_14-22-05-firefox.png` néven. Másik könyvtár használatához állítsd be az `OMASNAP_SCREENSHOT_DIR` környezeti változót. A környezeti változók helyéről lásd [a GYIK-et](51-faq.md). Az Omasnap az első kép mentésekor létrehozza a könyvtárat. Az automatikus mentés kikapcsolásához állítsd be az `[output] autosave = false` értéket a `~/.config/omasnap/omasnap.conf` fájlban; a felvételek ilyenkor csak másolódnak, és 7 másodpercig megjelennek egy előnézetben, amelyet a rögzítés gombjával vagy a `Ctrl + P` kombinációval a képernyőn tarthatsz.

Terminálból az `omarchy screenshot` ugyanazt az átfedő felületet nyitja meg, és kiválaszthatod a kezdő módját: `omarchy capture screenshot region`, `windows`, `fullscreen` vagy `scroll`. A `copy` vagy `save` második argumentum a képet egyenesen az adott célra küldi. Ha kimenet előtt szerkeszteni szeretnél, használd az `omarchy screenshot --editor=overlay` parancsot teljes képernyős szerkesztőhöz, vagy az `omarchy screenshot --editor=window` parancsot külön ablakhoz.

### A választó kezelése billentyűzetről

Amíg a kijelölés látható, egyáltalán nem kell egeret használnod:

| Billentyű | Funkció |
| --- | -------- |
| `S` | Görgethető terület mód be- és kikapcsolása |
| `Super + Arrow keys` | Mozgás az ablakok között Ablak módban |
| `Return` | A kiemelt ablak rögzítése |
| `Ctrl + A` | A teljes fókuszált monitor rögzítése |
| `R` | Az ebben a munkamenetben utoljára rajzolt terület visszaállítása |
| `Esc` | Az Omasnap bezárása |

Ezek a billentyűk csak amíg az Omasnap nyitva van, addig léteznek, így nem ütközhetnek semmivel a saját konfigurációdban.

## Képernyőfelvétel

Az `Alt + Print Screen` megnyitja a _Trigger > Capture > Screenrecord_ menüt, amely megkérdezi, mit szeretnél a hangsávra: hang nélkülit, asztali hangot, asztali hangot plusz mikrofont, vagy asztali hangot plusz mikrofont plusz webkamerát. Ez az utolsó csak akkor jelenik meg, ha tényleg van csatlakoztatott kamerád. Válassz egyet, és az Omarchy felvételválasztója lehetővé teszi terület kihúzását vagy ablakra vagy monitorra kattintást. A menü kihagyásához és a hang nélküli felvétel azonnali indításához nyomd meg a `Super + Shift + Ctrl + Alt + C` kombinációt.

Az eredmény egy MP4 a `~/Videos` mappában, `screenrecording-2026-08-13_14-22-05.mp4` néven. Ennek megváltoztatásához állítsd be az `OMARCHY_SCREENRECORD_DIR` változót, de vedd figyelembe, hogy a képernyőkép-könyvtárral ellentétben ennek már léteznie kell, különben a felvétel nem hajlandó elindulni.

A felvétel a gpu-screen-recorder programon fut, amely a GPU-n kódol 60fps sebességgel, és ha kell, visszaesik a CPU-ra. Minden 4K-nál nagyobb felvétel 4K-ban készül, így a fájl mindenhol lejátszható. Azokon a GPU-kon, amelyeket nem támogat, például az Apple Silicon GPU-in, az Omarchy helyette a wf-recorder programmal rögzít.

Felvétel közben egy kis jelző jelenik meg a felső sávban. A leállításhoz kattints rá. Leállíthatod az `Alt + Print Screen` újbóli megnyomásával is, vagy a _Trigger > Capture > Screenrecord_ alatt található _Stop Screenrecording_ bejegyzéssel, amely csak akkor jelenik meg, amikor tényleg folyik felvétel.

A leállítás egy kis rendrakást végez, mielőtt átadná a fájlt: levágja az első képkockát, és ha van hang, kiegyenlíti a hangerejét (-14 LUFS értékre), és elnémítja a legeslegelején lévő pattanást. Ezután megjelenik egy értesítés a felvételből származó bélyegképpel. Válaszd az _Open_ lehetőséget a fájl Omaview programban való lejátszásához, vagy a _Cut_ lehetőséget az Omacut programban való megvágásához.

### Látható gyorsbillentyűk

Képernyős bemutatót készítesz? Kapcsold be a _Trigger > Toggle > Visible Hotkeys On_ lehetőséget (vagy futtasd az `omarchy toggle visible-hotkeys` parancsot), és minden megnyomott gyorsbillentyű billentyűsorként jelenik meg a képernyőn. Csak a `Super`, `Ctrl` vagy `Alt` billentyűt tartalmazó kombinációk jelennek meg, soha nem az, amit begépelsz, így jelszó nem kerülhet a felvételre. Az ugyanott található _Visible Hotkeys Off_ ismét kikapcsolja.

### A webkamera átfedő ablaka

Amikor webkamerával rögzítesz, a kamera rögzített, körbevágott álló ablakként jelenik meg a rögzített kép jobb alsó sarkában. Ha olyasmi fölött van, amire szükséged van, menet közben átméretezheted:

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Super + Alt + [` | A webkamera átfedő ablakának kisebbre állítása |
| `Super + Alt + ]` | A webkamera átfedő ablakának nagyobbra állítása |

Három méret van (kicsi, közepes és nagy), és a gyorsbillentyűk ezek között léptetnek. A közepes az alapértelmezett. A méretek arányosak a felvétellel, így a kamera a képkocka ugyanakkora részét foglalja el, akár 1080p-s, akár 6K-s monitort rögzítesz. És ha egész kijelző helyett területet rögzítettél, az átfedő ablak annak a területnek a sarkához igazodik a monitoré helyett, így a képen belül marad.

Közvetlenül is meghívhatod az `omarchy capture webcam resize small` paranccsal, vagy a `reset` paranccsal visszatérhetsz a közepes mérethez.

## Képernyő megosztása hívásban

Amikor megnyomod a megosztás gombot egy videóhívásban, legyen az Google Meet, Zoom, Teams vagy Slack a böngészőben vagy webalkalmazásként, az Omarchy megnyitja a saját választóját, és megkérdezi, mit lásson a másik fél. Követi a témádat, és minden választásról előnézetet mutat.

1. Indítsd el a megosztást a hívásból, ugyanúgy, ahogyan bármely más rendszeren tennéd.
2. Válaszd ki, mit szeretnél megosztani: az egyik képernyődet (a választó ezen a lapon nyílik meg), egyetlen ablakot, vagy egy kihúzott területet.
3. Kattints az előnézetre. Egy kattintás elég.

A megosztást magából a hívásból állítsd le.

Ugyanez a választó jelenik meg minden más alkalmazásnál is, amely a képernyőd rögzítését kéri.

## Szöveg, QR-kódok és színek

A `Super + Ctrl + Print Screen` kijelöl egy területet, és a benne lévő szöveget a vágólapra teszi. Ezt a [szövegkinyerés](15-text-extraction-dictation.md#text-extraction) tárgyalja.

A _Trigger > Capture > QR Code_ ugyanezt a trükköt csinálja QR-kódokkal. Jelöld ki a kódot tartalmazó területet, és a dekódolt érték a vágólapra kerül. Csak QR-kódokat keres, más vonalkódokat nem.

A dekódolt érték a vágólapra kerül, és sehová máshová. Nem kerül kiírásra, nincs benne az értesítésben, és nem marad meg a [vágólap-előzményekben](11-unified-clipboard-history.md#clipboard-history). A QR-kódok rendszeresen hordoznak titkokat, például a kétfaktoros hitelesítés beállítási kódját, és nem akarod, hogy az naplóba kerüljön. A beillesztés továbbra is rendben működik.

A `Super + Print Screen` (vagy a _Trigger > Capture > Color_) pipettává alakítja a kurzort. Kattints bármire a képernyőn, és a szín a vágólapra kerül. Nyomd meg újra a gyorsbillentyűt, ha választás nélkül szeretnél visszalépni.

## Átkódolás megosztás előtt

Egy 4K-s képernyőfelvétel vagy egy nyers HEIC a telefonodról gyakran túl nagy ahhoz, hogy csak úgy elküldd. A `Super + Ctrl + .` (vagy a _Trigger > Transcode_) ezt megoldja. Homályos fájlválasztót kínál a `~/Pictures` és a `~/Videos` fölött, majd megkérdezi a formátumot és a méretet.

A képek jpg vagy png formátumba mennek magas, közepes vagy alacsony minőségben, amelyek 3160, 2160 és 1080 pixelben korlátozzák a szélességet. A videók mp4 vagy animált gif formátumba mennek 4k, 1080p vagy 720p felbontásban. Az átalakított fájl az eredeti mellé íródik, a nevében a felbontással (`demo-1080p.mp4`), és az elérési útja fájl-URI-ként a vágólapra másolódik, így közvetlenül beillesztheted egy fájlok ejtését fogadó alkalmazásba.

Terminálból is működik, ha már tudod, mit szeretnél: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Van `omarchy transcode ascii` is, amely képet alakít ASCII-művészetté. Az leginkább [arculathoz](42-branding.md) való.

### Felskálázás és átírás

Két további parancs [helyi modelleket](32-ai.md#local-models) használ, így semmi sem hagyja el a gépedet:

- Az `omarchy media upscale photo.png --5k` nagyobbra állít egy képet, és az eredeti mellé menti. Először állítsd be a modellt az `omarchy models use best upscale` paranccsal.
- Az `omarchy media transcribe meeting.m4a` kiírja, amit egy felvételen vagy videóban mondanak, az `omarchy media transcribe talk.mp4 -o talk.srt` pedig feliratot készít. Először állítsd be a modellt az `omarchy models use best voice` paranccsal.

## Elküldés valahová

Miután megvan a fájl, a `Super + Ctrl + S` megnyitja a Megosztás menüt, és LocalSend segítségével elküldi a hálózatodon lévő másik eszközre. Erről lásd a [LocalSend](20-guis.md#localsend) leírását.
