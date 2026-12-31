# Képernyőképek és felvétel

Minden, amit le tudsz szedni a képernyőről, a `Print Screen` billentyűn lóg. Maga a billentyű önmagában képet készít, a módosítókkal pedig felvételt, színt vagy egy területen belüli szöveget rögzítesz. Ha a billentyűzeteden egyáltalán nincs `Print Screen` billentyű, a `Super + Ctrl + Alt + C` ugyanazt a képernyőképet készíti el, a `Super + Ctrl + C` pedig az egész készletet menüként nyitja meg.

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép |
| `Alt + Print Screen` | Képernyőfelvétel (vagy a futó felvétel leállítása) |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (üsd le újra a leállításhoz) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése egy területről |
| `Super + Ctrl + C` | Rögzítési menü |
| `Super + Ctrl + .` | Kép vagy videó átkódolása |

## Képernyőképek

Üsd le a `Print Screen` billentyűt (vagy a `Super + Ctrl + Alt + C` kombinációt), és az Omasnap, az Omarchy képernyőkép-készítő eszköze rögzíti a fókuszban lévő monitort, mielőtt megjelenne a fedőfelülete, így semmi sem mozdul el alattad, miközben célzol. Húzz ki egy szabad formájú területet, kattints egy ablakra a rögzítéséhez, vagy kattints szabad területre az egész monitor rögzítéséhez. Nyomd meg az `S` billentyűt rajzolás előtt, ha görgethető területet akarsz rögzíteni. Meggondoltad magad? Üsd le újra ugyanazt a billentyűt az Omasnap elvetéséhez.

Miután kijelöltél egy területet, az Omasnap menti a felvételt, a vágólapra másolja, és értesítést jelenít meg a bélyegképével, ahogyan egy mentett képernyőfelvétel is teszi. Válaszd a Megnyitás lehetőséget, hogy megnézd a mentett felvételt a képnézegetődben, vagy a Szerkesztés lehetőséget a feliratozásához.

A feliratozó szerkesztővel nyilakat, vonalakat, alakzatokat, kiemeléseket, számozott jelölőket, szöveget és biztonságos kitakarásokat rajzolhatsz. A kép egy részét le is vághatja vagy kivághatja, kinyerheti a szövegét, és hátteret adhat hozzá. A szerkesztőben nyomd meg a `Return` billentyűt a kész PNG másolásához és mentéséhez, a `Ctrl + C` kombinációt a mentés nélküli másolásához, vagy a `Ctrl + S` kombinációt a másolás nélküli mentéséhez.

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek, olyan névvel, mint a `screenshot-2026-08-13_14-22-05-firefox.png`. Állítsd be az `OMASNAP_SCREENSHOT_DIR` környezeti változót, ha másik könyvtárat akarsz használni. Lásd [a GYIK-et](51-faq.md) arról, hová kell tenni a környezeti változókat. Az Omasnap létrehozza a könyvtárat, amikor menti az első felvételt. Állítsd be az `[output] autosave = false` értéket a `~/.config/omasnap/omasnap.conf` fájlban az automatikus mentés letiltásához; a felvételek ilyenkor csak a vágólapra kerülnek, és 7 másodpercig megjelennek egy előnézetben, amelyet a rögzítés gombjával vagy a `Ctrl + P` kombinációval tarthatsz a képernyőn.

Terminálból az `omarchy screenshot` ugyanazt a fedőfelületet nyitja meg, és kiválaszthatod a kezdő módját: `omarchy capture screenshot region`, `windows`, `fullscreen` vagy `scroll`. A `copy` vagy `save` második argumentum egyenesen az adott célra küldi a felvételt. Ha szerkeszteni akarsz a kimenet előtt, használd az `omarchy screenshot --editor=overlay` parancsot a teljes képernyős szerkesztőhöz, vagy az `omarchy screenshot --editor=window` parancsot egy külön ablakhoz.

### A választó vezérlése billentyűzetről

Amíg a kijelölés látható, egyáltalán nem kell egeret használnod:

