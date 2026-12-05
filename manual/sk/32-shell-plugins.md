# Pluginy shellu

Desktop Omarchy beží ako jeden dlho žijúci proces Quickshell s názvom `omarchy-shell` a takmer všetko, čo vidíte na obrazovke, je plugin v ňom. Panel je plugin. Rovnako aj panely, ktoré z neho vypadávajú, celoobrazovkové prekrytia ako výber emoji a správca schránky, samotné menu Omarchy, uzamykacia obrazovka, dialóg polkit a headless služby, ktoré sledujú vašu batériu a v noci vám ohrievajú obrazovku.

To nie je len implementačný detail. Znamená to, že môžete časti desktopu vypnúť, vymeniť ich alebo si napísať vlastné bez toho, aby ste sa dotkli jediného riadku zdrojového kódu Omarchy.

Pluginy prvej strany sa dodávajú s Omarchy a žijú v `$OMARCHY_PATH/shell/plugins/`. Čokoľvek pridáte sami — svoje vlastné experimenty alebo niečo, čo ste našli na GitHubu — žije v `~/.config/omarchy/plugins/`. Obe sa objavujú rovnakým spôsobom pri štarte, ale vstavané dostávajú dôveryhodné rozhrania shellu, zatiaľ čo pluginy tretích strán dostávajú obmedzené rozhranie vyhradené pre ich vlastnú službu a životný cyklus. Klony vstavaných si zachovávajú len konfiguráciu špecifickú pre zdroj a volania UI potrebné pre pôvodné správanie.

## Ako zistiť, čo máte

```
omarchy plugin list
```

To vypíše každý objavený plugin s jeho id, či je povolený, či je prvej strany alebo tretej strany, jeho druhy a jeho zobrazované meno. Pridajte `--json`, ak to posielate niečomu inému.

