# Pluginy shellu

Takmer všetko, čo vidíte na pracovnej ploche Omarchy, je plugin: horná lišta a každý widget na nej, panely, ktoré sa z nej rozbaľujú, celoobrazovkové prekrytia ako výber emoji a správca schránky, samotné menu Omarchy, zamykacia obrazovka a služby na pozadí, ktoré sledujú vašu batériu a v noci vám prehrievajú obrazovku. Všetky bežia vnútri jedného dlho žijúceho programu s názvom `omarchy-shell`, postaveného na Quickshell.

Dôležité je to pre vás preto, lebo to znamená, že časti pracovnej plochy môžete vypínať, vymieňať ich, pridávať tie, ktoré vytvorili iní, alebo si napísať vlastné, a to bez toho, aby ste sa dotkli jediného riadku zdrojového kódu Omarchy.

Existujú dva druhy:

- **Vstavané pluginy** sa dodávajú s Omarchy a nachádzajú sa v `$OMARCHY_PATH/shell/plugins/`. Všetky ich id začínajú na `omarchy.`, napríklad `omarchy.clock`, `omarchy.network` a `omarchy.notifications`. Táto predpona je rezervovaná, takže si ju nemôže nárokovať plugin nikoho iného.
- **Pluginy tretích strán** je všetko, čo si pridáte sami, vaše vlastné experimenty alebo niečo, čo ste našli online. Nachádzajú sa v `~/.config/omarchy/plugins/` a získavajú obmedzenejší pohľad na shell než vstavané pluginy.

## Zobrazenie toho, čo máte

```
omarchy plugin list
```

To vypíše každý plugin s jeho id, či je povolený, či je vstavaný alebo od tretej strany, jeho druhmi a jeho zobrazovaným názvom. Pridajte `--json`, ak to posúvate niečomu inému.

## Zapínanie a vypínanie

Použite _Setup > Plugins_ v menu Omarchy (`Super + Space`), ktoré má Enable, Disable, Add, Clone a Remove, každú s výberom, ktorý ponúka len pluginy, pri ktorých daná akcia dáva zmysel. Alebo z terminálu:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Samotná lišta je plugin bez stavu vypnutia. Vždy existuje práve jedna lišta, takže ju nahradíte povolením inej. To, kde sedia widgety na lište, pokrýva [horná lišta](09-the-top-bar.md).

## Pridanie pluginu, ktorý vytvoril niekto iný

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), trhovisku pre shell pluginy Omarchy. Plugin tretej strany je jednoducho git repozitár s `manifest.json` v jeho koreni, takže jeden pridáte pomocou jeho URL, zo _Setup > Plugins > Add Plugin_ alebo z terminálu:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Predtým, než čokoľvek urobí, vám ukáže URL a požiada vás o potvrdenie. Berte to vážne: plugin je kód bez sandboxu bežiaci vnútri vašej pracovnej plochy, so všetkým, kam dosiahne váš používateľský účet. Omarchy drží svoje autentifikačné služby mimo dosahu pluginu tretej strany, ale to je jediná stena. Pridávajte len repozitáre, ktoré ste ochotní spustiť, a predtým, než ich povolíte, si ich prečítajte.

Pridanie pluginu len kopíruje súbory. Stiahne repozitár, skontroluje, že je to platný plugin, odmietne, ak si iný plugin už nárokuje rovnaké id, a presunie ho do `~/.config/omarchy/plugins/<id>/`. Nikdy nespúšťa nič z pluginu, nikdy nevykonáva inštalačný hook a nikdy nežiada o sudo. Bez `--enable` sa spýta, či ho chcete mať teraz zapnutý, a môžete povedať nie a najprv si ísť prečítať kód.

Ak chcete povedať, kam ide widget na lište, zadajte mu umiestnenie: `--section tray`, `--index 2` alebo `--before`/`--after` iný widget. Tým ho zapne priamo tam, bez pýtania.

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

Odstránenie plugin najprv zakáže, potom ho vymaže, ak pochádzal z gitu (repozitár je stále online), alebo ho odpojí, ak je to symlink. Ručne vytvorený priečinok pluginu bez git repozitára sa namiesto priameho vymazania presunie do zálohy s časovou pečiatkou vnútri adresára pluginov.

## Klonovanie vstavaného pluginu na jeho úpravu

Toto je moja obľúbená časť. Ak chcete zmeniť, ako sa správa vstavaný widget, neupravujte súbory pod `$OMARCHY_PATH`. Tie patria balíku a ďalšia aktualizácia ich prepíše. Namiesto toho ho naklonujte:

```
omarchy plugin clone omarchy.clock
```

