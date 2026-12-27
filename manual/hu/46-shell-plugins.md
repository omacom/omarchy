# Shell-bővítmények

Szinte minden, amit az Omarchy asztalon látsz, bővítmény: a felső sáv és minden widget rajta, az onnan lenyíló panelek, a teljes képernyős overlay-k, mint az emoji-választó és a vágólapkezelő, maga az Omarchy menü, a zárolási képernyő, valamint a háttérszolgáltatások, amelyek figyelik az akkumulátorodat és éjszaka felmelegítik a képernyődet. Mindegyik egyetlen, hosszan futó programban fut, amelynek neve `omarchy-shell`, és amely a Quickshellre épül.

Ez azért fontos neked, mert így kikapcsolhatod az asztal egyes részeit, kicserélheted őket, hozzáadhatsz mások által készítetteket, vagy írhatsz sajátot, anélkül, hogy az Omarchy forráskódjának egyetlen sorához is hozzányúlnál.

Kétféle létezik:

- **Beépített bővítmények** az Omarchyval együtt érkeznek, és a `$OMARCHY_PATH/shell/plugins/` könyvtárban találhatók. Az azonosítójuk mind `omarchy.` előtaggal kezdődik, például `omarchy.clock`, `omarchy.network` és `omarchy.notifications`. Ez az előtag fenntartott, így senki más bővítménye nem foglalhatja el.
- **Külső bővítmények** minden, amit te adsz hozzá, a saját kísérleteid vagy valami, amit online találtál. Ezek a `~/.config/omarchy/plugins/` könyvtárban találhatók, és a beépítetteknél korlátozottabb rálátást kapnak a shellre.

## A meglévő bővítmények megtekintése

```
omarchy plugin list
```

Ez kiír minden bővítményt az azonosítójával, azzal, hogy engedélyezve van-e, hogy beépített vagy külső-e, a típusaival és a megjelenített nevével. Add hozzá a `--json` kapcsolót, ha valami másnak adod tovább.

## Be- és kikapcsolásuk

Használd az Omarchy menü _Setup > Plugins_ pontját (`Super + Space`), amelyben Enable, Disable, Add, Clone és Remove található, mindegyikhez olyan választóval, amely csak az adott művelethez értelmes bővítményeket kínálja fel. Vagy terminálból:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Maga a sáv is bővítmény, kikapcsolt állapot nélkül. Mindig pontosan egy sáv van, így egy másikat engedélyezve cseréled le. A widgetek sávon elfoglalt helyét [a felső sáv](09-the-top-bar.md) tárgyalja.

Az Omarchy asztali hitelesítési kéréseinek (Polkit) szükségük van a zárolási képernyőre annak megerősítéséhez, hogy feloldott állapotban vagy. Ha működő helyettesítő nélkül letiltod az `omarchy.lock` bővítményt, az asztal prompt megjelenítése nélkül elutasítja a kéréseket, még akkor is, amikor éppen használod az asztalt. Futtasd az `omarchy plugin enable omarchy.lock` parancsot, és próbáld újra a műveletet. Ez nem változtatja meg, hogyan működik a `sudo` egy terminálban.

## Más által készített bővítmény hozzáadása

Kezdd a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon, az Omarchy shell-bővítmények piacterén. Egy külső bővítmény egyszerűen egy git repó, amelynek gyökerében egy `manifest.json` található, így az URL-jével adhatod hozzá, az _Setup > Plugins > Add_ pontból vagy a terminálból:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Mielőtt bármit tenne, megmutatja neked az URL-t, és megerősítést kér. Vedd ezt komolyan: a bővítmény sandbox nélküli kód, amely az asztalodon belül fut, mindennel, amit a felhasználói fiókod elérhet. Az Omarchy távol tartja a hitelesítési szolgáltatásait a külső bővítmények elérésétől, de ez az egyetlen fal. Csak olyan repókat adj hozzá, amelyeket hajlandó vagy futtatni, és olvasd el őket, mielőtt engedélyezed őket.

A bővítmény hozzáadása csak fájlokat másol. Letölti a repót, ellenőrzi, hogy érvényes bővítmény-e, elutasítja, ha egy másik bővítmény már ugyanazt az azonosítót használja, és áthelyezi a `~/.config/omarchy/plugins/<id>/` könyvtárba. Soha nem futtat semmit a bővítményből, soha nem hajt végre telepítési hookot, és soha nem kér sudo-t. `--enable` nélkül megkérdezi, akarod-e most bekapcsolni, és mondhatsz nemet, hogy előbb elolvasd a kódot.

Ha meg akarod mondani, hová kerüljön egy sávwidget, adj meg neki egy elhelyezést: `--section tray`, `--index 2`, vagy `--before`/`--after` egy másik widgethez képest. Ez ott helyben bekapcsolja, kérdezés nélkül.

### Frissítés

```
omarchy plugin update acme.weather
omarchy plugin update
```

Azonosító nélkül minden, gitből hozzáadott bővítményedet frissíti. Alkalmazás előtt megmutatja neked a diffet, elutasítja a frissítést, ha olyan helyi változtatásaid vannak, amelyeken nem tud fast-forwarddal túllépni, és visszaáll, ha az új verzió nem megy át az érvényesítésen.

### Eltávolítás

```
omarchy plugin remove acme.weather
```

Az eltávolítás először letiltja a bővítményt, majd törli, ha gitből érkezett (a repó továbbra is online van), vagy leválasztja, ha szimbolikus hivatkozás. Egy kézzel készített, git repó nélküli bővítménymappa a bővítmények könyvtárán belüli, időbélyeggel ellátott biztonsági másolatba kerül a végleges törlés helyett.

## Beépített bővítmény klónozása módosításhoz

