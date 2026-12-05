# Pluginy shellu

Desktop Omarchy běží jako jediný dlouho žijící proces Quickshellu s názvem `omarchy-shell` a téměř všechno, co vidíte na obrazovce, je plugin uvnitř něj. Lišta je plugin. Stejně tak panely, které z ní vyskakují, celoobrazovkové překryvy jako výběr emoji a správce schránky, samotné menu Omarchy, zamykací obrazovka, dialog polkit i služby bez rozhraní, které hlídají vaši baterii a v noci zahřívají barvy obrazovky.

To není jen implementační detail. Znamená to, že můžete části desktopu vypínat, vyměňovat je za jiné, nebo si psát vlastní, aniž byste sáhli na jediný řádek zdrojového kódu Omarchy.

Pluginy přímo od Omarchy se dodávají s Omarchy a žijí v `$OMARCHY_PATH/shell/plugins/`. Cokoli přidáte sami — vlastní experimenty, nebo něco, co jste našli na GitHubu — žije v `~/.config/omarchy/plugins/`. Oboje se při spuštění objevuje stejným způsobem, vestavěné pluginy ale dostávají důvěryhodná rozhraní shellu, zatímco pluginy třetích stran dostávají omezené rozhraní vymezené jen na jejich vlastní službu a životní cyklus. Klony vestavěných pluginů si ponechávají jen konfiguraci specifickou pro daný zdroj a volání rozhraní potřebná pro původní chování.

## Jak zjistit, co máte

```
omarchy plugin list
```

Tím se vypíše každý nalezený plugin s jeho id, zda je povolený, zda jde o vestavěný plugin, nebo plugin třetí strany, jeho druhy a jeho zobrazované jméno. Přidejte `--json`, pokud výstupem krmíte něco jiného.

