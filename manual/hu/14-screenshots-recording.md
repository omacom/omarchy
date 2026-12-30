# Képernyőképek és felvétel

Minden, amit a képernyőről lekaphatsz, a `Print Screen` billentyűn múlik. A billentyű önmagában képet készít, a módosítókkal pedig felvételt, színt vagy egy terület szövegét kaphatod meg. Ha a billentyűzeteden egyáltalán nincs `Print Screen` billentyű, a `Super + Ctrl + Alt + C` ugyanazt a képernyőképet készíti el, a `Super + Ctrl + C` pedig az egész készletet menüként nyitja meg.

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép |
| `Alt + Print Screen` | Képernyőfelvétel (vagy a futó felvétel leállítása) |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (újra megnyomva leáll) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése egy területről |
| `Super + Ctrl + C` | Rögzítés menü |
| `Super + Ctrl + .` | Kép vagy videó átkódolása |

## Képernyőképek

Nyomd meg a `Print Screen` billentyűt (vagy a `Super + Ctrl + Alt + C` kombinációt), és az Omasnap, az Omarchy képernyőkép-készítő eszköze még az átfedő felület megjelenése előtt rögzíti a fókuszban lévő monitort, így semmi sem mozdul el alattad, miközben célzol. Húzz ki egy szabad alakú területet, kattints egy ablakra a rögzítéséhez, vagy kattints üres területre az egész monitor rögzítéséhez. Nyomd meg az `S` billentyűt a rajzolás előtt görgethető terület rögzítéséhez. Meggondoltad magad? Nyomd meg újra ugyanazt a billentyűt az Omasnap bezárásához.

Miután kiválasztottál egy területet, az Omasnap menti a felvételt, a vágólapra másolja, és értesítést mutat a bélyegképével, ahogyan a mentett képernyőfelvétel is teszi. Válaszd az Open lehetőséget a mentett felvétel megtekintéséhez a képnézegetődben, vagy az Edit lehetőséget a jegyzetekkel való ellátásához.

A jegyzetszerkesztő tud nyilakat, vonalakat, alakzatokat, kiemeléseket, számozott jelölőket, szöveget és biztonságos kitakarást rajzolni. Tudja a kép egy részét körbevágni vagy kivágni, kinyerni a szövegét, és hátteret hozzáadni. A szerkesztőben nyomd meg a `Return` billentyűt a kész PNG másolásához és mentéséhez, a `Ctrl + C` billentyűkombinációt a mentés nélküli másoláshoz, vagy a `Ctrl + S` billentyűkombinációt a másolás nélküli mentéshez.

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek, például `screenshot-2026-08-13_14-22-05-firefox.png` néven. Állítsd be az `OMASNAP_SCREENSHOT_DIR` környezeti változót másik könyvtár használatához. Lásd [a GYIK](51-faq.md) részt arról, hová kell tenni a környezeti változókat. Az Omasnap létrehozza a könyvtárat, amikor menti az első felvételt. Állítsd be a `[output] autosave = false` értéket a `~/.config/omasnap/omasnap.conf` fájlban az automatikus mentés letiltásához; a felvételek ezután csak másolódnak, és 7 másodpercig megjelennek egy előnézetben, amelyet a rögzítés gombjával vagy a `Ctrl + P` billentyűkombinációval a képernyőn tarthatsz.

A terminálból az `omarchy screenshot` ugyanazt az átfedő felületet nyitja meg, és kiválaszthatod a kezdő módját: `omarchy capture screenshot region`, `windows`, `fullscreen` vagy `scroll`. A `copy` vagy `save` második argumentum a felvételt egyenesen az adott célhelyre küldi. A kimenet előtti szerkesztéshez használd az `omarchy screenshot --editor=overlay` parancsot teljes képernyős szerkesztőhöz, vagy az `omarchy screenshot --editor=window` parancsot külön ablakhoz.

### A választó vezérlése billentyűzetről