| Billentyű | Funkció |
| --- | -------- |
| `S` | Görgethető terület mód kapcsolása |
| `Super + Arrow keys` | Mozgás az ablakok között Ablak módban |
| `Return` | A kiemelt ablak rögzítése |
| `Ctrl + A` | A teljes fókuszban lévő monitor rögzítése |
| `R` | Az ebben a munkamenetben utoljára rajzolt terület visszaállítása |
| `Esc` | Az Omasnap elvetése |

Ezek a hozzárendelések csak addig léteznek, amíg az Omasnap nyitva van, így nem ütközhetnek semmivel a saját konfigurációdban.

## Képernyőfelvétel

Az `Alt + Print Screen` megnyitja a _Trigger > Rögzítés > Képernyőfelvétel_ menüt, amely megkérdezi, mit akarsz a hangsávra: semmilyen hangot, asztali hangot, asztali hangot plusz mikrofont, vagy asztali hangot plusz mikrofont plusz webkamerát. Ez utóbbi csak akkor jelenik meg, ha tényleg van bedugott kamerád. Válassz ki egyet, és az Omarchy felvételválasztója lehetővé teszi, hogy elhúzz egy területet, vagy rákattints egy ablakra vagy monitorra. Ha ki akarod hagyni a menüt, és azonnal hang nélkül akarsz felvenni, üsd le a `Super + Shift + Ctrl + Alt + C` kombinációt.

Az eredmény egy MP4 a `~/Videos` mappában, `screenrecording-2026-08-13_14-22-05.mp4` néven. Állítsd be az `OMARCHY_SCREENRECORD_DIR` változót ennek megváltoztatásához, de vedd figyelembe, hogy a képernyőkép-könyvtárral ellentétben ennek már léteznie kell, különben a felvétel nem hajlandó elindulni.

A felvétel a gpu-screen-recorder programon fut, amely a GPU-n kódol 60fps sebességgel, és ha kell, visszaesik a CPU-ra. Minden, ami nagyobb, mint 4K, 4K-ban lesz rögzítve, így a fájl mindenhol lejátszható. Azokon a GPU-kon, amelyeket nem támogat, például az Apple Silicon gépein, az Omarchy helyette a wf-recorder programmal rögzít.

Amíg felveszel, egy kis jelző jelenik meg a felső sávban. Kattints rá a leállításhoz. Leállíthatod az `Alt + Print Screen` ismételt lenyomásával is, vagy a _Trigger > Rögzítés > Képernyőfelvétel_ alatt található _Képernyőfelvétel leállítása_ bejegyzéssel, amely csak akkor jelenik meg, amikor tényleg folyik egy felvétel.

A leállítás végez egy kis rendrakást, mielőtt átadná neked a fájlt: levágja az első képkockát, és ha van hang, kiegyenlíti a hangerejét (-14 LUFS szintre), és elnémítja a pattogást egészen az elején. Ezután megjelenik egy értesítés a felvételből származó bélyegképpel. Válaszd a _Megnyitás_ lehetőséget a fájl lejátszásához az Omaview programban, vagy a _Vágás_ lehetőséget a megvágásához az Omacut programban.

### Látható gyorsbillentyűk

Képernyővideót készítesz? Kapcsold be a _Trigger > Kapcsoló > Látható gyorsbillentyűk be_ lehetőséget (vagy futtasd az `omarchy toggle visible-hotkeys` parancsot), és minden lenyomott gyorsbillentyű billentyűsorként jelenik meg a képernyőn. Csak a `Super`, `Ctrl` vagy `Alt` billentyűket tartalmazó kombinációk jelennek meg, soha nem az, amit gépelsz, így egy jelszó nem kerül bele a felvételbe. Ugyanott a _Látható gyorsbillentyűk ki_ kapcsolja ki újra.

### A webkamera-fedvény

Amikor webkamerával veszel fel, a kamera rögzített, levágott portréablakként jelenik meg a felvett tartalom jobb alsó sarkában. Ha éppen eltakar valamit, amire szükséged van, menet közben átméretezheted:

| Gyorsbillentyű | Funkció |
| ------ | -------- |
| `Super + Alt + [` | A webkamera-fedvény kisebbé tétele |
| `Super + Alt + ]` | A webkamera-fedvény nagyobbá tétele |

