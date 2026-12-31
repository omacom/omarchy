# Shell-bővítmények

Szinte minden, amit az Omarchy asztalon látsz, bővítmény: a felső sáv és rajta minden widget, a róla lenyíló panelek, a teljes képernyős overlayek, például az emoji-választó és a vágólapkezelő, maga az Omarchy menü, a zárolási képernyő, valamint a háttérszolgáltatások, amelyek figyelik az akkumulátorodat és éjszaka felmelegítik a képernyődet. Mind egyetlen, hosszú életű programban fut, amelynek neve `omarchy-shell`, és amely Quickshellre épül.

Ez azért fontos neked, mert így az asztal egyes részeit kikapcsolhatod, kicserélheted, hozzáadhatsz mások által készítetteket, vagy írhatsz sajátokat anélkül, hogy az Omarchy forráskódjának egyetlen sorához is hozzányúlnál.

Kétféle bővítmény létezik:

- A **beépített bővítmények** az Omarchyval együtt érkeznek, és a `$OMARCHY_PATH/shell/plugins/` könyvtárban találhatók. Az azonosítójuk mind `omarchy.` előtaggal kezdődik, például `omarchy.clock`, `omarchy.network` és `omarchy.notifications`. Ez az előtag fenntartott, így más bővítménye nem használhatja.
- A **harmadik féltől származó bővítmények** mindazok, amelyeket te adsz hozzá: a saját kísérleteid vagy valami, amit az interneten találtál. Ezek a `~/.config/omarchy/plugins/` könyvtárban találhatók, és korlátozottabb rálátást kapnak a shellre, mint a beépítettek.

## A meglévő bővítmények megtekintése

```
omarchy plugin list
```

Ez kiír minden bővítményt az azonosítójával, azzal, hogy engedélyezve van-e, beépített vagy harmadik féltől származó-e, a típusaival és a megjelenített nevével együtt. Add hozzá a `--json` kapcsolót, ha valami másnak akarod továbbadni az eredményt.

## Be- és kikapcsolásuk

Használd az Omarchy menü (`Super + Space`) _Beállítás > Bővítmények_ menüpontját, amelyben Engedélyezés, Letiltás, Hozzáadás, Klónozás és Eltávolítás művelet található, mindegyikhez olyan választóval, amely csak az adott művelethez értelmes bővítményeket kínálja fel. Vagy terminálból:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Maga a sáv is bővítmény, kikapcsolt állapot nélkül. Mindig pontosan egy sáv van, így egy másikat csak úgy választhatsz, hogy engedélyezel egy másikat helyette. Azt, hogy a widgetek hol helyezkednek el a sávon, [a felső sáv](09-the-top-bar.md) című fejezet tárgyalja.

Az Omarchy asztali engedélyezési kéréseinek (Polkit) szükségük van a zárolási képernyőre annak megerősítéséhez, hogy feloldott állapotban vagy. Ha letiltod az `omarchy.lock` bővítményt működő helyettesítő nélkül, az asztal kérésmegjelenítés nélkül utasítja el a kéréseket, még akkor is, ha éppen használod az asztalt. Futtasd az `omarchy plugin enable omarchy.lock` parancsot, majd próbáld újra a műveletet. Ez nem változtatja meg a `sudo` terminálbeli működését.

## Más által készített bővítmény hozzáadása

Kezdd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon, az Omarchy shell-bővítmények piacterén. Egy harmadik féltől származó bővítmény egyszerűen egy git repo, amelynek gyökerében egy `manifest.json` fájl található, így a URL-jével adhatod hozzá a _Beállítás > Bővítmények > Hozzáadás_ menüpontból vagy a terminálból:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Mielőtt bármit tenne, megmutatja neked az URL-t, és megerősítést kér. Vedd ezt komolyan: egy bővítmény elszigetelés nélkül futó kód az asztalodon belül, mindennel, amit a felhasználói fiókod elérhet. Az Omarchy távol tartja a hitelesítési szolgáltatásait egy harmadik féltől származó bővítmény hatókörétől, de ez az egyetlen fal. Csak olyan repókat adj hozzá, amelyeket hajlandó vagy futtatni, és olvasd el őket, mielőtt engedélyezed őket.

