# Pluginy shellu

Takmer všetko, čo vidíte na pracovnej ploche Omarchy, je plugin: horný panel a každý widget na ňom, panely, ktoré z neho vypadávajú, celoobrazovkové prekrytia ako výber emoji a správca schránky, samotné menu Omarchy, uzamknutá obrazovka a služby na pozadí, ktoré sledujú vašu batériu a v noci vám zohrievajú obrazovku. Všetky bežia vnútri jedného programu s dlhou životnosťou s názvom `omarchy-shell`, postaveného na Quickshell.

Dôležité je to pre vás preto, lebo to znamená, že môžete časti pracovnej plochy vypnúť, vymeniť ich, pridať tie, ktoré vytvorili iní ľudia, alebo napísať vlastné, bez toho, aby ste sa dotkli jediného riadka zdrojového kódu Omarchy.

Existujú dva druhy:

- **Vstavané pluginy** sa dodávajú s Omarchy a nachádzajú sa v `$OMARCHY_PATH/shell/plugins/`. Všetky ich id začínajú na `omarchy.`, ako napríklad `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Táto predpona je vyhradená, takže si ju nemôže nárokovať plugin nikoho iného.
- **Pluginy tretích strán** je čokoľvek, čo si pridáte sami, vaše vlastné experimenty alebo niečo, čo ste našli online. Nachádzajú sa v `~/.config/omarchy/plugins/` a získavajú obmedzenejší pohľad na shell než vstavané pluginy.

## Ako zistiť, čo máte

```
omarchy plugin list
```

Tento príkaz vypíše každý plugin s jeho id, či je povolený, či je vstavaný alebo od tretej strany, jeho druhy a jeho zobrazované meno. Pridajte `--json`, ak to posielate niečomu inému.

## Zapínanie a vypínanie

Použite _Nastavenie > Pluginy_ v menu Omarchy (`Super + Space`), ktoré má Povoliť, Zakázať, Pridať, Klonovať a Odstrániť, každé s výberom, ktorý ponúka len pluginy, ktoré majú pre danú akciu zmysel. Alebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotný panel je plugin bez stavu vypnutia. Vždy existuje práve jeden panel, takže ho nahradíte povolením iného. Kde widgety na paneli sedia, je popísané v [hornom paneli](09-the-top-bar.md).

Autorizačné výzvy pracovnej plochy Omarchy (Polkit) potrebujú uzamknutú obrazovku na potvrdenie, že ste odomknutí. Ak zakážete `omarchy.lock` bez funkčnej náhrady, pracovná plocha odmietne požiadavky bez zobrazenia výzvy, aj keď práve používate pracovnú plochu. Spustite `omarchy plugin enable omarchy.lock` a skúste akciu znova. Toto nemení, ako `sudo` funguje v termináli.

## Pridanie pluginu, ktorý vytvoril niekto iný

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), trhovisku pre shell pluginy Omarchy. Plugin tretej strany je len git repozitár s `manifest.json` v jeho koreni, takže jeden pridáte pomocou jeho URL, z _Nastavenie > Pluginy > Pridať_ alebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Skôr než urobí čokoľvek, ukáže vám URL a požiada vás o potvrdenie. Berte to vážne: plugin je kód bez sandboxu, ktorý beží vnútri vašej pracovnej plochy, so všetkým, na čo môže dosiahnuť váš používateľský účet. Omarchy chráni svoje autentifikačné služby mimo dosahu pluginu tretej strany, ale to je jediná stena. Pridávajte len repozitáre, ktoré ste ochotní spustiť, a prečítajte si ich skôr, než ich povolíte.

Pridanie pluginu len skopíruje súbory. Stiahne repozitár, skontroluje, že je to platný plugin, odmietne, ak si iný plugin už nárokuje rovnaké id, a presunie ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespustí nič z pluginu, nikdy nevykoná inštalačný hook a nikdy si nepýta sudo. Bez `--enable` sa opýta, či ho chcete mať teraz zapnutý, a môžete povedať nie a najprv si ísť prečítať kód.

Ak chcete povedať, kam widget panela patrí, dajte mu umiestnenie: `--section tray`, `--index 2` alebo `--before`/`--after` iný widget. To ho zapne priamo tam, bez pýtania.

### Aktualizácia

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, ktorý ste pridali z gitu. Ukáže vám diff pred jeho použitím a odmietne aktualizácie, ktoré by prepísali lokálne úpravy alebo ignorované súbory. Aktualizáciu overí spolu s akýmikoľvek zachovanými lokálnymi úpravami pred zmenou nainštalovanej kópie. Ak overenie zlyhá, nainštalovaná verzia a lokálne úpravy zostanú tak, ako boli.

### Odstránenie

```
omarchy plugin remove acme.weather
```

Odstránenie najprv plugin zakáže, potom ho vymaže, ak pochádzal z gitu (repozitár je stále online), alebo ho odpojí, ak je to symlink. Ručne vytvorený priečinok pluginu bez git repozitára sa namiesto priameho vymazania presunie do zálohy s časovou pečiatkou vnútri adresára pluginov.

## Klonovanie vstavaného pluginu na jeho úpravu

Toto je moja obľúbená časť. Ak chcete zmeniť, ako sa vstavaný widget správa, neupravujte súbory pod `$OMARCHY_PATH`. Tie patria balíku a ďalšia aktualizácia ich prepíše. Namiesto toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

To skopíruje celý plugin do `~/.config/omarchy/plugins/dhh.clock` (vaše používateľské meno, nie moje), premenuje ho na „Moje hodiny“, povolí ho a prepne shell zo vstavaného na vašu kópiu, pričom zachová pozíciu a nastavenia existujúceho widgetu panela. Pridajte `--edit`, aby sa nový adresár hneď otvoril vo vašom `$EDITOR`, čo menu _Nastavenie > Pluginy > Klonovať_ robí za vás.

Predpona používateľského mena drží id vášho klonu ako vaše, takže pri zdieľaní nekoliduje s nikým iným. Čokoľvek, čo odkazovalo na `omarchy.clock`, je nasmerované na váš klon, takže nič iné netreba aktualizovať. A ak v tom narobíte neporiadok, `omarchy plugin remove dhh.clock` vráti späť vstavaný plugin.

Uloženie súboru kdekoľvek pod `~/.config/omarchy/plugins/` automaticky znova načíta plugin, takže editor môžete nechať otvorený a sledovať, ako sa vaše zmeny prejavia.

## Písanie vlastného pluginu

Plugin je adresár s `manifest.json` a nejakým QML, jazykom, v ktorom sú písané rozhrania Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden alebo viacero `kinds` a objekt `entryPoints` ukazujúci na QML súbor pre každý druh:

| Druh | Čo to je |
|------|------------|
| `bar-widget` | Komponent, ktorý aktívny panel môže umiestniť do sekcie |
| `panel` | Trvalé alebo vyvolané plávajúce okno |
| `overlay` | Celoobrazovkové prekrytie |
| `menu` | Vyvolaná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Úplný panel, ktorý nahrádza vstavaný |

Plugin môže deklarovať niekoľko druhov naraz: mediálny plugin je `service` aj `bar-widget`. Widgety panela získajú extra blok `barWidget` so zobrazovaným menom, kategóriou, voliteľným `defaultSection` a `allowMultiple`, ktoré hovorí, či má zmysel mať na paneli viac než jeden. Väčšina widgetov to nastavuje na `false`; rozdeľovače a indikátory to nastavujú na `true`.

Skôr než čokoľvek zverejníte, skontrolujte to:

```
omarchy plugin validate ./my-plugin
```

To spustí rovnaké kontroly, aké shell robí pri načítaní: verziu schémy, povinné polia, id, ktoré nie je vyhradené, vstupné body, ktoré sú bezpečnými relatívnymi cestami a skutočne existujú, vstupný bod pre každý druh, ktorý ste si nárokovali, a žiadne symlinky nikde vnútri priečinka.

Pre vývoj pluginov pozrite [referenčnú príručku shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalóg vlastných pluginov](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Čo pluginy tretích strán môžu a nemôžu robiť

- Plugin tretej strany získava rozhranie obmedzené na svoju vlastnú službu a životný cyklus, bez priameho prístupu k autentifikačným službám. Vizuálne pluginy stále zdieľajú QML scénu shellu a všetok kód pluginov beží so všetkým, na čo môže dosiahnuť váš používateľský účet.
- Klon vstavaného pluginu si ponecháva len konfiguráciu a volania UI, ktoré jeho originál potreboval.
- Náhradný panel môže zobrazovať nainštalované widgety, ale widget tretej strany, ktorý závisí od svojej vlastnej služby na pozadí, tam môže mať obmedzenú funkčnosť, pretože panel nesmie požiadať o živú službu iného pluginu. Prepnite späť na vstavaný `omarchy.bar`, ak taký widget potrebuje svoju sprievodnú službu.

### Ako sa ukladá stav povolenia

Stav povolenia žije v `~/.config/omarchy/shell.json`. Plugin tretej strany je povolený presne vtedy, keď sa jeho id objaví niekde v tom súbore: ako položka rozloženia panela, ako položka v `plugins[]` alebo ako `bar.id`. Vstavané pluginy, ktoré nie sú widgetmi panela, to majú naopak: predvolene sú zapnuté a vypnú sa len tým, že sú uvedené v `disabledPlugins[]`.

## Zdieľanie vášho pluginu so svetom

Keď vytvoríte niečo, čo sa vám páči, vložte to do verejného git repozitára. To je celý distribučný mechanizmus: ktokoľvek potom môže spustiť `omarchy plugin add` na vašu URL a mať to spustené v priebehu sekúnd.

Aby ste ľuďom pomohli to skutočne nájsť, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to tiež prvé miesto, kam sa pozrieť, keď premýšľate, či už niekto nevytvoril widget, ktorý sa chystáte napísať. Prehliadnite si ho, skôr než začnete!
