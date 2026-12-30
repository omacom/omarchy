# Pluginy shellu

Téměř všechno, co vidíte na ploše Omarchy, je plugin: horní lišta a každý widget na ní, panely, které se z ní vysouvají, celoobrazovkové překryvy jako výběr emoji a správce schránky, samotné menu Omarchy, zamykací obrazovka a služby na pozadí, které sledují vaši baterii a v noci zahřívají obrazovku. Všechny běží uvnitř jednoho dlouhodobě běžícího programu s názvem `omarchy-shell`, postaveného na Quickshell.

Pro vás je to důležité, protože díky tomu můžete části plochy vypínat, nahrazovat je jinými, přidávat pluginy, které vytvořili jiní lidé, nebo psát vlastní, aniž byste sáhli na jediný řádek zdrojového kódu Omarchy.

Existují dva druhy:

- **Vestavěné pluginy** se dodávají s Omarchy a žijí v `$OMARCHY_PATH/shell/plugins/`. Jejich id vždy začínají na `omarchy.`, například `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Tento prefix je rezervovaný, takže si ho nemůže nárokovat žádný jiný plugin.
- **Pluginy třetích stran** jsou všechno, co si přidáte sami, vaše vlastní experimenty nebo něco, co jste našli online. Žijí v `~/.config/omarchy/plugins/` a mají omezenější přístup k shellu než vestavěné pluginy.

## Zjistěte, co máte

```
omarchy plugin list
```

Tím se vypíše každý plugin s jeho id, informací o tom, zda je zapnutý, zda je vestavěný nebo od třetí strany, jeho druhy a jeho zobrazované jméno. Pokud výstup předáváte něčemu jinému, přidejte `--json`.

## Zapínání a vypínání

Použijte _Setup > Plugins_ v menu Omarchy (`Super + Space`), které obsahuje Enable, Disable, Add, Clone a Remove, vždy s výběrem, který nabízí pouze pluginy, které pro danou akci dávají smysl. Nebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotná lišta je plugin bez stavu vypnuto. Vždy existuje právě jedna lišta, takže ji nahradíte zapnutím jiné. Kde widgety na liště sedí, popisuje [horní lišta](09-the-top-bar.md).

Autorizační výzvy plochy Omarchy (Polkit) potřebují zamykací obrazovku, aby potvrdila, že jste odemčení. Pokud vypnete `omarchy.lock` bez funkční náhrady, plocha odmítne požadavky, aniž by zobrazila výzvu, a to i když plochu právě používáte. Spusťte `omarchy plugin enable omarchy.lock` a akci zkuste znovu. To nemění, jak `sudo` funguje v terminálu.

## Přidání pluginu, který vytvořil někdo jiný

Začněte na [plugins.omarchy.org](https://plugins.omarchy.org), tržišti pro pluginy shellu Omarchy. Plugin třetí strany je prostě git repozitář se souborem `manifest.json` v kořenu, takže ho přidáte pomocí jeho URL, z _Setup > Plugins > Add_ nebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Než cokoli udělá, ukáže vám URL a požádá vás o potvrzení. Berte to vážně: plugin je kód bez sandboxu běžící uvnitř vaší plochy, se vším, kam dosáhne váš uživatelský účet. Omarchy drží své autentizační služby mimo dosah pluginů třetích stran, ale to je jediná zeď. Přidávejte pouze repozitáře, které jste ochotni spustit, a před zapnutím si je přečtěte.

Přidání pluginu pouze kopíruje soubory. Stáhne repozitář, zkontroluje, zda je to platný plugin, odmítne ho, pokud si stejné id už nárokuje jiný plugin, a přesune ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespustí nic z pluginu, nikdy nespustí instalační hook a nikdy nežádá o sudo. Bez `--enable` se zeptá, zda ho chcete hned zapnout, a můžete říct ne a nejdřív si jít přečíst kód.

Chcete-li určit, kam widget lišty patří, zadejte jeho umístění: `--section tray`, `--index 2`, nebo `--before`/`--after` jiný widget. Tím ho na tom místě zapnete, bez dalšího ptaní.

### Aktualizace

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, který jste přidali z gitu. Před použitím vám ukáže diff a odmítne aktualizace, které by přepsaly lokální úpravy nebo ignorované soubory. Aktualizaci ověří společně s případnými zachovanými lokálními úpravami, než změní nainstalovanou kopii. Pokud ověření selže, nainstalovaná verze i lokální úpravy zůstanou tak, jak byly.

### Odstraňování

```
omarchy plugin remove acme.weather
```

Odstranění plugin nejdřív vypne, poté ho smaže, pokud pocházel z gitu (repozitář je stále online), nebo ho odpojí, pokud jde o symlink. Složka ručně vytvořeného pluginu bez git repozitáře se místo přímého smazání přesune do zálohy s časovým razítkem uvnitř adresáře pluginů.

## Klonování vestavěného pluginu, abyste ho mohli upravit

Tohle je moje oblíbená část. Pokud chcete změnit, jak se vestavěný widget chová, neupravujte soubory v `$OMARCHY_PATH`. Ty patří balíčku a příští aktualizace je přepíše. Místo toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tím se celý plugin zkopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše uživatelské jméno, ne moje), přejmenuje se na "My Clock", zapne se a shell se přepne z vestavěného pluginu na vaši kopii, přičemž se zachová pozice a nastavení stávajícího widgetu lišty. Přidejte `--edit`, abyste nový adresář rovnou otevřeli ve svém `$EDITOR`, což za vás dělá _Setup > Plugins > Clone_ v menu.

Prefix s uživatelským jménem zajistí, že id vašeho klonu zůstane vaše, takže při sdílení nebude kolidovat s nikým jiným. Vše, co odkazovalo na `omarchy.clock`, se přesměruje na váš klon, takže nic dalšího není potřeba aktualizovat. A pokud v tom uděláte nepořádek, `omarchy plugin remove dhh.clock` vrátí zpět vestavěný plugin.

Uložení souboru kdekoli v `~/.config/omarchy/plugins/` plugin automaticky znovu načte, takže můžete nechat editor otevřený a sledovat, jak se vaše změny projevují.

## Psaní vlastního pluginu

Plugin je adresář se souborem `manifest.json` a nějakým QML, jazykem, ve kterém se píší rozhraní Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden nebo více `kinds` a objekt `entryPoints`, který ukazuje na soubor QML pro každý druh:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponenta, kterou aktivní lišta může umístit do sekce |
| `panel` | Trvalé nebo vyvolatelné plovoucí okno |
| `overlay` | Překryv na celou obrazovku |
| `menu` | Vyvolatelná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Úplná lišta, která nahrazuje tu vestavěnou |

Plugin může deklarovat několik druhů najednou: plugin pro média je zároveň `service` i `bar-widget`. Widgety lišty dostávají navíc blok `barWidget` se zobrazovaným jménem, kategorií, volitelným `defaultSection` a `allowMultiple`, které říká, zda dává smysl mít jich na liště víc než jeden. Většina widgetů ho nastavuje na `false`; spacery a indikátory ho nastavují na `true`.

Než cokoli zveřejníte, zkontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tím se spustí stejné kontroly, které shell provádí při načítání: verze schématu, povinná pole, id, které není rezervované, vstupní body, které jsou bezpečnými relativními cestami a skutečně existují, vstupní bod pro každý druh, který jste nárokovali, a žádné symlinky kdekoli uvnitř složky.

Pro vývoj pluginů viz [referenční dokumentaci shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalog pluginů první strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co pluginy třetích stran mohou a nemohou dělat

- Plugin třetí strany získá rozhraní omezené na svou vlastní službu a životní cyklus, bez přímého přístupu k autentizačním službám. Vizuální pluginy přesto sdílejí QML scénu shellu a veškerý kód pluginů běží se vším, kam dosáhne váš uživatelský účet.
- Klon vestavěného pluginu si zachová pouze konfigurační a UI volání, která jeho originál potřeboval.
- Náhradní lišta může zobrazovat nainstalované widgety, ale widget třetí strany, který závisí na své vlastní službě na pozadí, tam může mít omezenou funkčnost, protože lišta nesmí požadovat živou službu jiného pluginu. Pokud takový widget potřebuje svou doprovodnou službu, přepněte zpět na vestavěnou `omarchy.bar`.

### Jak se ukládá stav zapnutí

Stav zapnutí žije v `~/.config/omarchy/shell.json`. Plugin třetí strany je zapnutý přesně tehdy, když se jeho id objeví někde v tomto souboru: jako položka rozložení lišty, jako položka v `plugins[]` nebo jako `bar.id`. U vestavěných pluginů, které nejsou widgety lišty, je to naopak: ve výchozím nastavení jsou zapnuté a vypnou se pouze tím, že jsou uvedeny v `disabledPlugins[]`.

## Sdílení vašeho pluginu se světem

Jakmile vytvoříte něco, co se vám líbí, vložte to do veřejného git repozitáře. To je celý distribuční mechanismus: kdokoli pak může spustit `omarchy plugin add` s vaší URL a během několika sekund to bude mít spuštěné.

Aby to lidé mohli skutečně najít, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to také první místo, kam se podívat, když přemýšlíte, zda už někdo nevytvořil widget, který se chystáte napsat. Prohlédněte si ho, než začnete!