Egy bővítmény hozzáadása csak fájlokat másol. Letölti a repót, ellenőrzi, hogy érvényes bővítmény-e, elutasítja, ha egy másik bővítmény már ugyanazt az azonosítót használja, és áthelyezi a `~/.config/omarchy/plugins/<id>/` könyvtárba. Soha nem futtat semmit a bővítményből, soha nem hajt végre telepítési hookot, és soha nem kér sudo jogosultságot. A `--enable` nélkül megkérdezi, hogy most be akarod-e kapcsolni, és mondhatsz nemet, hogy előbb elolvasd a kódot.

Annak megadásához, hogy egy sávwidget hova kerüljön, adj meg neki egy elhelyezést: `--section tray`, `--index 2`, vagy `--before`/`--after` egy másik widgethez viszonyítva. Ez ott helyben bekapcsolja, kérdezés nélkül.

### Frissítés

```
omarchy plugin update acme.weather
omarchy plugin update
```

Azonosító nélkül minden, gitből hozzáadott bővítményt frissít. Alkalmazás előtt megmutatja a diffet, és elutasítja azokat a frissítéseket, amelyek felülírnának helyi módosításokat vagy figyelmen kívül hagyott fájlokat. A frissítést a megtartott helyi módosításokkal együtt ellenőrzi, mielőtt megváltoztatná a telepített példányt. Ha az ellenőrzés sikertelen, a telepített verzió és a helyi módosítások változatlanok maradnak.

### Eltávolítás

```
omarchy plugin remove acme.weather
```

Az eltávolítás először letiltja a bővítményt, majd törli, ha gitből érkezett (a repo továbbra is elérhető online), vagy leválasztja, ha symlink. Egy kézzel készített, git repo nélküli bővítménymappa nem véglegesen törlődik, hanem egy időbélyeggel ellátott biztonsági másolatba kerül a bővítmények könyvtárán belül.

## Beépített bővítmény klónozása módosításhoz

Ez a kedvenc részem. Ha meg akarod változtatni egy beépített widget viselkedését, ne a `$OMARCHY_PATH` alatti fájlokat szerkeszd. Azok a csomaghoz tartoznak, és a következő frissítés felülírja őket. Inkább klónozd:

```
omarchy plugin clone omarchy.clock
```

Ez az egész bővítményt a `~/.config/omarchy/plugins/dhh.clock` könyvtárba másolja (a te felhasználóneveddel, nem az enyémmel), átnevezi „My Clock” névre, engedélyezi, és átkapcsolja a shellt a beépítettről a te példányodra, megtartva egy meglévő sávwidget pozícióját és beállításait. Add hozzá a `--edit` kapcsolót, hogy az új könyvtár azonnal megnyíljon a `$EDITOR` szerkesztődben — ezt teszi érted a menü _Beállítás > Bővítmények > Klónozás_ menüpontja is.

A felhasználónév-előtag miatt a klónod azonosítója a tiéd marad, így a megosztása nem ütközik senki máséval. Minden, ami az `omarchy.clock` bővítményre hivatkozott, a klónodhoz lesz irányítva, így semmi mást nem kell frissíteni. Ha pedig összekuszálod, az `omarchy plugin remove dhh.clock` parancs visszaállítja a beépítettet.

Ha a `~/.config/omarchy/plugins/` alatt bárhol elmentesz egy fájlt, a bővítmény automatikusan újratöltődik, így nyitva hagyhatod a szerkesztőt, és nézheted, ahogy a módosításaid életbe lépnek.

## Saját bővítmény írása

Egy bővítmény egy `manifest.json` fájlt és némi QML-t tartalmazó könyvtár; a QML az a nyelv, amelyen a Quickshell felületek íródnak. A manifest deklarálja a `schemaVersion: 1` értéket, egy `id`, `name` és `version` mezőt, egy vagy több `kinds` értéket, valamint egy `entryPoints` objektumot, amely minden típushoz a megfelelő QML-fájlra mutat:

