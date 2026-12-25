# Pluginy shellu

Téměř všechno, co na ploše Omarchy vidíte, je plugin: horní lišta a každý widget na ní, panely, které z ní vyskakují, celoobrazovkové překryvy jako výběr emoji a správce schránky, samotné menu Omarchy, zamykací obrazovka i služby na pozadí, které hlídají vaši baterii a v noci zahřívají obrazovku. Všechny běží uvnitř jednoho dlouhodobě běžícího programu s názvem `omarchy-shell`, postaveného na Quickshell.

Pro vás to znamená, že můžete části plochy vypínat, nahrazovat, přidávat ty, které vytvořil někdo jiný, nebo si psát vlastní, aniž byste sáhli na jediný řádek zdrojového kódu Omarchy.

Existují dva druhy:

- **Vestavěné pluginy** se dodávají s Omarchy a žijí v `$OMARCHY_PATH/shell/plugins/`. Všechna jejich id začínají na `omarchy.`, například `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Tato předpona je vyhrazená, takže si ji nemůže nárokovat plugin nikoho jiného.
- **Pluginy třetích stran** je cokoli, co si přidáte sami, vaše vlastní experimenty nebo něco, co jste našli online. Žijí v `~/.config/omarchy/plugins/` a mají omezenější pohled na shell než ty vestavěné.

## Jak zjistíte, co máte

```
omarchy plugin list
```

Tím se vypíše každý plugin s jeho id, zda je zapnutý, zda je vestavěný, nebo od třetí strany, jeho druhy a jeho zobrazované jméno. Pokud to posíláte do něčeho jiného, přidejte `--json`.

## Zapínání a vypínání

Použijte _Setup > Plugins_ v menu Omarchy (`Super + Space`), kde je Enable, Disable, Add, Clone a Remove, každé s výběrem, který nabízí jen pluginy, které pro danou akci dávají smysl. Nebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotná lišta je plugin bez stavu vypnuto. Vždy existuje právě jedna lišta, takže ji nahradíte zapnutím jiné. Kde widgety na liště sedí, je popsáno v [horní liště](09-the-top-bar.md).

## Přidání pluginu, který vytvořil někdo jiný

Začněte na [plugins.omarchy.org](https://plugins.omarchy.org), tržišti pro pluginy shellu Omarchy. Plugin třetí strany je prostě git repozitář s `manifest.json` v kořenu, takže ho přidáte pomocí jeho URL, z _Setup > Plugins > Add_ nebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Než cokoli udělá, ukáže vám URL a požádá vás o potvrzení. Berte to vážně: plugin je kód bez sandboxu běžící uvnitř vaší plochy, se vším, na co dosáhne váš uživatelský účet. Omarchy drží své autentizační služby mimo dosah pluginu třetí strany, ale to je jediná zeď. Přidávejte jen repozitáře, které jste ochotni spustit, a než je zapnete, přečtěte si je.

Přidání pluginu jen zkopíruje soubory. Stáhne repozitář, zkontroluje, že jde o platný plugin, odmítne ho, pokud si stejné id už nárokuje jiný plugin, a přesune ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespustí nic z pluginu, nikdy nespustí instalační hook a nikdy nežádá o sudo. Bez `--enable` se zeptá, zda ho chcete zapnout hned, a můžete říct ne a nejdřív si jít přečíst kód.

Chcete-li říct, kam má widget na liště jít, zadejte mu umístění: `--section tray`, `--index 2`, nebo `--before`/`--after` jiného widgetu. Tím ho zapne přímo tam, bez ptaní.

### Aktualizace

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, který jste přidali z gitu. Před použitím vám ukáže diff, odmítne aktualizovat, pokud máte místní změny, přes které nedokáže udělat fast-forward, a vrátí se zpět, pokud nová verze neprojde validací.

### Odstranění

```
omarchy plugin remove acme.weather
```

Odstranění plugin nejdřív vypne, potom ho smaže, pokud pocházel z gitu (repozitář je stále online), nebo zruší jeho propojení, pokud jde o symlink. Ručně vytvořená složka pluginu bez git repozitáře se místo přímého smazání přesune do zálohy s časovým razítkem uvnitř adresáře pluginů.

## Naklonování vestavěného pluginu, abyste ho mohli upravit

Tohle je moje nejoblíbenější část. Pokud chcete změnit, jak se vestavěný widget chová, neupravujte soubory pod `$OMARCHY_PATH`. Ty patří balíčku a příští aktualizace je přepíše. Místo toho si ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tím se celý plugin zkopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše uživatelské jméno, ne moje), přejmenuje se na "My Clock", zapne se a shell se přepne z vestavěného na vaši kopii, přičemž se zachová pozice a nastavení existujícího widgetu na liště. Přidejte `--edit`, aby se nový adresář hned otevřel ve vašem `$EDITOR`, což pro vás dělá _Setup > Plugins > Clone_ z menu.

Předpona s uživatelským jménem zajistí, že id vašeho klonu zůstane vaše, takže při sdílení nebude kolidovat s nikým jiným. Všechno, co odkazovalo na `omarchy.clock`, se nasměruje na váš klon, takže nic dalšího není potřeba aktualizovat. A pokud v tom uděláte nepořádek, `omarchy plugin remove dhh.clock` vrátí zpět ten vestavěný.

Uložení souboru kdekoli pod `~/.config/omarchy/plugins/` plugin automaticky znovu načte, takže můžete nechat editor otevřený a sledovat, jak se vaše změny projeví.

## Psaní vlastního pluginu

Plugin je adresář s `manifest.json` a nějakým QML, jazykem, ve kterém se píšou rozhraní Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden nebo více `kinds` a objekt `entryPoints` ukazující na soubor QML pro každý druh:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponenta, kterou může aktivní lišta umístit do sekce |
| `panel` | Trvalé nebo vyvolané plovoucí okno |
| `overlay` | Celoobrazovkový překryv |
| `menu` | Vyvolaná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Kompletní lišta, která nahradí tu vestavěnou |

Plugin může deklarovat několik druhů najednou: plugin pro média je zároveň `service` i `bar-widget`. Widgety na lištu dostanou navíc blok `barWidget` se zobrazovaným jménem, kategorií, volitelným `defaultSection` a `allowMultiple`, které říká, zda dává smysl mít jich na liště víc než jeden. Většina widgetů to nastavuje na `false`; oddělovače a indikátory to nastavují na `true`.

Než cokoli zveřejníte, zkontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tím se spustí stejné kontroly, které shell provádí při načítání: verze schématu, povinná pole, id, které není vyhrazené, vstupní body, které jsou bezpečnými relativními cestami a skutečně existují, vstupní bod pro každý druh, který jste si nárokovali, a žádné symlinky nikde uvnitř složky.

Pro vývoj pluginů se podívejte do [referenční příručky k shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalogu pluginů první strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co pluginy třetích stran můžou a nemůžou

- Plugin třetí strany dostane rozhraní omezené na svou vlastní službu a životní cyklus, bez přímého přístupu k autentizačním službám. Vizuální pluginy stále sdílejí QML scénu shellu a veškerý kód pluginů běží se vším, na co dosáhne váš uživatelský účet.
- Klon vestavěného pluginu si zachová jen konfiguraci a volání UI, která jeho originál potřeboval.
- Náhradní lišta může zobrazovat nainstalované widgety, ale widget třetí strany, který závisí na své vlastní službě na pozadí, tam může mít omezenou funkčnost, protože lišta nesmí žádat o živou službu jiného pluginu. Pokud takový widget potřebuje svou doprovodnou službu, přepněte zpět na vestavěnou `omarchy.bar`.

### Jak se ukládá stav zapnutí

Stav zapnutí žije v `~/.config/omarchy/shell.json`. Plugin třetí strany je zapnutý právě tehdy, když se jeho id objeví někde v tomto souboru: jako položka rozložení lišty, jako položka v `plugins[]`, nebo jako `bar.id`. U vestavěných pluginů, které nejsou widgety na lištu, je to naopak: jsou ve výchozím stavu zapnuté a vypnou se jen tím, že jsou uvedeny v `disabledPlugins[]`.

## Sdílení vašeho pluginu se světem

Jakmile vytvoříte něco, co se vám líbí, dejte to do veřejného git repozitáře. To je celý distribuční mechanismus: kdokoli pak může spustit `omarchy plugin add` s vaší URL a během několika sekund to bude mít spuštěné.

Aby to lidé skutečně dokázali najít, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to také první místo, kam se podívat, když přemýšlíte, zda už někdo nevytvořil widget, který se právě chystáte psát. Než začnete, projděte si to!