Három méret van (kicsi, közepes és nagy), és a gyorsbillentyűk ezek között léptetnek. A közepes az alapértelmezett. Arányosak a felvétellel, így a kamera a képkocka ugyanakkora részét foglalja el, akár 1080p monitorról, akár 6K monitorról veszel fel. És ha egy területet vettél fel egy egész kijelző helyett, a fedvény annak a területnek a sarkához igazodik a monitoré helyett, így a felvételen belül marad.

Közvetlenül is meghívhatod az `omarchy capture webcam resize small` paranccsal, vagy a `reset` segítségével térhetsz vissza a közepes mérethez.

## Képernyőd megosztása hívásban

Amikor megnyomod a megosztás gombot egy videóhívásban, legyen az Google Meet, Zoom, Teams vagy Slack a böngészőben vagy webalkalmazásként, az Omarchy megnyitja a saját választóját, és megkérdezi, mit lásson a másik fél. Követi a témádat, és minden választásról előnézetet mutat.

1. Indítsd el a megosztást a hívásból, ugyanúgy, ahogyan bármely más rendszeren tennéd.
2. Válaszd ki, mit akarsz megosztani: az egyik képernyődet (ezen a lapon nyílik meg a választó), egyetlen ablakot, vagy egy általad kihúzott területet.
3. Kattints az előnézetre. Egy kattintás elég.

A megosztást magából a hívásból állítsd le.

Ugyanez a választó jelenik meg minden más alkalmazásnál is, amely a képernyőd rögzítését kéri.

## Szöveg, QR-kódok és színek

A `Super + Ctrl + Print Screen` kijelöl egy területet, és a benne lévő szöveget a vágólapra teszi. Ezt a [szövegkinyerés](15-text-extraction-dictation.md#text-extraction) tárgyalja.

A _Trigger > Rögzítés > QR-kód_ ugyanezt a trükköt csinálja QR-kódokkal. Jelöld ki a kódot tartalmazó területet, és a dekódolt érték a vágólapra kerül. Csak QR-kódokat keres, más vonalkódokat nem.

A dekódolt érték a vágólapra kerül, és sehová máshová. Nem kerül nyomtatásra, nincs benne az értesítésben, és nem marad meg a [vágólap-előzményekben](11-unified-clipboard-history.md#clipboard-history). A QR-kódok rendszeresen hordoznak titkokat, például a kétfaktoros hitelesítés beállítási kódját, és nem akarod, hogy az egy naplóba kerüljön. A beillesztés továbbra is rendben működik.

A `Super + Print Screen` (vagy a _Trigger > Rögzítés > Szín_) a kurzort pipettává változtatja. Kattints bármire a képernyőn, és a szín a vágólapra kerül. Nyomd meg újra a gyorsbillentyűt, hogy választás nélkül kilépj.

## Átkódolás megosztás előtt

Egy 4K-s képernyőfelvétel vagy egy nyers HEIC a telefonodról gyakran túl nagy ahhoz, hogy csak úgy elküldd. A `Super + Ctrl + .` (vagy a _Trigger > Átkódolás_) ezt megoldja. Egy fuzzy fájlválasztót kínál a `~/Pictures` és `~/Videos` felett, majd rákérdez a formátumra és a méretre.

A képek jpg vagy png formátumba kerülnek magas, közepes vagy alacsony minőségben, amelyek a szélességet 3160, 2160, illetve 1080 képpontban maximalizálják. A videók mp4 vagy animált gif formátumba kerülnek 4k, 1080p vagy 720p felbontásban. Az átalakított fájl az eredeti mellé íródik, a felbontással a nevében (`demo-1080p.mp4`), és az elérési út fájl-URI-ként a vágólapra másolódik, így közvetlenül beillesztheted egy olyan alkalmazásba, amely elfogadja a fájlok behúzását.

Terminálból is működik, ha már tudod, mit akarsz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ott van az `omarchy transcode ascii` is, amely egy képet ASCII művészetté alakít. Az leginkább [márkázáshoz](42-branding.md) való.

## Elküldése valahová

Miután megvan a fájl, a `Super + Ctrl + S` megnyitja a Megosztás menüt, és elküldi egy másik eszközre a hálózatodon a LocalSend segítségével. Lásd a [LocalSend](20-guis.md#localsend) részt erről.