Id pluginů mají vlastní jmenný prostor. Všechny vestavěné začínají na `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — a tento jmenný prostor je rezervovaný, takže si ho plugin třetí strany nikdy nemůže nárokovat.

## Zapínání a vypínání

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Nebo použijte menu: _Nastavení > Pluginy_ má položky Povolit, Zakázat, Přidat, Naklonovat a Odebrat, každou s výběrem, který nabízí jen pluginy, které pro danou akci dávají smysl.

Stav povolení se ukládá do `~/.config/omarchy/shell.json` a pravidlo se pro oba druhy pluginů mírně liší. Plugin třetí strany je povolený přesně tehdy, když se jeho id někde v tomto souboru objeví — jako položka rozložení lišty, jako položka v `plugins[]`, nebo jako `bar.id`. Vestavěné pluginy, které nejsou widgety lišty, to mají naopak: jsou ve výchozím stavu zapnuté a vypnou se jen tím, že jsou uvedené v `disabledPlugins[]`.

Plnohodnotný plugin lišty žádný vypnutý stav vůbec nemá. Vždy existuje právě jedna lišta, takže ji nahradíte povolením jiné. Umístění widgetů lišty popisuje [horní lišta](05-the-top-bar.md).

## Přidání pluginu z gitu

Plugin třetí strany je prostě git repozitář s `manifest.json` v jeho kořeni.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Než udělá cokoli dalšího, řekne vám na rovinu, že pluginy běží jako libovolný, nesandboxovaný kód uvnitř vašeho dlouho žijícího procesu shellu, ukáže vám adresu URL a požádá vás o potvrzení. Berte to vážně. Rozhraní pluginů třetích stran přímo nezpřístupňuje ověřovací služby a náhradní lišta dostává jen omezené možnosti pro nakonfigurované neověřovací UI. Vizuální pluginy stále sdílejí QML scénu shellu a mohou procházet běžné nadřazené objekty, přičemž veškerý kód pluginů běží se vším, na co dosáhne váš uživatelský účet. Stav ověření je chráněný zvlášť tím, že tyto služby zůstávají mimo dosažitelný graf hostitelských objektů. Přidávejte jen repozitáře, které jste ochotni spouštět, a než je povolíte, přečtěte si je.

Náhradní lišta může vykreslovat nainstalované widgety, ale widgety třetích stran založené na službách tam mohou mít omezenou funkčnost, protože lišta nesmí žádat o živý objekt služby jiného pluginu. Pokud takový widget potřebuje svou doprovodnou službu, přepněte zpět na vestavěnou `omarchy.bar`.

Potom repozitář naklonuje do přípravného adresáře, ověří manifest, odmítne instalaci, pokud si toto id už nárokuje jiný plugin, a přesune ho do `~/.config/omarchy/plugins/<id>/`. Bez `--enable` se zeptá, zda ho chcete zapnout hned, a můžete říct ne a jít si nejdřív přečíst kód. Chcete-li říct, kam má widget lišty jít, zadejte umístění — `--section tray`, `--index 2`, nebo `--before`/`--after` jiný widget — čímž se tam rovnou zapne, bez jakýchkoli otázek. Nikdy nespouští nic z pluginu, nikdy nespouští instalační hook a nikdy nežádá o sudo — naklonuje soubory, zkontroluje manifest a přes IPC přepne jeden bit.

Aktualizace je fast-forward pull téhož checkoutu:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý git spravovaný plugin, který máte. Než změnu použije, ukáže vám diff, odmítne aktualizovat, pokud máte místní změny, přes které nedokáže udělat fast-forward, a provede rollback, pokud nová revize neprojde ověřením.

```
omarchy plugin remove acme.weather
```

Odebrání plugin nejdřív zakáže a potom ho smaže, pokud jde o git checkout (repozitář stále existuje upstream), nebo zruší jeho propojení, pokud jde o symlink. Ručně vytvořená složka pluginu bez git repozitáře se místo okamžitého smazání přesune do zálohy s časovým razítkem uvnitř adresáře pluginů.

## Naklonování vestavěného pluginu, abyste ho mohli upravit

Tohle je moje oblíbená část. Pokud chcete změnit, jak se vestavěný widget chová, neupravujte soubory pod `$OMARCHY_PATH` — ty patří balíčku a příští aktualizace je přepíše. Místo toho si ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tím se celý plugin zkopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše uživatelské jméno, ne moje), přejmenuje se na "My Clock", povolí se a shell se přepne z vestavěného pluginu na vaši kopii — se zachováním pozice a nastavení stávajícího widgetu lišty. Přidejte `--edit`, aby se nový adresář hned otevřel ve vašem `$EDITOR`, což je to, co pro vás dělá menu _Nastavení > Pluginy > Naklonovat plugin_.

Předpona z uživatelského jména zajišťuje, že id vašeho klonu zůstane vaše, takže sdílení nebude kolidovat s nikým jiným. Volání na původní vestavěné id se směrují na váš klon, takže nic, co odkazovalo na `omarchy.clock`, není potřeba aktualizovat. A pokud v tom naděláte nepořádek, `omarchy plugin remove dhh.clock` vrátí zpět vestavěný plugin.

Uložení souboru kdekoli pod `~/.config/omarchy/plugins/` automaticky znovu načte kód pluginu, takže můžete nechat editor otevřený a sledovat, jak vaše změny přistávají.

## Psaní vlastního pluginu

Plugin je adresář s `manifest.json` a trochou QML. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden nebo více `kinds` a objekt `entryPoints` ukazující na QML soubor pro každý druh:

| Druh | Co to je |
|------|------------|
| `bar-widget` | Komponenta, kterou aktivní lišta může vložit do sekce |
| `panel` | Trvalé nebo vyvolávané plovoucí okno |
| `overlay` | Celoobrazovkový překryv |
| `menu` | Vyvolávaná plocha menu |
| `service` | Singleton bez rozhraní a bez UI |
| `bar` | Plnohodnotná lišta, která nahrazuje tu vestavěnou |

Plugin může deklarovat několik druhů najednou — plugin pro média je zároveň `service` i `bar-widget`. Widgety lišty dostávají navíc blok `barWidget` se zobrazovaným jménem, kategorií, volitelným `defaultSection` a `allowMultiple`, které říká, zda dává smysl mít jich na liště víc než jeden. Většina widgetů ho nastavuje na `false`; odstupy a indikátory ho nastavují na `true`.

Než cokoli zveřejníte, zkontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tím se spustí stejné kontroly, které shell dělá při načítání: verze schématu, povinná pole, id, které není rezervované, vstupní body, které jsou bezpečnými relativními cestami a skutečně existují, vstupní bod pro každý druh, který jste si nárokovali, a žádné symlinky nikde uvnitř složky.

Pro vývoj pluginů se podívejte na [referenční příručku shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalog vestavěných pluginů](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Sdílení vašeho pluginu se světem

Jakmile vytvoříte něco, co se vám líbí, dejte to do veřejného git repozitáře. To je celý distribuční mechanismus — kdokoli pak může spustit `omarchy plugin add` na vaši adresu URL a během několika sekund to mít spuštěné.

Aby to lidé mohli skutečně najít, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). To je tržiště pro pluginy shellu Omarchy a první místo, kam se podívat, když si říkáte, zda už někdo nevytvořil widget, který se právě chystáte psát. Prolistujte si ho, než začnete!
