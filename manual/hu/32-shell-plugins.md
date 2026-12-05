# Shell-bővítmények

Az Omarchy asztal egyetlen, hosszú életű Quickshell folyamatként fut, amelynek neve `omarchy-shell`, és szinte minden, amit a képernyőn látsz, egy bővítmény ezen belül. A sáv egy bővítmény. Ugyanígy a róla lenyíló panelek, a teljes képernyős fedőrétegek, például az emoji-választó és a vágólapkezelő, maga az Omarchy menü, a zárolási képernyő, a polkit párbeszédablak, valamint a felhasználói felület nélküli szolgáltatások is, amelyek figyelik az akkumulátorodat, és éjszaka melegebbé teszik a képernyődet.

Ez nem csupán implementációs részlet. Ez azt jelenti, hogy az asztal egyes részeit kikapcsolhatod, lecserélheted, vagy sajátot írhatsz helyettük anélkül, hogy az Omarchy forráskódjának egyetlen sorához is hozzá kellene nyúlnod.

Az első féltől származó bővítmények az Omarchy részeként érkeznek, és a `$OMARCHY_PATH/shell/plugins/` könyvtárban találhatók. Minden, amit te magad adsz hozzá — a saját kísérleteid, vagy valami, amit a GitHubon találtál — a `~/.config/omarchy/plugins/` könyvtárban él. A rendszer indításkor mindkettőt ugyanúgy fedezi fel, de a beépítettek megbízható shell-felületeket kapnak, míg a harmadik féltől származó bővítmények korlátozott felületet kapnak, amely csak a saját szolgáltatásukra és életciklusukra terjed ki. A beépítettek klónjai csak az eredeti viselkedéshez szükséges, forrásspecifikus konfigurációs és UI-hívásokat tartják meg.

## A meglévő bővítmények megtekintése

```
omarchy plugin list
```

Ez kiír minden felfedezett bővítményt az azonosítójával, azzal, hogy engedélyezve van-e, hogy első vagy harmadik féltől származik-e, a típusaival és a megjelenített nevével együtt. Add hozzá a `--json` kapcsolót, ha valami másnak akarod továbbadni.

A bővítményazonosítók névtérbe vannak szervezve. A beépítettek mind `omarchy.` előtaggal kezdődnek — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — és ez a névtér fenntartott, így egy harmadik féltől származó bővítmény soha nem igényelheti magának.

## Be- és kikapcsolásuk

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Vagy használd a menüt: a _Setup > Plugins_ menüpontban Enable, Disable, Add, Clone és Remove műveletek találhatók, mindegyikhez egy választóval, amely csak azokat a bővítményeket kínálja fel, amelyeknek az adott műveletnél értelmük van.

Az engedélyezett állapot a `~/.config/omarchy/shell.json` fájlban tárolódik, és a szabály kissé eltér a kétféle bővítménynél. Egy harmadik féltől származó bővítmény pontosan akkor van engedélyezve, ha az azonosítója valahol szerepel abban a fájlban — egy sávelrendezési bejegyzésként, a `plugins[]` egyik elemeként, vagy `bar.id` értékként. Azok az első féltől származó bővítmények, amelyek nem sávwidgetek, fordítva működnek: alapértelmezés szerint be vannak kapcsolva, és csak akkor kapcsolnak ki, ha szerepelnek a `disabledPlugins[]` listában.

A teljes sávbővítménynek egyáltalán nincs kikapcsolt állapota. Mindig pontosan egy sáv van, így egy másikat engedélyezve cserélheted le. A sávwidgetek elhelyezését [a felső sáv](05-the-top-bar.md) ismerteti.

## Bővítmény hozzáadása gitből

Egy harmadik féltől származó bővítmény egyszerűen egy git-tárház, amelynek gyökerében egy `manifest.json` található.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Mielőtt bármit tenne, egyértelműen közli veled, hogy a bővítmények tetszőleges, sandbox nélküli kódként futnak a hosszú életű shell-folyamatodon belül, megmutatja az URL-t, és megerősítést kér tőled. Vedd ezt komolyan. A harmadik féltől származó bővítmények felülete nem teszi közvetlenül elérhetővé a hitelesítési szolgáltatásokat, és egy csere-sáv csak korlátozott képességeket kap a beállított, nem hitelesítési UI-hoz. A vizuális bővítmények továbbra is megosztják a shell QML-jelenetét, és végigjárhatják a szokásos szülőobjektumokat, miközben minden bővítménykód mindazzal a hozzáféréssel fut, amit a felhasználói fiókod elérhet. A hitelesítési állapotot külön védi az, hogy ezeket a szolgáltatásokat az elérhető gazdaobjektum-gráfon kívül tartja. Csak olyan tárházakat adj hozzá, amelyeket hajlandó vagy futtatni, és olvasd el őket, mielőtt engedélyezed őket.

Egy csere-sáv képes megjeleníteni a telepített widgeteket, de a szolgáltatáshoz kötött, harmadik féltől származó widgetek ott csökkentett funkcionalitással működhetnek, mert a sáv nem kérheti el egy másik bővítmény élő szolgáltatásobjektumát. Válts vissza a beépített `omarchy.bar` bővítményre, ha egy ilyen widgetnek szüksége van a hozzá tartozó szolgáltatásra.

