# Shell-bővítmények

Szinte minden, amit az Omarchy asztalon látsz, bővítmény: a felső sáv és minden widget rajta, az onnan lenyíló panelek, a teljes képernyős overlay-ek, mint az emoji-választó és a vágólapkezelő, maga az Omarchy menü, a zárolási képernyő, valamint a háttérszolgáltatások, amelyek figyelik az akkumulátorodat és éjszaka felmelegítik a képernyődet. Mindegyik egyetlen, hosszú életű programban fut, amelynek neve `omarchy-shell`, és amely Quickshellre épül.

Ez azért fontos neked, mert így kikapcsolhatod az asztal egyes részeit, kicserélheted őket, hozzáadhatsz olyanokat, amelyeket mások készítettek, vagy írhatsz sajátokat, anélkül hogy egyetlen sor Omarchy-forráskódhoz is hozzányúlnál.

Kétféle létezik:

- **Beépített bővítmények** az Omarchyval együtt érkeznek, és a `$OMARCHY_PATH/shell/plugins/` könyvtárban élnek. Az azonosítóik mind `omarchy.` előtaggal kezdődnek, mint az `omarchy.clock`, az `omarchy.network` és az `omarchy.notifications`. Ez az előtag fenntartott, ezért senki más bővítménye nem igényelheti.
- **Harmadik féltől származó bővítmények** mindazok, amelyeket te adsz hozzá, a saját kísérleteid vagy valami, amit online találtál. Ezek a `~/.config/omarchy/plugins/` könyvtárban élnek, és korlátozottabb rálátást kapnak a shellre, mint a beépítettek.

## Megnézni, mid van

```
omarchy plugin list
```

Ez kilistáz minden bővítményt az azonosítójával, azzal, hogy engedélyezve van-e, beépített vagy harmadik féltől származik-e, a típusaival és a megjelenített nevével. Ha valami másnak adod tovább, add hozzá a `--json` kapcsolót.

## Be- és kikapcsolásuk

Használd az Omarchy menüben (`Super + Space`) a _Beállítás > Bővítmények_ pontot, ahol Engedélyezés, Letiltás, Hozzáadás, Klónozás és Eltávolítás érhető el, mindegyik olyan választóval, amely csak az adott művelethez értelmes bővítményeket kínálja. Vagy terminálból:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Maga a sáv is bővítmény, kikapcsolt állapot nélkül. Mindig pontosan egy sáv van, ezért egy másik engedélyezésével cserélheted le. Hogy a widgetek hol helyezkednek el a sávon, arról [a felső sáv](09-the-top-bar.md) szól.

## Más által készített bővítmény hozzáadása

Kezdd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon, az Omarchy shell-bővítmények piacterén. Egy harmadik féltől származó bővítmény egyszerűen egy git-tárhely, amelynek gyökerében `manifest.json` található, ezért az URL-jével adhatod hozzá, a _Beállítás > Bővítmények > Bővítmény hozzáadása_ pontból vagy terminálból:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Mielőtt bármit tenne, megmutatja az URL-t, és megerősítést kér. Vedd ezt komolyan: a bővítmény sandbox nélküli kód, amely az asztalodon belül fut, mindennel, amit a felhasználói fiókod elérhet. Az Omarchy távol tartja a hitelesítési szolgáltatásait a harmadik féltől származó bővítmények elérésétől, de ez az egyetlen fal. Csak olyan tárhelyeket adj hozzá, amelyeket hajlandó vagy futtatni, és olvasd el őket, mielőtt engedélyezed őket.

Egy bővítmény hozzáadása csak fájlokat másol. Letölti a tárhelyet, ellenőrzi, hogy érvényes bővítmény-e, elutasítja, ha egy másik bővítmény már ugyanazt az azonosítót használja, és áthelyezi a `~/.config/omarchy/plugins/<id>/` könyvtárba. Soha nem futtat semmit a bővítményből, soha nem hajt végre telepítési hookot, és soha nem kér sudót. `--enable` nélkül megkérdezi, be akarod-e kapcsolni most, és mondhatsz nemet, hogy először elolvasd a kódot.

Ha meg akarod mondani, hová kerüljön egy sávwidget, adj meg elhelyezést: `--section tray`, `--index 2`, vagy `--before`/`--after` egy másik widgethez képest. Ez ott helyben bekapcsolja, kérdezés nélkül.

### Frissítés

```
omarchy plugin update acme.weather
omarchy plugin update
```

Azonosító nélkül minden olyan bővítményt frissít, amelyet gitből adtál hozzá. Alkalmazás előtt megmutatja a diffet, elutasítja a frissítést, ha olyan helyi módosításaid vannak, amelyeken nem tud fast-forwarddal túllépni, és visszagörget, ha az új verzió nem megy át az ellenőrzésen.

### Eltávolítás

```
omarchy plugin remove acme.weather
```

Az eltávolítás először letiltja a bővítményt, majd törli, ha gitből érkezett (a tárhely továbbra is online van), vagy leválasztja, ha szimbolikus link. Egy kézzel készített bővítménymappa git-tárhely nélkül nem véglegesen törlődik, hanem időbélyeges biztonsági mentésként a bővítmények könyvtárába kerül.

## Beépített bővítmény klónozása módosításhoz

Ez a kedvenc részem. Ha meg akarod változtatni, hogyan viselkedik egy beépített widget, ne szerkeszd a `$OMARCHY_PATH` alatti fájlokat. Azok a csomaghoz tartoznak, és a következő frissítés felülírja őket. Klónozd inkább:

```
omarchy plugin clone omarchy.clock
```

Ez a teljes bővítményt átmásolja a `~/.config/omarchy/plugins/dhh.clock` könyvtárba (a te felhasználóneveddel, nem az enyémmel), átnevezi „Saját óra” névre, engedélyezi, és átkapcsolja a shellt a beépítettről a saját példányodra, megőrizve a meglévő sávwidget helyét és beállításait. Add hozzá a `--edit` kapcsolót, hogy az új könyvtár azonnal megnyíljon a `$EDITOR` szerkesztődben, amit a menü _Beállítás > Bővítmények > Bővítmény klónozása_ pontja is megtesz érted.

A felhasználónév-előtag miatt a klónod azonosítója a tiéd marad, így megosztáskor nem ütközik senki máséval. Minden, ami az `omarchy.clock` azonosítóra hivatkozott, a klónodhoz irányítódik, ezért mást nem kell frissíteni. Ha pedig elrontod, az `omarchy plugin remove dhh.clock` visszaállítja a beépítettet.

Ha a `~/.config/omarchy/plugins/` alatt bárhol mentasz egy fájlt, a bővítmény automatikusan újratöltődik, így nyitva hagyhatod a szerkesztőt, és nézheted, ahogy életbe lépnek a módosításaid.

## Saját bővítmény írása

A bővítmény egy könyvtár egy `manifest.json` fájllal és némi QML-lel, azon a nyelven, amelyen a Quickshell felületek íródnak. A manifest deklarál egy `schemaVersion: 1` értéket, egy `id`, `name`, `version` mezőt, egy vagy több `kinds` értéket, valamint egy `entryPoints` objektumot, amely az egyes típusokhoz tartozó QML-fájlra mutat:

| Típus | Mi ez |
|------|------------|
| `bar-widget` | Az aktív sáv egy szakaszába helyezhető összetevő |
| `panel` | Állandó vagy előhívható lebegő ablak |
| `overlay` | Teljes képernyős overlay |
| `menu` | Előhívható menüfelület |
| `service` | UI nélküli, háttérben futó singleton |
| `bar` | Teljes sáv, amely lecseréli a beépítettet |

Egy bővítmény egyszerre több típust is deklarálhat: a média bővítmény egyszerre `service` és `bar-widget` is. A sávwidgetek kapnak egy extra `barWidget` blokkot megjelenített névvel, kategóriával, opcionális `defaultSection` értékkel és `allowMultiple` értékkel, amely megmondja, értelmes-e egynél többet tartani belőle a sávon. A legtöbb widget `false`-ra állítja; a térközök és jelzők `true`-ra állítják.

Mielőtt bármit közzétennél, ellenőrizd:

```
omarchy plugin validate ./my-plugin
```

Ez ugyanazokat az ellenőrzéseket futtatja, amelyeket a shell betöltéskor végez: a séma verzióját, a kötelező mezőket, azt, hogy az azonosító nem fenntartott, hogy a belépési pontok biztonságos relatív útvonalak és ténylegesen léteznek, hogy minden igényelt típushoz van belépési pont, és hogy a mappában sehol nincsenek szimbolikus linkek.

Bővítményfejlesztéshez lásd a [shell-referenciát](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) és az [első féltől származó bővítménykatalógust](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mire képesek és mire nem a harmadik féltől származó bővítmények

- A harmadik féltől származó bővítmény a saját szolgáltatására és életciklusára korlátozott felületet kap, közvetlen hozzáférés nélkül a hitelesítési szolgáltatásokhoz. A vizuális bővítmények továbbra is osztoznak a shell QML-jelenetén, és minden bővítménykód mindennel fut, amit a felhasználói fiókod elérhet.
- Egy beépített bővítmény klónja csak azokat a konfigurációs és UI-hívásokat tartja meg, amelyekre az eredetinek szüksége volt.
- Egy csere-sáv megjelenítheti a telepített widgeteket, de egy harmadik féltől származó widget, amely a saját háttérszolgáltatásától függ, ott csökkentett funkcionalitással működhet, mert a sáv nem kérheti egy másik bővítmény élő szolgáltatását. Válts vissza a beépített `omarchy.bar` sávra, ha egy ilyen widgetnek szüksége van a kísérőszolgáltatására.

### Hogyan tárolódik az engedélyezett állapot

Az engedélyezett állapot a `~/.config/omarchy/shell.json` fájlban él. Egy harmadik féltől származó bővítmény pontosan akkor engedélyezett, ha az azonosítója valahol szerepel abban a fájlban: sávelrendezési bejegyzésként, a `plugins[]` egyik bejegyzéseként, vagy `bar.id` értékként. A nem sávwidget beépített bővítményeknél fordítva van: alapértelmezés szerint be vannak kapcsolva, és csak akkor kapcsolnak ki, ha szerepelnek a `disabledPlugins[]` listában.

## Megosztani a sajátodat a világgal

Ha készítettél valamit, ami tetszik, tedd egy nyilvános git-tárhelyre. Ez az egész terjesztési mechanizmus: ezután bárki futtathatja az `omarchy plugin add` parancsot az URL-eddel, és másodpercek alatt futni fog nála.

Hogy az emberek ténylegesen meg is találják, listázd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon. Ez az első hely, ahol érdemes megnézni azt is, vajon valaki megépítette-e már azt a widgetet, amelynek megírására készülsz. Böngészd át, mielőtt elkezdenéd!