To skopíruje celý plugin do `~/.config/omarchy/plugins/dhh.clock` (vaše používateľské meno, nie moje), premenuje ho na "My Clock", povolí ho a prepne shell zo vstavaného na vašu kópiu, pričom zachová pozíciu a nastavenia existujúceho widgetu na lište. Pridajte `--edit`, ak chcete nový adresár hneď otvoriť vo vašom `$EDITOR`, čo za vás robí menu _Setup > Plugins > Clone Plugin_.

Predpona používateľského mena udržiava id vášho klonu ako vaše, takže jeho zdieľanie nekoliduje s nikým iným. Všetko, čo odkazovalo na `omarchy.clock`, je presmerované na váš klon, takže nič iné netreba aktualizovať. A ak v tom narobíte neporiadok, `omarchy plugin remove dhh.clock` vráti späť vstavaný.

Uloženie súboru kdekoľvek pod `~/.config/omarchy/plugins/` automaticky znovu načíta plugin, takže editor môžete nechať otvorený a sledovať, ako sa vaše zmeny prejavia.

## Písanie vlastného

Plugin je adresár s `manifest.json` a nejakým QML, jazykom, v ktorom sú písané rozhrania Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden alebo viac `kinds` a objekt `entryPoints` ukazujúci na QML súbor pre každý druh:

| Druh | Čo to je |
|------|------------|
| `bar-widget` | Komponent, ktorý môže aktívna lišta vložiť do sekcie |
| `panel` | Trvalé alebo vyvolané plávajúce okno |
| `overlay` | Celoobrazovkové prekrytie |
| `menu` | Vyvolaná plocha menu |
| `service` | Bezhlavý singleton bez UI |
| `bar` | Úplná lišta, ktorá nahrádza vstavanú |

Plugin môže deklarovať niekoľko druhov naraz: mediálny plugin je zároveň `service` aj `bar-widget`. Widgety na lištu dostávajú navyše blok `barWidget` so zobrazovaným názvom, kategóriou, voliteľným `defaultSection` a `allowMultiple`, ktoré hovorí, či má zmysel mať ich na lište viac než jeden. Väčšina widgetov to nastavuje na `false`; spacery a indikátory to nastavujú na `true`.

Predtým, než čokoľvek zverejníte, skontrolujte to:

```
omarchy plugin validate ./my-plugin
```

To spustí rovnaké kontroly, aké shell robí v čase načítania: verziu schémy, povinné polia, id, ktoré nie je rezervované, vstupné body, ktoré sú bezpečnými relatívnymi cestami a skutočne existujú, vstupný bod pre každý druh, ktorý ste si nárokovali, a žiadne symlinky nikde vnútri priečinka.

K vývoju pluginov pozrite [referenčnú dokumentáciu shellu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) a [katalóg oficiálnych pluginov](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Čo pluginy tretích strán môžu a nemôžu robiť

- Plugin tretej strany dostáva rozhranie obmedzené na jeho vlastnú službu a životný cyklus, bez priameho prístupu k autentifikačným službám. Vizuálne pluginy stále zdieľajú QML scénu shellu a všetok kód pluginu beží so všetkým, kam dosiahne váš používateľský účet.
- Klon vstavaného pluginu si ponecháva len konfiguráciu a volania UI, ktoré jeho originál potreboval.
- Náhradná lišta môže zobrazovať nainštalované widgety, ale widget tretej strany, ktorý závisí od svojej vlastnej služby na pozadí, tam môže mať obmedzenú funkčnosť, pretože lišta nesmie požadovať živú službu iného pluginu. Prepnite späť na vstavanú `omarchy.bar`, ak taký widget potrebuje svoju sprievodnú službu.

### Ako sa ukladá stav povolenia

Stav povolenia žije v `~/.config/omarchy/shell.json`. Plugin tretej strany je povolený presne vtedy, keď sa jeho id objaví niekde v tomto súbore: ako položka rozloženia lišty, ako položka v `plugins[]` alebo ako `bar.id`. Vstavané pluginy, ktoré nie sú widgetmi lišty, to majú naopak: predvolene sú zapnuté a vypnú sa len tým, že sú uvedené v `disabledPlugins[]`.

## Zdieľanie vášho so svetom

Keď vytvoríte niečo, čo sa vám páči, dajte to do verejného git repozitára. To je celý distribučný mechanizmus: ktokoľvek potom môže spustiť `omarchy plugin add` voči vašej URL a mať to behom sekúnd spustené.

Aby to ľudia skutočne našli, uveďte to na [plugins.omarchy.org](https://plugins.omarchy.org). Je to tiež prvé miesto, kam sa pozrieť, keď premýšľate, či už niekto nevytvoril widget, ktorý sa chystáte napísať. Prezrite si ho, než začnete!