Ezután a tárházat egy átmeneti könyvtárba klónozza, érvényesíti a manifestet, elutasítja a telepítést, ha egy másik bővítmény már magának igényelte azt az azonosítót, majd áthelyezi a `~/.config/omarchy/plugins/<id>/` könyvtárba. `--enable` nélkül megkérdezi, be akarod-e kapcsolni most, és mondhatsz nemet, hogy előbb elolvasd a kódot. Ha meg akarod mondani, hová kerüljön egy sávwidget, adj meg neki egy elhelyezést — `--section tray`, `--index 2`, vagy `--before`/`--after` egy másik widgethez viszonyítva —, ami azonnal bekapcsolja ott, minden további kérdés nélkül. Soha nem futtat semmit a bővítményből, nem hajt végre telepítési hookot, és soha nem kér sudo jogosultságot — fájlokat klónoz, ellenőrzi a manifestet, és IPC-n keresztül átbillent egy bitet.

A frissítés ugyanennek a checkoutnak a fast-forward pull művelete:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Azonosító nélkül minden git által kezelt bővítményedet frissíti. Alkalmazás előtt megmutatja a diffet, elutasítja a frissítést, ha olyan helyi módosításaid vannak, amelyeken nem tud fast-forwarddal túllépni, és visszaállítja az előző állapotot, ha az új revízió nem megy át az érvényesítésen.

```
omarchy plugin remove acme.weather
```

Az eltávolítás először letiltja a bővítményt, majd törli, ha git checkoutról van szó (a tárház továbbra is megvan upstream oldalon), vagy leválasztja, ha szimbolikus linkről van szó. Egy kézzel készített bővítménymappa git-tárház nélkül a végleges törlés helyett a bővítmények könyvtárán belüli, időbélyeges biztonsági mentésbe kerül áthelyezésre.

## Beépített bővítmény klónozása módosításhoz

Ez a kedvenc részem. Ha meg akarod változtatni, hogyan viselkedik egy beépített widget, ne a `$OMARCHY_PATH` alatti fájlokat szerkeszd — azok a csomaghoz tartoznak, és a következő frissítés felülírja őket. Klónozd inkább:

```
omarchy plugin clone omarchy.clock
```

Ez az egész bővítményt átmásolja a `~/.config/omarchy/plugins/dhh.clock` könyvtárba (a te felhasználóneveddel, nem az enyémmel), átnevezi „My Clock” névre, engedélyezi, és átállítja a shellt a beépítettről a te másolatodra — megőrizve egy meglévő sávwidget pozícióját és beállításait. Add hozzá a `--edit` kapcsolót, hogy az új könyvtár azonnal megnyíljon a `$EDITOR` szerkesztődben, amit a menü _Setup > Plugins > Clone Plugin_ pontja is megtesz helyetted.

A felhasználónév-előtag miatt a klónod azonosítója a tiéd marad, így a megosztása nem ütközik senki máséval. Az eredeti beépített azonosítóra érkező hívások a klónodhoz lesznek átirányítva, így semmit sem kell frissíteni, ami az `omarchy.clock` azonosítóra hivatkozott. És ha elrontod, az `omarchy plugin remove dhh.clock` visszaállítja a beépítettet.

Ha bárhol fájlt mentesz a `~/.config/omarchy/plugins/` alatt, a bővítmény kódja automatikusan újratöltődik, így nyitva hagyhatod a szerkesztőt, és nézheted, ahogy a módosításaid életbe lépnek.

## Saját bővítmény írása

Egy bővítmény egy könyvtár egy `manifest.json` fájllal és némi QML-lel. A manifest deklarálja a `schemaVersion: 1` értéket, egy `id`, `name`, `version` mezőt, egy vagy több `kinds` értéket, valamint egy `entryPoints` objektumot, amely minden típushoz a megfelelő QML-fájlra mutat:

| Típus | Mi ez |
|------|------------|
| `bar-widget` | Egy komponens, amelyet az aktív sáv elhelyezhet egy szakaszban |
| `panel` | Egy állandó vagy előhívható lebegő ablak |
| `overlay` | Egy teljes képernyős fedőréteg |
| `menu` | Egy előhívható menüfelület |
| `service` | Egy felhasználói felület nélküli, háttérben futó singleton |
| `bar` | Egy teljes sáv, amely lecseréli a beépítettet |

A bővítmény egyszerre több típust is deklarálhat — a média bővítmény egyszerre `service` és `bar-widget` is. A sávwidgetek egy további `barWidget` blokkot kapnak egy megjelenített névvel, egy kategóriával, egy opcionális `defaultSection` értékkel és az `allowMultiple` beállítással, amely azt mondja meg, van-e értelme egynél több példánynak a sávon. A legtöbb widget `false` értékre állítja; a távtartók és jelzők `true` értékre állítják.

Mielőtt bármit közzétennél, ellenőrizd:

```
omarchy plugin validate ./my-plugin
```

Ez ugyanazokat az ellenőrzéseket futtatja, amelyeket a shell betöltéskor végez: a séma verzióját, a kötelező mezőket, azt, hogy az azonosító nem fenntartott-e, hogy a belépési pontok biztonságos relatív útvonalak, és ténylegesen léteznek-e, hogy minden igényelt típushoz van belépési pont, és hogy nincsenek szimbolikus linkek sehol a mappán belül.

A bővítményfejlesztéshez lásd a [shell-referenciát](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) és az [első féltől származó bővítmények katalógusát](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## A saját bővítményed megosztása a világgal

Ha készítettél valamit, ami tetszik, tedd egy nyilvános git-tárházba. Ez az egész terjesztési mechanizmus — ezután bárki futtathatja az `omarchy plugin add` parancsot az URL-eddel, és másodpercek alatt futni fog nála.

Hogy az emberek tényleg meg is találják, tüntesd fel a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon. Ez az Omarchy shell-bővítmények piactere, és ez az első hely, ahol érdemes megnézni, amikor azon gondolkodsz, vajon valaki megépítette-e már azt a widgetet, amelyet épp meg akarsz írni. Nézz körül ott, mielőtt nekilátsz!
