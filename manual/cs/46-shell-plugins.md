# Pluginy shellu

Téměř všechno, co vidíte na ploše Omarchy, je plugin: horní lišta a každý widget na ní, panely, které z ní vypadávají, celoobrazovkové překryvné vrstvy jako výběr emoji a správce schránky, samotné menu Omarchy, zamykací obrazovka i služby na pozadí, které sledují vaši baterii a v noci zahřívají teplotu barev obrazovky. Všechny běží uvnitř jednoho dlouho žijícího programu s názvem `omarchy-shell`, postaveného na Quickshell.

To je pro vás důležité, protože to znamená, že můžete části plochy vypínat, vyměňovat je, přidávat ty, které vytvořili jiní lidé, nebo psát své vlastní, aniž byste se dotkli jediného řádku zdrojového kódu Omarchy.

Existují dva druhy:

- **Vestavěné pluginy** se dodávají s Omarchy a žijí v `$OMARCHY_PATH/shell/plugins/`. Všechna jejich id začínají na `omarchy.`, jako `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Tato předpona je vyhrazená, takže si ji nemůže nárokovat plugin nikoho jiného.
- **Pluginy třetích stran** je cokoli, co si přidáte sami, vaše vlastní experimenty nebo něco, co jste našli online. Žijí v `~/.config/omarchy/plugins/` a mají omezenější pohled na shell než ty vestavěné.

## Jak zjistit, co máte

```
omarchy plugin list
```

To vypíše každý plugin s jeho id, zda je povolený, zda je vestavěný nebo od třetí strany, jeho druhy a jeho zobrazovaný název. Přidejte `--json`, pokud to předáváte něčemu jinému.

## Zapínání a vypínání

Použijte _Setup > Plugins_ v menu Omarchy (`Super + Space`), které má Enable, Disable, Add, Clone a Remove, každé s výběrem, který nabízí jen pluginy, které pro danou akci dávají smysl. Nebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotná lišta je plugin bez stavu vypnutí. Vždy existuje právě jedna lišta, takže ji nahradíte povolením jiné. Kde widgety na liště sedí, popisuje [horní lišta](09-the-top-bar.md).

## Přidání pluginu, který vytvořil někdo jiný

Začněte na [plugins.omarchy.org](https://plugins.omarchy.org), tržišti pro pluginy shellu Omarchy. Plugin třetí strany je prostě git repozitář se souborem `manifest.json` v kořenu, takže ho přidáte pomocí jeho URL, z _Setup > Plugins > Add Plugin_ nebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Než cokoli udělá, ukáže vám URL a požádá vás o potvrzení. Berte to vážně: plugin je nesandboxovaný kód běžící uvnitř vaší plochy, se vším, kam se dostane váš uživatelský účet. Omarchy udržuje své ověřovací služby mimo dosah pluginu třetí strany, ale to je jediná zeď. Přidávejte jen repozitáře, které jste ochotni spustit, a před povolením si je přečtěte.

Přidání pluginu pouze kopíruje soubory. Stáhne repozitář, zkontroluje, že jde o platný plugin, odmítne, pokud si stejné id už nárokuje jiný plugin, a přesune ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespustí nic z pluginu, nikdy nespustí instalační hook a nikdy nežádá o sudo. Bez `--enable` se zeptá, zda ho chcete zapnout hned, a můžete říct ne a nejdřív si jít přečíst kód.

Chcete-li říct, kam má widget na liště jít, zadejte jeho umístění: `--section tray`, `--index 2`, nebo `--before`/`--after` jiného widgetu. Tím ho zapnete přímo tam, bez dotazování.

### Aktualizace

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, který jste přidali z gitu. Před použitím vám ukáže diff, odmítne aktualizovat, pokud máte místní změny, přes které nedokáže provést fast-forward, a vrátí se zpět, pokud nová verze neprojde validací.

### Odebrání

```
omarchy plugin remove acme.weather
```

Odebrání plugin nejdřív zakáže a pak ho smaže, pokud pocházel z gitu (repozitář je pořád online), nebo ho odpojí, pokud jde o symlink. Ručně vytvořená složka pluginu bez git repozitáře se místo přímého smazání přesune do zálohy s časovým razítkem uvnitř adresáře pluginů.

## Klonování vestavěného pluginu, abyste ho mohli upravit

Tohle je moje oblíbená část. Pokud chcete změnit, jak se vestavěný widget chová, neupravujte soubory v `$OMARCHY_PATH`. Ty patří balíčku a příští aktualizace je přepíše. Místo toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

To zkopíruje celý plugin do `~/.config/omarchy/plugins/dhh.clock` (vaše uživatelské jméno, ne moje), přejmenuje ho na „My Clock“, povolí ho a přepne shell z vestavěného na vaši kopii, přičemž zachová pozici a nastavení stávajícího widgetu na liště. Přidejte `--edit`, abyste nový adresář hned otevřeli ve svém `$EDITOR`, což za vás dělá _Setup > Plugins > Clone Plugin_ z menu.

Předpona s uživatelským jménem udržuje id vašeho klonu jako vaše, takže jeho sdílení nekoliduje s klonem nikoho jiného. Vše, co odkazovalo na `omarchy.clock`, je nasměrováno na váš klon, takže nic dalšího není potřeba aktualizovat. A pokud v tom uděláte nepořádek, `omarchy plugin remove dhh.clock` vrátí zpět vestavěný.

Uložení souboru kdekoli v `~/.config/omarchy/plugins/` plugin automaticky znovu načte, takže můžete nechat editor otevřený a sledovat, jak se vaše změny projeví.

## Psaní vlastního pluginu

Plugin je adresář se souborem `manifest.json` a nějakým QML, jazykem, ve kterém se píší rozhraní Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden nebo více `kinds` a objekt `entryPoints` ukazující na soubor QML pro každý druh:

| Druh | Co to je |
|------|------------|
| `bar-widget` | Komponenta, kterou může aktivní lišta umístit do sekce |
| `panel` | Trvalé nebo vyvolávané plovoucí okno |
| `overlay` | Celoobrazovková překryvná vrstva |
| `menu` | Vyvolávaná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Kompletní lišta, která nahrazuje tu vestavěnou |

Plugin může deklarovat několik druhů najednou: plugin pro média je zároveň `service` i `bar-widget`. Widgety na lištu dostanou navíc blok `barWidget` se zobrazovaným názvem, kategorií, volitelným `defaultSection` a `allowMultiple`, které říká, zda dává smysl mít jich na liště víc než jeden. Většina widgetů si to nastaví na `false`; oddělovače a indikátory si to nastaví na `true`.

Než cokoli zveřejníte, zkontrolujte to:

```
omarchy plugin validate ./my-plugin
```

To spustí stejné kontroly, které shell provádí při načítání: verzi schématu, povinná pole, id, které není vyhrazené, vstupní body, které jsou bezpečnými relativními cestami a skutečně existují, vstupní bod pro každý druh, který jste uvedli, a žádné symlinky nikde uvnitř složky.

Pro vývoj pluginů viz [referenční dokumentaci shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalog pluginů první strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co pluginy třetích stran můžou a nemůžou dělat

- Plugin třetí strany dostane rozhraní omezené na jeho vlastní službu a životní cyklus, bez přímého přístupu k ověřovacím službám. Vizuální pluginy přesto sdílejí QML scénu shellu a veškerý kód pluginů běží se vším, kam se dostane váš uživatelský účet.
- Klon vestavěného pluginu si zachovává pouze volání konfigurace a UI, která jeho originál potřeboval.
- Náhradní lišta může zobrazovat nainstalované widgety, ale widget třetí strany, který závisí na své vlastní službě na pozadí, tam může mít omezenou funkčnost, protože lišta nesmí požadovat živou službu jiného pluginu. Pokud takový widget potřebuje svou doprovodnou službu, přepněte zpět na vestavěnou `omarchy.bar`.

### Jak se ukládá stav povolení

Stav povolení je uložen v `~/.config/omarchy/shell.json`. Plugin třetí strany je povolen právě tehdy, když se jeho id objeví někde v tomto souboru: jako položka rozložení lišty, jako položka v `plugins[]`, nebo jako `bar.id`. U vestavěných pluginů, které nejsou widgety na lištu, je to naopak: ve výchozím nastavení jsou zapnuté a vypnou se pouze tím, že jsou uvedeny v `disabledPlugins[]`.

## Sdílení vašeho pluginu se světem

Jakmile vytvoříte něco, co se vám líbí, dejte to do veřejného git repozitáře. To je celý distribuční mechanismus: kdokoli pak může spustit `omarchy plugin add` s vaší URL a mít to během pár sekund spuštěné.

Aby ho lidé skutečně našli, uveďte ho na [plugins.omarchy.org](https://plugins.omarchy.org). Je to také první místo, kam se podívat, když přemýšlíte, zda už někdo nevytvořil widget, který se chystáte napsat. Než začnete, projděte si ho!
