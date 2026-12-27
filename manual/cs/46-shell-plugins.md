# Pluginy shellu

Téměř všechno, co vidíte na ploše Omarchy, je plugin: horní lišta a každý widget na ní, panely, které z ní vypadávají, celoobrazovkové překryvné vrstvy jako výběr emoji a správce schránky, samotné menu Omarchy, zamykací obrazovka a služby na pozadí, které sledují vaši baterii a v noci vám zahřívají barvy obrazovky. Všechny běží uvnitř jednoho dlouho běžícího programu s názvem `omarchy-shell`, který je postavený na Quickshell.

Pro vás je to důležité proto, že díky tomu můžete části plochy vypínat, vyměňovat je, přidávat ty, které vytvořili jiní lidé, nebo psát vlastní, aniž byste se dotkli jediného řádku zdrojového kódu Omarchy.

Existují dva druhy:

- **Vestavěné pluginy** se dodávají s Omarchy a nacházejí se v `$OMARCHY_PATH/shell/plugins/`. Všechna jejich id začínají na `omarchy.`, jako třeba `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Tato předpona je vyhrazená, takže si ji nemůže nárokovat plugin nikoho jiného.
- **Pluginy třetích stran** je cokoli, co si přidáte sami, vaše vlastní experimenty nebo něco, co jste našli na internetu. Nacházejí se v `~/.config/omarchy/plugins/` a mají omezenější přístup k shellu než ty vestavěné.

## Jak zjistíte, co máte

```
omarchy plugin list
```

Tím se vypíše každý plugin s jeho id, informací, zda je zapnutý, zda je vestavěný nebo od třetí strany, jeho druhy a jeho zobrazovaný název. Pokud výstup předáváte něčemu jinému, přidejte `--json`.

## Zapínání a vypínání

Použijte _Setup > Plugins_ v menu Omarchy (`Super + Space`), které obsahuje Enable, Disable, Add, Clone a Remove, každé s výběrem, který nabízí jen pluginy, u nichž daná akce dává smysl. Nebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotná lišta je plugin, který nemá vypnutý stav. Vždy existuje právě jedna lišta, takže ji nahrazujete tak, že zapnete jinou. Umístění widgetů na liště popisuje [horní lišta](09-the-top-bar.md).

Autorizační výzvy plochy Omarchy (Polkit) potřebují zamykací obrazovku k potvrzení, že máte odemčeno. Pokud vypnete `omarchy.lock` bez fungující náhrady, plocha bude požadavky odmítat bez zobrazení výzvy, i když plochu právě používáte. Spusťte `omarchy plugin enable omarchy.lock` a akci zkuste znovu. Tohle nemění, jak v terminálu funguje `sudo`.

## Přidání pluginu, který vytvořil někdo jiný

Začněte na [plugins.omarchy.org](https://plugins.omarchy.org), tržišti pro pluginy shellu Omarchy. Plugin třetí strany je prostě git repozitář se souborem `manifest.json` v kořenovém adresáři, takže ho přidáte pomocí jeho URL, přes _Setup > Plugins > Add_ nebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Než cokoli udělá, ukáže vám URL a požádá vás o potvrzení. Berte to vážně: plugin je kód bez sandboxu, který běží uvnitř vaší plochy se vším, na co dosáhne váš uživatelský účet. Omarchy své ověřovací služby před pluginem třetí strany chrání, ale to je jediná zeď. Přidávejte jen repozitáře, které jste ochotni spouštět, a než je zapnete, přečtěte si je.

Přidání pluginu pouze kopíruje soubory. Stáhne repozitář, zkontroluje, zda jde o platný plugin, odmítne ho, pokud si stejné id už nárokuje jiný plugin, a přesune ho do `~/.config/omarchy/plugins/<id>/`. Nikdy z pluginu nic nespouští, nikdy nespouští instalační hook a nikdy nežádá o sudo. Bez `--enable` se zeptá, zda ho chcete zapnout hned, a vy můžete říct ne a nejprve si přečíst kód.

Pokud chcete určit, kam má widget lišty patřit, zadejte umístění: `--section tray`, `--index 2` nebo `--before`/`--after` jiného widgetu. Tím ho tam rovnou zapnete, bez ptaní.

### Aktualizace

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, který jste přidali z gitu. Před použitím vám ukáže diff, odmítne aktualizaci, pokud máte místní změny, přes které nedokáže provést fast-forward, a vrátí se zpět, pokud nová verze neprojde kontrolou.

### Odstraňování

```
omarchy plugin remove acme.weather
```

Odstranění plugin nejprve vypne a poté ho smaže, pokud pocházel z gitu (repozitář je stále online), nebo ho odpojí, pokud jde o symlink. Ručně vytvořená složka pluginu bez git repozitáře se místo okamžitého smazání přesune do zálohy s časovým razítkem uvnitř adresáře pluginů.

## Naklonování vestavěného pluginu, abyste ho mohli upravit

Tohle je moje oblíbená část. Pokud chcete změnit, jak se vestavěný widget chová, neupravujte soubory v `$OMARCHY_PATH`. Ty patří balíčku a příští aktualizace je přepíše. Místo toho si ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tím se celý plugin zkopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše uživatelské jméno, ne moje), přejmenuje se na "My Clock", zapne se a shell se přepne z vestavěného pluginu na vaši kopii, přičemž se zachová pozice a nastavení stávajícího widgetu na liště. Přidejte `--edit`, aby se nový adresář hned otevřel ve vašem `$EDITOR`, což za vás udělá i menu _Setup > Plugins > Clone_.

Předpona s uživatelským jménem zajišťuje, že id vašeho klonu zůstane vaše, takže jeho sdílení nebude kolidovat s klonem nikoho jiného. Všechno, co odkazovalo na `omarchy.clock`, se přesměruje na váš klon, takže nic dalšího není potřeba aktualizovat. A pokud to pokazíte, `omarchy plugin remove dhh.clock` vrátí zpět ten vestavěný.

Uložení souboru kdekoli v `~/.config/omarchy/plugins/` plugin automaticky znovu načte, takže můžete editor nechat otevřený a sledovat, jak se vaše změny projevují.

## Psaní vlastního pluginu

Plugin je adresář se souborem `manifest.json` a trochou QML, jazyka, ve kterém se píší rozhraní Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden nebo více `kinds` a objekt `entryPoints`, který pro každý druh ukazuje na soubor QML:

| Kind | Co to je |
|------|------------|
| `bar-widget` | Komponenta, kterou může aktivní lišta umístit do sekce |
| `panel` | Trvalé nebo vyvolávané plovoucí okno |
| `overlay` | Celoobrazovková překryvná vrstva |
| `menu` | Vyvolávaná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Úplná lišta, která nahrazuje tu vestavěnou |

Plugin může deklarovat několik druhů najednou: plugin pro média je zároveň `service` i `bar-widget`. Widgety lišty dostávají navíc blok `barWidget` se zobrazovaným názvem, kategorií, volitelným `defaultSection` a `allowMultiple`, které říká, zda dává smysl mít jich na liště více než jeden. Většina widgetů to nastavuje na `false`; oddělovače a indikátory to nastavují na `true`.

Než cokoli zveřejníte, zkontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tím se spustí stejné kontroly, jaké shell provádí při načítání: verze schématu, povinná pole, id, které není vyhrazené, vstupní body, které jsou bezpečnými relativními cestami a skutečně existují, vstupní bod pro každý druh, který jste deklarovali, a žádné symlinky kdekoli uvnitř složky.

Pro vývoj pluginů viz [reference shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalog pluginů první strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co pluginy třetích stran smí a nesmí dělat

- Plugin třetí strany dostává rozhraní omezené na svou vlastní službu a životní cyklus, bez přímého přístupu k ověřovacím službám. Vizuální pluginy i nadále sdílejí QML scénu shellu a veškerý kód pluginu běží se vším, na co dosáhne váš uživatelský účet.
- Klon vestavěného pluginu si ponechává pouze volání konfigurace a UI, která jeho originál potřeboval.
- Náhradní lišta může zobrazovat nainstalované widgety, ale widget třetí strany, který závisí na své vlastní službě na pozadí, tam může mít omezenou funkčnost, protože lišta nesmí požadovat živou službu jiného pluginu. Pokud takový widget potřebuje svou doprovodnou službu, přepněte zpět na vestavěnou `omarchy.bar`.

### Jak se ukládá zapnutý stav

Zapnutý stav se ukládá v `~/.config/omarchy/shell.json`. Plugin třetí strany je zapnutý přesně tehdy, když se jeho id objeví kdekoli v tomto souboru: jako položka rozvržení lišty, jako položka v `plugins[]` nebo jako `bar.id`. U vestavěných pluginů, které nejsou widgety lišty, je to naopak: ve výchozím stavu jsou zapnuté a vypnou se pouze tehdy, když jsou uvedeny v `disabledPlugins[]`.

## Sdílení vašeho pluginu se světem

Jakmile vytvoříte něco, co se vám líbí, dejte to do veřejného git repozitáře. To je celý distribuční mechanismus: kdokoli pak může spustit `omarchy plugin add` s vaší URL a během několika sekund to bude mít spuštěné.

Aby ho lidé skutečně našli, uveďte ho na [plugins.omarchy.org](https://plugins.omarchy.org). Je to také první místo, kam se podívat, když přemýšlíte, zda už někdo nevytvořil widget, který se právě chystáte napsat. Prohlédněte si to, než začnete!