| Típus | Mi ez |
|------|------------|
| `bar-widget` | Egy komponens, amelyet az aktív sáv beilleszthet egy szakaszba |
| `panel` | Egy állandó vagy előhívható lebegő ablak |
| `overlay` | Egy teljes képernyős overlay |
| `menu` | Egy előhívható menüfelület |
| `service` | Egy felület nélküli, háttérben futó singleton |
| `bar` | Egy teljes sáv, amely a beépítettet helyettesíti |

Egy bővítmény egyszerre több típust is deklarálhat: a média bővítmény egyszerre `service` és `bar-widget`. A sávwidgetek kapnak egy további `barWidget` blokkot megjelenített névvel, kategóriával, opcionális `defaultSection` értékkel és `allowMultiple` beállítással, amely azt mondja meg, értelmes-e, hogy egynél több legyen belőle a sávon. A legtöbb widget `false` értékre állítja; a távtartók és jelzők `true` értékre állítják.

Mielőtt bármit közzétennél, ellenőrizd:

```
omarchy plugin validate ./my-plugin
```

Ez ugyanazokat az ellenőrzéseket futtatja, amelyeket a shell betöltéskor végez: a sémaverziót, a kötelező mezőket, azt, hogy az azonosító nem fenntartott-e, hogy a belépési pontok biztonságos relatív útvonalak és ténylegesen léteznek-e, hogy minden igényelt típushoz van-e belépési pont, és hogy a mappán belül sehol nincsenek symlinkek.

A bővítményfejlesztéshez lásd a [shell-referenciát](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) és az [első féltől származó bővítmények katalógusát](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mit tehetnek és mit nem a harmadik féltől származó bővítmények

- Egy harmadik féltől származó bővítmény a saját szolgáltatására és életciklusára korlátozott felületet kap, a hitelesítési szolgáltatásokhoz való közvetlen hozzáférés nélkül. A vizuális bővítmények továbbra is osztoznak a shell QML-jelenetén, és minden bővítménykód mindennel fut, amit a felhasználói fiókod elérhet.
- Egy beépített bővítmény klónja csak azokat a konfigurációs és felületi hívásokat tartja meg, amelyekre az eredetijének szüksége volt.
- Egy helyettesítő sáv meg tud jeleníteni telepített widgeteket, de egy olyan harmadik féltől származó widget, amely a saját háttérszolgáltatásától függ, ott korlátozott funkciókkal működhet, mert a sáv nem kérheti egy másik bővítmény élő szolgáltatását. Válts vissza a beépített `omarchy.bar` bővítményre, ha egy ilyen widgetnek szüksége van a kísérő szolgáltatására.

### Hogyan tárolódik az engedélyezett állapot

Az engedélyezett állapot a `~/.config/omarchy/shell.json` fájlban található. Egy harmadik féltől származó bővítmény pontosan akkor engedélyezett, ha az azonosítója valahol szerepel abban a fájlban: sávelrendezési bejegyzésként, a `plugins[]` egyik bejegyzéseként vagy `bar.id` értékként. Azok a beépített bővítmények, amelyek nem sávwidgetek, fordítva működnek: alapértelmezetten be vannak kapcsolva, és csak úgy kapcsolnak ki, ha szerepelnek a `disabledPlugins[]` listában.

## Saját bővítményed megosztása a világgal

Ha készítettél valamit, ami tetszik, tedd egy nyilvános git repóba. Ez az egész terjesztési mechanizmus: ezután bárki futtathatja az `omarchy plugin add` parancsot az URL-eddel, és másodpercek alatt futni fog nála.

Hogy az emberek ténylegesen meg is találják, tüntesd fel a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon. Ez az első hely, ahol érdemes megnézni azt is, amikor azon tűnődsz, vajon valaki megépítette-e már azt a widgetet, amelyet éppen írni készülsz. Böngészd át, mielőtt hozzákezdesz!
