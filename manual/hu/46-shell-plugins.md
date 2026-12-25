# Shell-bővítmények

Szinte minden, amit az Omarchy asztalon látsz, egy bővítmény: a felső sáv és minden rajta lévő widget, a róla lenyíló panelek, a teljes képernyős overlayek, például az emoji-választó és a vágólapkezelő, maga az Omarchy menü, a zárolási képernyő, valamint a háttérszolgáltatások, amelyek figyelik az akkumulátorodat, és éjszaka melegebbé teszik a képernyődet. Mind egyetlen hosszú életű programban futnak, amelynek neve `omarchy-shell`, és amely Quickshellre épül.

Ez azért fontos neked, mert így kikapcsolhatod az asztal egyes részeit, kicserélheted őket, hozzáadhatsz olyanokat, amelyeket mások készítettek, vagy írhatsz sajátokat, anélkül, hogy az Omarchy forráskódjához egyetlen sort is hozzáérnél.

Kétféle bővítmény van:

- **Beépített bővítmények** az Omarchy részeként érkeznek, és a `$OMARCHY_PATH/shell/plugins/` könyvtárban élnek. Az azonosítóik mind `omarchy.` előtaggal kezdődnek, például `omarchy.clock`, `omarchy.network` és `omarchy.notifications`. Ez az előtag fenntartott, ezért senki más bővítménye nem igényelheti.
- **Harmadik féltől származó bővítmények** minden, amit te adsz hozzá, a saját kísérleteid vagy valami, amit online találtál. Ezek a `~/.config/omarchy/plugins/` könyvtárban élnek, és korlátozottabb rálátást kapnak a shellre, mint a beépítettek.

## Megnézni, mid van

```
omarchy plugin list
```

Ez kiír minden bővítményt az azonosítójával, azzal, hogy engedélyezve van-e, hogy beépített vagy harmadik féltől származó-e, a fajtáival és a megjelenített nevével. Add hozzá a `--json` kapcsolót, ha valami másnak adod tovább.

## Ki- és bekapcsolásuk

Használd az Omarchy menüben (`Super + Space`) a _Setup > Plugins_ pontot, amelyben Enable, Disable, Add, Clone és Remove műveletek vannak, mindegyikhez egy választóval, amely csak azokat a bővítményeket kínálja fel, amelyeknek az adott műveletnél értelme van. Vagy terminálból:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Maga a sáv is egy bővítmény, amelynek nincs kikapcsolt állapota. Mindig pontosan egy sáv van, ezért úgy cseréled le, hogy engedélyezel egy másikat. Azt, hogy a widgetek hol helyezkednek el a sávon, [a felső sáv](09-the-top-bar.md) tárgyalja.

## Más által készített bővítmény hozzáadása

Kezdd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon, az Omarchy shell-bővítmények piacterén. Egy harmadik féltől származó bővítmény egyszerűen egy git repo, amelynek gyökerében egy `manifest.json` található, ezért az URL-jével adod hozzá, a _Setup > Plugins > Add_ pontból vagy a terminálból:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Mielőtt bármit tenne, megmutatja neked az URL-t, és megerősítést kér. Vedd ezt komolyan: egy bővítmény sandbox nélküli kód, amely az asztalodon belül fut, mindennel, amit a felhasználói fiókod elérhet. Az Omarchy távol tartja a hitelesítési szolgáltatásait egy harmadik féltől származó bővítmény hatókörétől, de ez az egyetlen fal. Csak olyan repókat adj hozzá, amelyeket hajlandó vagy futtatni, és olvasd el őket, mielőtt engedélyezed őket.

Egy bővítmény hozzáadása csak fájlokat másol. Letölti a repót, ellenőrzi, hogy érvényes bővítmény-e, elutasítja, ha egy másik bővítmény már ugyanazt az azonosítót igényli, és áthelyezi a `~/.config/omarchy/plugins/<id>/` könyvtárba. Soha nem futtat semmit a bővítményből, soha nem hajt végre telepítési hookot, és soha nem kér sudo-t. A `--enable` nélkül megkérdezi, hogy szeretnéd-e most bekapcsolni, és mondhatsz nemet, és előbb elolvashatod a kódot.

Ahhoz, hogy megmondd, hová kerüljön egy sáv-widget, adj meg neki egy elhelyezést: `--section tray`, `--index 2`, vagy `--before`/`--after` egy másik widgethez képest. Ez ott helyben bekapcsolja, kérdezés nélkül.

### Frissítés

```
omarchy plugin update acme.weather
omarchy plugin update
```

Azonosító nélkül minden olyan bővítményt frissít, amelyet gitből adtál hozzá. A diffet megmutatja az alkalmazás előtt, elutasítja a frissítést, ha olyan helyi módosításaid vannak, amelyeken nem tud fast-forwarddal túllépni, és visszaáll, ha az új verzió nem megy át az ellenőrzésen.

### Eltávolítás

```
omarchy plugin remove acme.weather
```

Az eltávolítás először letiltja a bővítményt, majd törli, ha gitből érkezett (a repo még mindig online van), vagy leválasztja, ha symlink. Egy kézzel készített, git repo nélküli bővítménymappa nem törlődik véglegesen, hanem egy időbélyeggel ellátott biztonsági másolatba kerül a bővítmények könyvtárán belül.

## Beépített bővítmény klónozása módosításhoz

Ez a kedvenc részem. Ha meg akarod változtatni, hogyan viselkedik egy beépített widget, ne szerkeszd a `$OMARCHY_PATH` alatti fájlokat. Azok a csomaghoz tartoznak, és a következő frissítés felülírja őket. Inkább klónozd:

```
omarchy plugin clone omarchy.clock
```

Ez átmásolja az egész bővítményt a `~/.config/omarchy/plugins/dhh.clock` könyvtárba (a te felhasználóneved, nem az enyém), átnevezi „My Clock” névre, engedélyezi, és átkapcsolja a shellt a beépítettről a te másolatodra, megtartva egy meglévő sáv-widget pozícióját és beállításait. Add hozzá a `--edit` kapcsolót, hogy az új könyvtárat azonnal megnyisd a `$EDITOR`-odban, amit a menü _Setup > Plugins > Clone_ pontja megtesz helyetted.

A felhasználónév-előtag miatt a klónod azonosítója a tiéd marad, ezért a megosztása nem ütközik senki máséval. Bármi, ami az `omarchy.clock`-ra hivatkozott, a te klónodhoz irányítódik, ezért semmi mást nem kell frissíteni. És ha elrontod, az `omarchy plugin remove dhh.clock` visszaállítja a beépítettet.

Ha bárhol fájlt mentesz a `~/.config/omarchy/plugins/` alatt, a bővítmény automatikusan újratöltődik, ezért nyitva hagyhatod a szerkesztőt, és nézheted, ahogy a módosításaid életbe lépnek.

## Saját írása

Egy bővítmény egy könyvtár egy `manifest.json` fájllal és némi QML-lel, azon a nyelven, amelyen a Quickshell felületei íródnak. A manifest deklarálja a `schemaVersion: 1` értéket, egy `id`-t, `name`-et, `version`-t, egy vagy több `kinds` értéket, és egy `entryPoints` objektumot, amely minden fajtához a QML-fájlra mutat:

| Kind | What it is |
|------|------------|
| `bar-widget` | Egy komponens, amelyet az aktív sáv be tud illeszteni egy szakaszba |
| `panel` | Egy állandó vagy előhívható lebegő ablak |
| `overlay` | Egy teljes képernyős overlay |
| `menu` | Egy előhívható menüfelület |
| `service` | Egy UI nélküli, fej nélküli singleton |
| `bar` | Egy teljes sáv, amely lecseréli a beépítettet |

Egy bővítmény egyszerre több fajtát is deklarálhat: a média bővítmény egyszerre `service` és `bar-widget` is. A sáv-widgetek kapnak egy extra `barWidget` blokkot egy megjelenített névvel, egy kategóriával, egy opcionális `defaultSection` értékkel és egy `allowMultiple` értékkel, amely megmondja, van-e értelme egynél többnek lennie a sávon. A legtöbb widget `false`-ra állítja; a távtartók és jelzők `true`-ra állítják.

Mielőtt bármit közzéteszel, ellenőrizd:

```
omarchy plugin validate ./my-plugin
```

Ez ugyanazokat az ellenőrzéseket futtatja, amelyeket a shell betöltéskor végez: a séma verzióját, a kötelező mezőket, egy nem fenntartott azonosítót, olyan belépési pontokat, amelyek biztonságos relatív útvonalak és ténylegesen léteznek, minden igényelt fajtához egy belépési pontot, és azt, hogy a mappán belül sehol nincsenek symlinkek.

Bővítményfejlesztéshez lásd a [shell-referenciát](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) és az [első féltől származó bővítménykatalógust](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mit tehetnek és mit nem a harmadik féltől származó bővítmények

- Egy harmadik féltől származó bővítmény a saját szolgáltatására és életciklusára korlátozott felületet kap, közvetlen hozzáférés nélkül a hitelesítési szolgáltatásokhoz. A vizuális bővítmények továbbra is megosztják a shell QML-jelenetét, és minden bővítménykód mindennel fut, amit a felhasználói fiókod elérhet.
- Egy beépített bővítmény klónja csak azokat a konfigurációs és UI-hívásokat tartja meg, amelyekre az eredetijének szüksége volt.
- Egy csere-sáv meg tudja jeleníteni a telepített widgeteket, de egy harmadik féltől származó widget, amely a saját háttérszolgáltatásától függ, ott csökkentett funkcionalitással működhet, mert a sáv nem kérheti egy másik bővítmény élő szolgáltatását. Kapcsolj vissza a beépített `omarchy.bar`-ra, ha egy ilyen widgetnek szüksége van a kísérő szolgáltatására.

### Hogyan tárolódik az engedélyezett állapot

Az engedélyezett állapot a `~/.config/omarchy/shell.json` fájlban él. Egy harmadik féltől származó bővítmény pontosan akkor van engedélyezve, amikor az azonosítója valahol megjelenik abban a fájlban: egy sávelrendezési bejegyzésként, a `plugins[]` egyik bejegyzéseként, vagy `bar.id`-ként. A nem sáv-widget beépített bővítmények fordítva működnek: alapértelmezés szerint be vannak kapcsolva, és csak úgy kapcsolnak ki, ha szerepelnek a `disabledPlugins[]` listában.

## A sajátod megosztása a világgal

Ha készítettél valamit, ami tetszik neked, tedd egy nyilvános git repóba. Ez az egész terjesztési mechanizmus: ezután bárki futtathatja az `omarchy plugin add` parancsot az URL-ed ellen, és másodpercek alatt futni fog nála.

Hogy az emberek ténylegesen megtalálják, listázd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon. Ez az első hely, ahol érdemes megnézni azt is, amikor azon tűnődsz, vajon valaki megépítette-e már azt a widgetet, amelyet éppen írni készülsz. Böngészd át, mielőtt elkezded!