Amíg a kiválasztás látható, egyáltalán nem kell egeret használnod:

| Billentyű | Funkció |
| --- | -------- |
| `S` | Görgethető terület mód be-/kikapcsolása |
| `Super + Arrow keys` | Mozgás az ablakok között Ablak módban |
| `Return` | A kiemelt ablak rögzítése |
| `Ctrl + A` | A teljes fókuszban lévő monitor rögzítése |
| `R` | Az ebben a munkamenetben utoljára rajzolt terület visszaállítása |
| `Esc` | Az Omasnap bezárása |

Ezek a billentyűtársítások csak addig léteznek, amíg az Omasnap nyitva van, így nem ütközhetnek semmivel a saját konfigurációdban.

## Képernyőfelvétel

Az `Alt + Print Screen` megnyitja a _Trigger > Capture > Screenrecord_ menüt, amely megkérdezi, mit szeretnél a hangsávon: hang nélkül, asztali hang, asztali hang plusz mikrofon, vagy asztali hang plusz mikrofon plusz webkamera. Ez az utolsó csak akkor jelenik meg, ha tényleg van bedugott kamerád. Válassz egyet, és az Omarchy felvételválasztója lehetővé teszi terület húzását vagy ablakra vagy monitorra kattintást. A menü kihagyásához és hang nélküli azonnali felvételhez nyomd meg a `Super + Shift + Ctrl + Alt + C` billentyűkombinációt.

Az eredmény egy MP4 a `~/Videos` mappában, `screenrecording-2026-08-13_14-22-05.mp4` néven. Állítsd be az `OMARCHY_SCREENRECORD_DIR` változót ennek megváltoztatásához, de vedd figyelembe, hogy a képernyőkép-könyvtárral ellentétben ennek már léteznie kell, különben a felvétel nem hajlandó elindulni.

A felvétel a gpu-screen-recorder programon fut, amely a GPU-n kódol 60fps sebességgel, és ha kell, visszaesik a CPU-ra. Minden, ami nagyobb 4K-nál, 4K-ban rögzül, így a fájl mindenhol lejátszható. Azokon a GPU-kon, amelyeket nem támogat, például az Apple Silicon esetében, az Omarchy ehelyett a wf-recorder programmal rögzít.

Amíg rögzítesz, egy kis jelző jelenik meg a felső sávban. Kattints rá a leállításhoz. Leállíthatod az `Alt + Print Screen` újbóli megnyomásával is, vagy a _Trigger > Capture > Screenrecord_ alatt található _Stop Screenrecording_ bejegyzéssel, amely csak akkor jelenik meg, amíg ténylegesen rögzít valami.

A leállítás egy kis rendrakást végez, mielőtt átadná neked a fájlt: az első képkocka levágásra kerül, és ha van hang, a hangereje kiegyenlítődik (-14 LUFS értékre), és a legelső pattanás elnémul. Ezután megjelenik egy értesítés a felvétel bélyegképével. Válaszd az _Open_ lehetőséget a fájl lejátszásához az Omaview programban, vagy a _Cut_ lehetőséget a vágásához az Omacut programban.

### A webkamera-átfedés