Ez a kedvenc részem. Ha meg akarod változtatni, hogyan viselkedik egy beépített widget, ne szerkeszd a `$OMARCHY_PATH` alatti fájlokat. Azok a csomaghoz tartoznak, és a következő frissítés felülírja őket. Klónozd inkább:

```
omarchy plugin clone omarchy.clock
```

Ez átmásolja az egész bővítményt a `~/.config/omarchy/plugins/dhh.clock` könyvtárba (a te felhasználóneved, nem az enyém), átnevezi "My Clock" névre, engedélyezi, és átkapcsolja a shellt a beépítettről a te másolatodra, megőrizve egy meglévő sávwidget pozícióját és beállításait. Add hozzá a `--edit` kapcsolót, hogy az új könyvtárat azonnal megnyisd a `$EDITOR`-odban, amit a menü _Setup > Plugins > Clone_ pontja megtesz helyetted.

A felhasználónév-előtag miatt a klónod azonosítója a tiéd marad, így a megosztása nem ütközik senki máséval. Minden, ami az `omarchy.clock` bővítményre hivatkozott, a klónodra lesz irányítva, így semmi mást nem kell frissíteni. És ha elrontod, az `omarchy plugin remove dhh.clock` visszaállítja a beépítettet.

Ha fájlt mentesz bárhol a `~/.config/omarchy/plugins/` alatt, a bővítmény automatikusan újratöltődik, így nyitva hagyhatod a szerkesztőt, és nézheted, ahogy a változtatásaid életbe lépnek.

## Saját bővítmény írása

A bővítmény egy könyvtár egy `manifest.json` fájllal és némi QML-lel, azon a nyelven, amelyen a Quickshell felületei íródnak. A manifest deklarál egy `schemaVersion: 1` értéket, egy `id`, `name`, `version` mezőt, egy vagy több `kinds` értéket, és egy `entryPoints` objektumot, amely az egyes típusokhoz tartozó QML-fájlra mutat:

| Típus | Mi ez |
|------|------------|
| `bar-widget` | Egy komponens, amelyet az aktív sáv be tud illeszteni egy szakaszba |
| `panel` | Egy állandó vagy előhívott lebegő ablak |
| `overlay` | Egy teljes képernyős overlay |
| `menu` | Egy előhívott menüfelület |
| `service` | Egy UI nélküli, headless singleton |
| `bar` | Egy teljes sáv, amely lecseréli a beépítettet |

Egy bővítmény egyszerre több típust is deklarálhat: a médialejátszó bővítmény egyszerre `service` és `bar-widget`. A sávwidgetek kapnak egy extra `barWidget` blokkot megjelenített névvel, kategóriával, opcionális `defaultSection` értékkel és `allowMultiple` értékkel, amely megmondja, értelmes-e egynél többet tartani belőle a sávon. A legtöbb widget `false`-ra állítja; a távtartók és jelzők `true`-ra állítják.

Mielőtt bármit közzétennél, ellenőrizd:

```
omarchy plugin validate ./my-plugin
```

Ez ugyanazokat az ellenőrzéseket futtatja, amelyeket a shell betöltéskor végez: a séma verzióját, a kötelező mezőket, egy nem fenntartott azonosítót, a biztonságos relatív útvonalú és ténylegesen létező belépési pontokat, minden igényelt típushoz egy belépési pontot, és hogy a mappában sehol ne legyenek szimbolikus hivatkozások.

Bővítményfejlesztéshez lásd a [shell-referenciát](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) és a [first-party bővítménykatalógust](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mire képesek és mire nem a külső bővítmények

- A külső bővítmény a saját szolgáltatására és életciklusára korlátozott felületet kap, közvetlen hozzáférés nélkül a hitelesítési szolgáltatásokhoz. A vizuális bővítmények továbbra is osztoznak a shell QML-jelenetén, és minden bővítménykód mindennel fut, amit a felhasználói fiókod elérhet.
- A beépített bővítmény klónja csak azokat a konfigurációs és UI-hívásokat őrzi meg, amelyekre az eredetijének szüksége volt.
- A helyettesítő sáv meg tudja jeleníteni a telepített widgeteket, de egy olyan külső widget, amely a saját háttérszolgáltatásától függ, ott csökkentett funkcionalitással működhet, mert a sáv nem kérheti le egy másik bővítmény élő szolgáltatását. Válts vissza a beépített `omarchy.bar` bővítményre, ha egy ilyen widgetnek szüksége van a társszolgáltatására.

### Hogyan tárolódik az engedélyezett állapot

Az engedélyezett állapot a `~/.config/omarchy/shell.json` fájlban él. Egy külső bővítmény pontosan akkor engedélyezett, amikor az azonosítója valahol szerepel abban a fájlban: sávelrendezési bejegyzésként, a `plugins[]` egyik bejegyzéseként, vagy `bar.id` értékként. A nem sávwidget beépített bővítmények fordítva működnek: alapértelmezetten be vannak kapcsolva, és csak akkor kapcsolnak ki, ha szerepelnek a `disabledPlugins[]` listában.

## Saját bővítményed megosztása a világgal

Ha készítettél valamit, ami tetszik neked, tedd egy nyilvános git repóba. Ez az egész terjesztési mechanizmus: ezután bárki futtathatja az `omarchy plugin add` parancsot a te URL-eddel, és másodpercek alatt futtathatja.

Hogy az emberek ténylegesen megtalálják, tüntesd fel a [plugins.omarchy.org](https://plugins.omarchy.org) oldalon. Ez az első hely, ahol érdemes körülnézni akkor is, amikor azon tűnődsz, vajon valaki megépítette-e már azt a widgetet, amelynek megírására készülsz. Nézz körül ott, mielőtt elkezdenéd!
