# Pluginy shellu

Takmer všetko, čo vidíte na pracovnej ploche Omarchy, je plugin: horný panel a každý widget na ňom, panely, ktoré sa z neho vysúvajú, celoobrazovkové prekrytia ako výber emoji a správca schránky, samotné menu Omarchy, zamykacia obrazovka aj služby na pozadí, ktoré sledujú vašu batériu a v noci vám zohrievajú obrazovku. Všetky bežia vnútri jedného dlho žijúceho programu s názvom `omarchy-shell`, ktorý je postavený na Quickshell.

Pre vás je to dôležité preto, že časti pracovnej plochy môžete vypínať, vymieňať, pridávať tie, ktoré vytvorili iní, alebo si napísať vlastné, a to bez toho, aby ste sa dotkli jediného riadku zdrojového kódu Omarchy.

Existujú dva druhy:

- **Vstavané pluginy** sa dodávajú s Omarchy a nachádzajú sa v `$OMARCHY_PATH/shell/plugins/`. Všetky ich id začínajú na `omarchy.`, napríklad `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Táto predpona je vyhradená, takže si ju nemôže nárokovať plugin nikoho iného.
- **Pluginy tretích strán** je všetko, čo si pridáte sami, vaše vlastné experimenty alebo niečo, čo ste našli na internete. Nachádzajú sa v `~/.config/omarchy/plugins/` a majú obmedzenejší pohľad na shell než vstavané pluginy.

## Ako zistiť, čo máte

```
omarchy plugin list
```

Tento príkaz vypíše každý plugin s jeho id, informáciou o tom, či je zapnutý, či je vstavaný alebo od tretej strany, jeho druhmi a jeho zobrazovaným názvom. Ak ho posielate do niečoho iného, pridajte `--json`.

## Zapínanie a vypínanie

Použite _Setup > Plugins_ v menu Omarchy (`Super + Space`), ktoré obsahuje Enable, Disable, Add, Clone a Remove, pričom každá možnosť má výber, ktorý ponúka len pluginy, ktoré pre danú akciu dávajú zmysel. Alebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotný panel je plugin bez stavu vypnutia. Vždy existuje práve jeden panel, takže ho nahradíte zapnutím iného. To, kde widgety na paneli sedia, je popísané v časti [horný panel](09-the-top-bar.md).

## Pridanie pluginu, ktorý vytvoril niekto iný

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), trhovisku pre pluginy shellu Omarchy. Plugin tretej strany je len git repozitár so súborom `manifest.json` v jeho koreni, takže ho pridáte pomocou jeho URL, z _Setup > Plugins > Add_ alebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Skôr než čokoľvek urobí, ukáže vám URL a požiada vás o potvrdenie. Berte to vážne: plugin je kód bez sandboxu, ktorý beží vnútri vašej pracovnej plochy, so všetkým, na čo dosiahne vaše používateľské konto. Omarchy drží svoje autentifikačné služby mimo dosahu pluginu tretej strany, ale to je jediná stena. Pridávajte len repozitáre, ktoré ste ochotní spustiť, a pred zapnutím si ich prečítajte.

Pridanie pluginu len skopíruje súbory. Stiahne repozitár, skontroluje, či ide o platný plugin, odmietne ho, ak si rovnaké id už nárokuje iný plugin, a presunie ho do `~/.config/omarchy/plugins/<id>/`. Nikdy z pluginu nič nespúšťa, nikdy nevykonáva inštalačný hook a nikdy nepýta sudo. Bez `--enable` sa spýta, či ho chcete zapnúť hneď, a môžete povedať nie a najprv si prečítať kód.

Ak chcete povedať, kam má widget panela ísť, zadajte mu umiestnenie: `--section tray`, `--index 2` alebo `--before`/`--after` iný widget. Tým ho zapne priamo tam, bez pýtania.

### Aktualizácia

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje každý plugin, ktorý ste pridali z gitu. Pred použitím vám ukáže diff, odmietne aktualizovať, ak máte lokálne zmeny, cez ktoré nedokáže urobiť fast-forward, a vráti sa späť, ak nová verzia neprejde validáciou.

### Odstránenie

```
omarchy plugin remove acme.weather
```

Odstránenie plugin najprv vypne, potom ho vymaže, ak pochádzal z gitu (repozitár je stále online), alebo odstráni jeho prepojenie, ak ide o symlink. Ručne vytvorený priečinok pluginu bez git repozitára sa namiesto okamžitého vymazania presunie do zálohy s časovou značkou vnútri adresára pluginov.

## Klonovanie vstavaného pluginu, aby ste ho mohli upraviť

Toto je moja obľúbená časť. Ak chcete zmeniť, ako sa vstavaný widget správa, neupravujte súbory v `$OMARCHY_PATH`. Tie patria balíku a ďalšia aktualizácia ich prepíše. Namiesto toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

Tým sa celý plugin skopíruje do `~/.config/omarchy/plugins/dhh.clock` (vaše používateľské meno, nie moje), premenuje sa na "My Clock", zapne sa a shell sa prepne zo vstavaného pluginu na vašu kópiu, pričom sa zachová pozícia a nastavenia existujúceho widgetu panela. Pridajte `--edit`, ak chcete nový adresár hneď otvoriť vo svojom `$EDITOR`, čo za vás robí aj _Setup > Plugins > Clone_ v menu.

Predpona s používateľským menom zabezpečuje, že id vášho klonu zostáva vaše, takže pri zdieľaní nebude kolidovať s nikým iným. Všetko, čo odkazovalo na `omarchy.clock`, sa presmeruje na váš klon, takže nič ďalšie netreba aktualizovať. A ak v tom narobíte neporiadok, `omarchy plugin remove dhh.clock` vráti späť vstavaný plugin.

Uloženie súboru kdekoľvek v `~/.config/omarchy/plugins/` plugin automaticky znova načíta, takže editor môžete nechať otvorený a sledovať, ako sa vaše zmeny prejavujú.

## Písanie vlastného pluginu

Plugin je adresár so súborom `manifest.json` a nejakým kódom v QML, jazyku, v ktorom sa píšu rozhrania Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden alebo viacero `kinds` a objekt `entryPoints`, ktorý pre každý druh ukazuje na QML súbor:

| Druh | Čo to je |
|------|------------|
| `bar-widget` | Komponent, ktorý môže aktívny panel vložiť do sekcie |
| `panel` | Trvalé alebo vyvolávané plávajúce okno |
| `overlay` | Celoobrazovkové prekrytie |
| `menu` | Vyvolávaná plocha menu |
| `service` | Headless singleton bez UI |
| `bar` | Úplný panel, ktorý nahrádza vstavaný panel |

Plugin môže deklarovať niekoľko druhov naraz: plugin pre médiá je zároveň `service` aj `bar-widget`. Widgety panela dostávajú navyše blok `barWidget` so zobrazovaným názvom, kategóriou, voliteľným `defaultSection` a `allowMultiple`, ktoré hovorí, či dáva zmysel mať ich na paneli viac než jeden. Väčšina widgetov to nastavuje na `false`; prvky na medzery a indikátory to nastavujú na `true`.

Skôr než čokoľvek zverejníte, skontrolujte to:

```
omarchy plugin validate ./my-plugin
```

Tým sa spustia rovnaké kontroly, aké shell robí pri načítavaní: verzia schémy, povinné polia, id, ktoré nie je vyhradené, vstupné body, ktoré sú bezpečnými relatívnymi cestami a skutočne existujú, vstupný bod pre každý druh, ktorý ste deklarovali, a žiadne symlinky nikde vnútri priečinka.

Pre vývoj pluginov pozri [referenčnú dokumentáciu shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalóg pluginov prvej strany](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Čo pluginy tretích strán môžu a nemôžu robiť

- Plugin tretej strany dostáva rozhranie obmedzené na jeho vlastnú službu a životný cyklus, bez priameho prístupu k autentifikačným službám. Vizuálne pluginy stále zdieľajú QML scénu shellu a všetok kód pluginu beží so všetkým, na čo dosiahne vaše používateľské konto.
- Klon vstavaného pluginu si zachováva len tie konfiguračné a UI volania, ktoré jeho originál potreboval.
- Náhradný panel môže zobrazovať nainštalované widgety, ale widget tretej strany, ktorý závisí od svojej vlastnej služby na pozadí, tam môže mať obmedzenú funkčnosť, pretože panel nesmie žiadať o živú službu iného pluginu. Ak taký widget potrebuje svoju sprievodnú službu, prepnite späť na vstavaný `omarchy.bar`.

### Ako sa ukladá stav zapnutia

Stav zapnutia sa nachádza v `~/.config/omarchy/shell.json`. Plugin tretej strany je zapnutý práve vtedy, keď sa jeho id objaví niekde v tomto súbore: ako položka rozloženia panela, ako položka v `plugins[]` alebo ako `bar.id`. Pri vstavaných pluginoch, ktoré nie sú widgetmi panela, je to naopak: predvolene sú zapnuté a vypnú sa len tým, že sú uvedené v `disabledPlugins[]`.

## Zdieľanie vášho pluginu so svetom

Keď vytvoríte niečo, čo sa vám páči, vložte to do verejného git repozitára. To je celý distribučný mechanizmus: ktokoľvek potom môže spustiť `omarchy plugin add` na vašu URL a mať to spustené v priebehu sekúnd.

Aby to ľudia skutočne našli, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to aj prvé miesto, kam sa pozrieť, keď premýšľate, či už niekto nevytvoril widget, ktorý sa chystáte napísať. Prezrite si to, skôr než začnete!