Amikor webkamerával rögzítesz, a kamera rögzített, körbevágott álló ablakként jelenik meg annak a jobb alsó sarkában, amit rögzítesz. Ha valami fölött ül, amire szükséged van, menet közben átméretezheted:

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Super + Alt + [` | A webkamera-átfedés kisebbé tétele |
| `Super + Alt + ]` | A webkamera-átfedés nagyobbá tétele |

Három méret van (kicsi, közepes és nagy), és a gyorsbillentyűk lépegetnek közöttük. A közepes az alapértelmezett. Arányosak a felvétellel, így a kamera a képkocka ugyanakkora részét foglalja el, akár 1080p monitort, akár 6K monitort rögzítesz. És ha területet rögzítettél egész kijelző helyett, az átfedés annak a területnek a sarkához rögzül a monitoré helyett, így a felvételen belül marad.

Közvetlenül is meghívhatod az `omarchy capture webcam resize small` paranccsal, vagy a `reset` paranccsal a közepes mérethez való visszatéréshez.

## Képernyőd megosztása hívásban

Amikor megnyomod a megosztás gombot egy videóhívásban, legyen az Google Meet, Zoom, Teams vagy Slack a böngészőben vagy webalkalmazásként, az Omarchy megnyitja a saját választóját, és megkérdezi, mit lásson a másik fél. Követi a témádat, és minden választásról előnézetet mutat.

1. Kezdd el a megosztást a hívásból, ugyanúgy, ahogyan bármely más rendszeren tennéd.
2. Válaszd ki, mit szeretnél megosztani: az egyik képernyődet (ezen a lapon nyílik meg a választó), egyetlen ablakot, vagy egy kihúzott területet.
3. Kattints az előnézetre. Egy kattintás elég.

A megosztást magából a hívásból állítsd le.

Ugyanez a választó jelenik meg minden más alkalmazásnál is, amely a képernyőd rögzítését kéri.

## Szöveg, QR-kódok és színek

A `Super + Ctrl + Print Screen` kiválaszt egy területet, és a benne lévő szöveget a vágólapra teszi. Ezt a [szövegkinyerés](15-text-extraction-dictation.md#text-extraction) tárgyalja.

A _Trigger > Capture > QR Code_ ugyanezt a trükköt csinálja QR-kódokkal. Válaszd ki a kódot tartalmazó területet, és a dekódolt érték a vágólapra kerül. Csak QR-kódokat keres, más vonalkódokat nem.

A dekódolt érték a vágólapra kerül, és sehová máshová. Nem íródik ki, nincs benne az értesítésben, és nem marad meg a [vágólapelőzmények](11-unified-clipboard-history.md#clipboard-history) között. A QR-kódok rendszeresen hordoznak titkokat, mint például a kétfaktoros hitelesítés beállítási kódja, és nem akarod, hogy az egy naplóba kerüljön. A beillesztés továbbra is rendben működik.

A `Super + Print Screen` (vagy _Trigger > Capture > Color_) a kurzort pipettává változtatja. Kattints bármire a képernyőn, és a szín a vágólapra kerül. Nyomd meg újra a gyorsbillentyűt a választás nélküli kilépéshez.

## Átkódolás megosztás előtt

Egy 4K képernyőfelvétel vagy egy nyers HEIC a telefonodról gyakran túl nagy ahhoz, hogy csak úgy elküldd. A `Super + Ctrl + .` (vagy _Trigger > Transcode_) ezt megoldja. Fuzzy fájlválasztót kínál a `~/Pictures` és `~/Videos` felett, majd formátumot és méretet kér.

A képek jpg vagy png formátumba kerülnek magas, közepes vagy alacsony minőségben, amelyek a szélességet 3160, 2160 és 1080 pixelben maximalizálják. A videók mp4 vagy animált gif formátumba kerülnek 4k, 1080p vagy 720p felbontásban. Az átalakított fájl az eredeti mellé íródik a felbontással a nevében (`demo-1080p.mp4`), és az útvonal fájl URI-ként másolódik a vágólapra, így közvetlenül beillesztheted egy olyan alkalmazásba, amely elfogadja a fájlok behúzását.

Terminálból is működik, ha már tudod, mit szeretnél: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Van még az `omarchy transcode ascii` is, amely egy képet ASCII-ábrává alakít. Az leginkább az [arculatépítés](42-branding.md) miatt van.

## Elküldése valahová

Ha megvan a fájl, a `Super + Ctrl + S` megnyitja a Share menüt, és elküldi egy másik eszközre a hálózatodon a LocalSend segítségével. Lásd erről a [LocalSend](20-guis.md#localsend) részt.