ID pluginov sú v mennom priestore. Vstavané všetky začínajú s `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — a ten menný priestor je rezervovaný, takže plugin tretej strany si ho nikdy nemôže nárokovať.

## Zapínanie a vypínanie

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Alebo použite menu: _Nastavenie > Pluginy_ má Povoliť, Zakázať, Pridať, Klonovať a Odstrániť, každé s výberom, ktorý ponúka len pluginy, ktoré dávajú zmysel pre danú akciu.

Stav povolenia je uložený v `~/.config/omarchy/shell.json` a pravidlo sa pre dva druhy pluginov mierne líši. Plugin tretej strany je povolený presne vtedy, keď sa jeho id objaví niekde v tom súbore — ako položka rozloženia panela, ako položka v `plugins[]` alebo ako `bar.id`. Pluginy prvej strany, ktoré nie sú widgetmi panela, sú na tom opačne: predvolene sú zapnuté a vypnú sa len tým, že sú uvedené v `disabledPlugins[]`.

Kompletný plugin panela nemá vôbec žiadny vypnutý stav. Vždy existuje presne jeden panel, takže ho nahradíte povolením iného. Umiestnenie widgetov panela je popísané v [hornom paneli](05-the-top-bar.md).

## Pridanie pluginu z gitu

Plugin tretej strany je len git repozitár s `manifest.json` v jeho koreňovom adresári.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Skôr než čokoľvek urobí, vám priamo povie, že pluginy bežia ako ľubovoľný, nesandboxovaný kód vnútri vášho dlho žijúceho procesu shellu, ukáže vám URL a požiada vás o potvršenie. Berte to vážne. Rozhranie pluginov tretích strán priamo nesprístupňuje autentifikačné služby a náhradný panel dostáva len obmedzené možnosti pre nakonfigurované neautentifikačné UI. Vizuálne pluginy stále zdieľajú QML scénu shellu a môžu prechádzať bežné nadradené objekty, zatiaľ čo všetok kód pluginov beží so všetkým, na čo má dosah váš používateľský účet. Stav autentifikácie je chránený samostatne tým, že sa tieto služby držia mimo dosiahnuteľného grafu hostiteľských objektov. Pridávajte len repozitáre, ktoré ste ochotní spustiť, a prečítajte si ich, skôr než ich povolíte.

Náhradný panel môže vykresľovať nainštalované widgety, ale widgety tretích strán založené na službách tam môžu mať zníženú funkčnosť, pretože panel nesmie žiadať živý objekt služby iného pluginu. Prepnite späť na vstavaný `omarchy.bar`, ak taký widget potrebuje svoju sprievodnú službu.

Potom naklonuje repozitár do prípravného adresára, overí manifest, odmietne inštaláciu, ak si to id už nárokuje iný plugin, a presunie ho do `~/.config/omarchy/plugins/<id>/`. Bez `--enable` sa spýta, či ho chcete mať teraz zapnutý, a môžete povedať nie a najprv si prečítať kód. Ak chcete povedať, kam má widget panela ísť, zadajte mu umiestnenie — `--section tray`, `--index 2` alebo `--before`/`--after` iný widget — čím ho zapnete priamo tam, bez ďalších otázok. Nikdy nespúšťa nič z pluginu, nikdy nevykonáva inštalačný hook a nikdy nežiada o sudo — klonuje súbory, kontroluje manifest a prepne bit cez IPC.

Aktualizácia je fast-forward pull toho istého checkoutu:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý gitom spravovaný plugin, ktorý máte. Ukáže vám diff pred jeho použitím, odmietne aktualizovať, ak máte lokálne zmeny, cez ktoré sa nevie fast-forwardnúť, a vráti sa späť, ak nová revízia neprejde overením.

```
omarchy plugin remove acme.weather
```

Odstránenie plugin najprv zakáže, potom ho vymaže, ak je to git checkout (repozitár je stále upstream), alebo ho odpojí, ak je to symlink. Ručne vytvorený priečinok pluginu bez git repozitára sa namiesto okamžitého vymazania presunie do zálohy s časovou pečiatkou vnútri adresára pluginov.

## Klonovanie vstavaného pluginu, aby ste ho mohli upraviť

Toto je moja najobľúbenejšia časť. Ak chcete zmeniť, ako sa správa vstavaný widget, neupravujte súbory pod `$OMARCHY_PATH` — tie patria balíku a ďalšia aktualizácia ich prepíše. Namiesto toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

To skopíruje celý plugin do `~/.config/omarchy/plugins/dhh.clock` (vaše používateľské meno, nie moje), premenuje ho na "Moje hodiny", povolí ho a prepne shell zo vstavaného na vašu kópiu — pričom zachová pozíciu a nastavenia existujúceho widgetu panela. Pridajte `--edit`, ak chcete nový adresár hneď otvoriť vo vašom `$EDITOR`, čo je to, čo pre vás robí menu _Nastavenie > Pluginy > Klonovať plugin_.

Predpona používateľského mena drží id vášho klonu ako vaše, takže jeho zdieľanie nekoliduje s nikým iným. Volania na pôvodné vstavané id sa presmerujú na váš klon, takže nič, čo odkazovalo na `omarchy.clock`, netreba aktualizovať. A ak v tom urobíte neporiadok, `omarchy plugin remove dhh.clock` vráti späť vstavaný.

Uloženie súboru kdekoľvek pod `~/.config/omarchy/plugins/` automaticky znovu načíta kód pluginu, takže môžete nechať editor otvorený a sledovať, ako sa vaše zmeny prejavujú.

## Písanie vlastného pluginu

Plugin je adresár s `manifest.json` a nejakým QML. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden alebo viac `kinds` a objekt `entryPoints` ukazujúci na QML súbor pre každý druh:

| Druh | Čo to je |
|------|------------|
| `bar-widget` | Komponent, ktorý môže aktívny panel vložiť do sekcie |
| `panel` | Trvalé alebo vyvolávané plávajúce okno |
| `overlay` | Celoobrazovkové prekrytie |
| `menu` | Vyvolávaný povrch menu |
| `service` | Headless singleton bez UI |
| `bar` | Kompletný panel, ktorý nahrádza vstavaný |

Plugin môže deklarovať viacero druhov naraz — mediálny plugin je zároveň `service` aj `bar-widget`. Widgety panela dostávajú extra blok `barWidget` so zobrazovaným menom, kategóriou, voliteľným `defaultSection` a `allowMultiple`, ktoré hovorí, či dáva zmysel mať ich na paneli viac než jeden. Väčšina widgetov to nastavuje na `false`; rozdeľovače a indikátory to nastavujú na `true`.

Skôr než čokoľvek publikujete, skontrolujte to:

```
omarchy plugin validate ./my-plugin
```

To spustí rovnaké kontroly, aké shell robí pri načítaní: verziu schémy, povinné polia, id, ktoré nie je rezervované, vstupné body, ktoré sú bezpečnými relatívnymi cestami a skutočne existujú, vstupný bod pre každý druh, ktorý ste si nárokovali, a žiadne symlinky nikde vnútri priečinka.

Pre vývoj pluginov pozrite [referenciu shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalóg pluginov prvej strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Zdieľanie vášho pluginu so svetom

Keď vytvoríte niečo, čo sa vám páči, dajte to do verejného git repozitára. To je celý distribučný mechanizmus — ktokoľvek potom môže spustiť `omarchy plugin add` na vašu URL a mať to spustené do niekoľkých sekúnd.

Aby ho ľudia skutočne našli, uveďte ho na [plugins.omarchy.org](https://plugins.omarchy.org). To je trhovisko pre pluginy shellu Omarchy a je to prvé miesto, kam sa pozrieť, keď premýšľate, či už niekto nevytvoril widget, ktorý sa chystáte napísať. Prezrite si ho, skôr než začnete!
