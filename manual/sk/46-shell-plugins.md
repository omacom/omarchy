# Pluginy shellu

Takmer všetko, čo vidíte na pracovnej ploche Omarchy, je plugin: horný panel a každý widget na ňom, panely, ktoré sa z neho vysúvajú, celoobrazovkové prekrytia ako výber emoji a správca schránky, samotné menu Omarchy, uzamykacia obrazovka a služby na pozadí, ktoré sledujú vašu batériu a v noci zohrievajú obrazovku. Všetky bežia vnútri jedného dlho žijúceho programu s názvom `omarchy-shell`, postaveného na Quickshell.

Je to pre vás dôležité preto, lebo môžete časti pracovnej plochy vypínať, vymieňať ich, pridávať tie, ktoré vytvorili iní, alebo písať vlastné, a to bez toho, aby ste sa dotkli jediného riadku zdrojového kódu Omarchy.

Existujú dva druhy:

- **Vstavané pluginy** sa dodávajú s Omarchy a nachádzajú sa v `$OMARCHY_PATH/shell/plugins/`. Všetky ich id začínajú na `omarchy.`, napríklad `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Táto predpona je vyhradená, takže si ju nemôže nárokovať plugin nikoho iného.
- **Pluginy tretích strán** sú všetko, čo si pridáte sami, vaše vlastné experimenty alebo niečo, čo ste našli online. Nachádzajú sa v `~/.config/omarchy/plugins/` a majú obmedzenejší prístup k shellu než vstavané pluginy.

## Ako zistíte, čo máte

```
omarchy plugin list
```

Zobrazí každý plugin s jeho id, informáciou, či je zapnutý, či je vstavaný alebo od tretej strany, jeho druhmi a jeho zobrazovaným názvom. Pridajte `--json`, ak ho posielate niečomu inému.

## Zapínanie a vypínanie

Použite _Nastavenia > Pluginy_ v menu Omarchy (`Super + Space`), kde nájdete Zapnúť, Vypnúť, Pridať, Klonovať a Odstrániť, pričom každá akcia má výber, ktorý ponúka len pluginy, pri ktorých daná akcia dáva zmysel. Alebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotný panel je plugin bez stavu vypnutia. Vždy existuje práve jeden panel, takže ho nahradíte zapnutím iného. Kde sa widgety na paneli nachádzajú, popisuje [horný panel](09-the-top-bar.md).

Autorizačné výzvy pracovnej plochy Omarchy (Polkit) potrebujú uzamykaciu obrazovku, aby potvrdili, že ste odomknutí. Ak vypnete `omarchy.lock` bez fungujúcej náhrady, pracovná plocha odmietne požiadavky bez zobrazenia výzvy, a to aj počas toho, ako pracovnú plochu používate. Spustite `omarchy plugin enable omarchy.lock` a skúste akciu znova. Toto nemení spôsob, akým `sudo` funguje v termináli.

## Pridanie pluginu, ktorý vytvoril niekto iný

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), trhovisku pre shell pluginy Omarchy. Plugin tretej strany je jednoducho git repozitár s `manifest.json` vo svojom koreni, takže ho pridáte pomocou jeho URL, cez _Nastavenia > Pluginy > Pridať_ alebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Skôr než niečo urobí, ukáže vám URL a požiada vás o potvrdenie. Berte to vážne: plugin je neizolovaný kód bežiaci vnútri vašej pracovnej plochy so všetkým, k čomu má prístup váš používateľský účet. Omarchy uchováva svoje autentifikačné služby mimo dosahu pluginu tretej strany, ale to je jediná stena. Pridávajte len repozitáre, ktoré ste ochotní spustiť, a prečítajte si ich, skôr než ich zapnete.

Pridanie pluginu len skopíruje súbory. Stiahne repozitár, skontroluje, či ide o platný plugin, odmietne ho, ak si rovnaké id už nárokuje iný plugin, a presunie ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespustí nič z pluginu, nikdy nespustí inštalačný hook a nikdy nepožaduje sudo. Bez `--enable` sa opýta, či ho chcete zapnúť hneď teraz, a môžete povedať nie a najprv si prečítať kód.

Ak chcete určiť, kam pôjde widget panela, zadajte umiestnenie: `--section tray`, `--index 2` alebo `--before`/`--after` iný widget. Tým ho tam hneď zapnete bez opýtania.

### Aktualizácia

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, ktorý ste pridali z git. Pred použitím vám ukáže diff, odmietne aktualizovať, ak máte lokálne zmeny, cez ktoré nevie urobiť fast-forward, a vráti sa späť, ak nová verzia neprejde validáciou.

### Odstránenie

```
omarchy plugin remove acme.weather
```

Odstránenie najprv plugin vypne a potom ho odstráni, ak pochádzal z git (repozitár je stále online), alebo ho odpojí, ak ide o symlink. Ručne vytvorený priečinok pluginu bez git repozitára sa namiesto okamžitého odstránenia presunie do zálohy s časovou značkou vnútri priečinka pluginov.

## Klonovanie vstavaného pluginu, keď ho chcete upraviť

Toto je moja obľúbená časť. Ak chcete zmeniť správanie vstavaného widgetu, neupravujte súbory v `$OMARCHY_PATH`. Tie patria balíku a ďalšia aktualizácia ich prepíše. Namiesto toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tým sa celý plugin skopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše používateľské meno, nie moje), premenuje sa na „Moje hodiny“, zapne sa a shell sa prepne zo vstavanej verzie na vašu kópiu, pričom sa zachová pozícia a nastavenia existujúceho widgetu panela. Pridajte `--edit`, aby sa nový priečinok hneď otvoril vo vašom `$EDITOR`, čo za vás robí aj menu cez _Nastavenia > Pluginy > Klonovať_.

Predpona s používateľským menom zabezpečí, že id vášho klonu patrí vám, takže jeho zdieľanie nebude kolidovať s klonom nikoho iného. Všetko, čo odkazovalo na `omarchy.clock`, sa presmeruje na váš klon, takže nič iné netreba aktualizovať. A ak to pokazíte, `omarchy plugin remove dhh.clock` vráti vstavanú verziu späť.

Uloženie súboru kdekoľvek v `~/.config/omarchy/plugins/` plugin automaticky znova načíta, takže môžete nechať editor otvorený a sledovať, ako sa vaše zmeny prejavujú.

## Vytvorenie vlastného pluginu

Plugin je priečinok s `manifest.json` a trochou QML, jazyka, v ktorom sú napísané rozhrania Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden alebo viac `kinds` a objekt `entryPoints` ukazujúci na QML súbor pre každý druh:

| Druh | Čo to je |
|------|------------|
| `bar-widget` | Komponent, ktorý môže aktívny panel umiestniť do sekcie |
| `panel` | Trvalé alebo vyvolateľné plávajúce okno |
| `overlay` | Celoobrazovkové prekrytie |
| `menu` | Vyvolateľná plocha menu |
| `service` | Singleton na pozadí bez UI |
| `bar` | Úplný panel, ktorý nahrádza vstavaný |

Plugin môže deklarovať niekoľko druhov naraz: mediálny plugin je zároveň `service` aj `bar-widget`. Widgety panela dostanú navyše blok `barWidget` so zobrazovaným názvom, kategóriou, voliteľným `defaultSection` a `allowMultiple`, ktoré určuje, či dáva zmysel mať ich na paneli viac než jeden. Väčšina widgetov ho nastavuje na `false`; rozdeľovače a indikátory ho nastavujú na `true`.

Skôr než niečo zverejníte, skontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tým sa spustia rovnaké kontroly, aké shell vykonáva pri načítaní: verzia schémy, povinné polia, id, ktoré nie je vyhradené, vstupné body, ktoré sú bezpečnými relatívnymi cestami a skutočne existujú, vstupný bod pre každý druh, ktorý ste deklarovali, a žiadne symlinky nikde vnútri priečinka.

Pri vývoji pluginov si pozrite [referenčnú dokumentáciu shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalóg vlastných pluginov](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Čo pluginy tretích strán môžu a čo nemôžu

- Plugin tretej strany dostane rozhranie obmedzené na jeho vlastnú službu a životný cyklus, bez priameho prístupu k autentifikačným službám. Vizuálne pluginy stále zdieľajú QML scénu shellu a všetok kód pluginov beží so všetkým, k čomu má prístup váš používateľský účet.
- Klon vstavaného pluginu si zachová len konfiguračné a UI volania, ktoré jeho originál potreboval.
- Náhradný panel môže zobrazovať nainštalované widgety, ale widget tretej strany, ktorý závisí od svojej vlastnej služby na pozadí, tam môže mať obmedzenú funkčnosť, pretože panel nesmie požadovať živú službu iného pluginu. Prepnite späť na vstavaný `omarchy.bar`, ak takýto widget potrebuje svoju sprievodnú službu.

### Ako sa ukladá stav zapnutia

Stav zapnutia sa nachádza v `~/.config/omarchy/shell.json`. Plugin tretej strany je zapnutý presne vtedy, keď sa jeho id objaví niekde v tomto súbore: ako položka rozloženia panela, ako položka v `plugins[]` alebo ako `bar.id`. Pri vstavaných pluginoch, ktoré nie sú widgetmi panela, je to naopak: predvolene sú zapnuté a vypnú sa len tým, že sú uvedené v `disabledPlugins[]`.

## Zdieľanie vášho pluginu so svetom

Keď vytvoríte niečo, čo sa vám páči, umiestnite to do verejného git repozitára. To je celý distribučný mechanizmus: ktokoľvek potom môže spustiť `omarchy plugin add` s vašou URL a mať to spustené v priebehu sekúnd.

Aby to ľudia skutočne vedeli nájsť, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to tiež prvé miesto, kam sa pozrieť, keď premýšľate, či už niekto nevytvoril widget, ktorý sa chystáte napísať. Prezrite si to, skôr než začnete!
