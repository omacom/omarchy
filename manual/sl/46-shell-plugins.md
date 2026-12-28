# Vtičniki lupine

Skoraj vse, kar vidite na namizju Omarchy, je vtičnik: zgornja vrstica in vsak pripomoček na njej, plošče, ki se spustijo z nje, celozaslonski prekrivni elementi, kot sta izbirnik emojijev in upravitelj odložišča, sam meni Omarchy, zaklenjeni zaslon in storitve v ozadju, ki spremljajo vašo baterijo in ponoči ogrejejo vaš zaslon. Vsi tečejo znotraj enega dolgo živečega programa z imenom `omarchy-shell`, zgrajenega na Quickshell.

To je za vas pomembno, ker pomeni, da lahko dele namizja izklopite, jih zamenjate, dodate tiste, ki so jih naredili drugi, ali napišete svoje, ne da bi se dotaknili ene same vrstice izvorne kode Omarchy.

Obstajata dve vrsti:

- **Vgrajeni vtičniki** so priloženi Omarchy in živijo v `$OMARCHY_PATH/shell/plugins/`. Vsi njihovi id-ji se začnejo z `omarchy.`, kot so `omarchy.clock`, `omarchy.network` in `omarchy.notifications`. Ta predpona je rezervirana, zato je ne more prevzeti noben drug vtičnik.
- **Vtičniki tretjih oseb** je vse, kar dodate sami, vaši lastni poskusi ali nekaj, kar ste našli na spletu. Živijo v `~/.config/omarchy/plugins/` in imajo bolj omejen pogled na lupino kot vgrajeni.

## Ogled tega, kar imate

```
omarchy plugin list
```

To natisne vsak vtičnik z njegovim id-jem, ali je omogočen, ali je vgrajen ali od tretje osebe, njegovimi vrstami in prikaznim imenom. Dodajte `--json`, če ga posredujete nečemu drugemu.

## Vklapljanje in izklapljanje

Uporabite _Setup > Plugins_ v meniju Omarchy (`Super + Space`), ki ima Enable, Disable, Add, Clone in Remove, vsako z izbirnikom, ki ponudi samo vtičnike, ki so smiselni za to dejanje. Ali iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama vrstica je vtičnik brez stanja izklopa. Vedno je natanko ena vrstica, zato jo zamenjate tako, da omogočite drugo. Kje pripomočki sedijo na vrstici, je opisano v [zgornji vrstici](09-the-top-bar.md).

Pozivi za avtorizacijo namizja v Omarchy (Polkit) potrebujejo zaklenjeni zaslon, da potrdijo, da ste odklenjeni. Če onemogočite `omarchy.lock` brez delujoče zamenjave, namizje zavrne zahteve, ne da bi prikazalo poziv, tudi medtem ko namizje uporabljate. Zaženite `omarchy plugin enable omarchy.lock` in poskusite dejanje znova. To ne spremeni delovanja `sudo` v terminalu.

## Dodajanje vtičnika, ki ga je naredil nekdo drug

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), tržnici za vtičnike lupine Omarchy. Vtičnik tretje osebe je samo git repo z `manifest.json` v korenu, zato ga dodate z njegovim URL-jem, iz _Setup > Plugins > Add_ ali iz terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Preden karkoli naredi, vam pokaže URL in vas prosi za potrditev. Vzemite to resno: vtičnik je koda brez peskovnika, ki teče znotraj vašega namizja, z vsem, do česar lahko dostopa vaš uporabniški račun. Omarchy svoje storitve za preverjanje pristnosti drži izven dosega vtičnika tretje osebe, vendar je to edini zid. Dodajajte samo repoje, ki ste jih pripravljeni zagnati, in jih preberite, preden jih omogočite.

Dodajanje vtičnika samo kopira datoteke. Prenese repo, preveri, ali je veljaven vtičnik, zavrne, če drug vtičnik že prevzema isti id, in ga premakne v `~/.config/omarchy/plugins/<id>/`. Nikoli ne zažene ničesar iz vtičnika, nikoli ne izvede namestitvenega kavlja in nikoli ne zahteva sudo. Brez `--enable` vpraša, ali ga želite zdaj vklopiti, in lahko rečete ne ter najprej greste prebrati kodo.

Če želite povedati, kam gre pripomoček v vrstici, mu podajte umestitev: `--section tray`, `--index 2` ali `--before`/`--after` drugega pripomočka. To ga vklopi prav tam, brez vprašanja.

### Posodabljanje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Brez id-ja posodobi vsak vtičnik, ki ste ga dodali iz git. Pred uporabo vam pokaže diff, zavrne posodobitev, če imate lokalne spremembe, mimo katerih ne more narediti fast-forward, in se povrne nazaj, če nova različica ne prestane validacije.

### Odstranjevanje

```
omarchy plugin remove acme.weather
```

Odstranitev vtičnik najprej onemogoči, nato ga izbriše, če je prišel iz git (repo je še vedno na spletu), ali mu odstrani povezavo, če je simbolna povezava. Ročno izdelana mapa vtičnika brez git repoja se premakne v varnostno kopijo s časovnim žigom znotraj imenika vtičnikov, namesto da bi bila dokončno izbrisana.

## Kloniranje vgrajenega vtičnika za spreminjanje

To je moj najljubši del. Če želite spremeniti, kako se vede vgrajen pripomoček, ne urejajte datotek pod `$OMARCHY_PATH`. Te pripadajo paketu in naslednja posodobitev jih bo prepisala. Namesto tega ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira celoten vtičnik v `~/.config/omarchy/plugins/dhh.clock` (vaše uporabniško ime, ne moje), ga preimenuje v "My Clock", ga omogoči in preklopi lupino z vgrajenega na vašo kopijo, pri čemer ohrani položaj in nastavitve obstoječega pripomočka v vrstici. Dodajte `--edit`, da novo mapo takoj odprete v vašem `$EDITOR`, kar menijev _Setup > Plugins > Clone_ naredi za vas.

Predpona z uporabniškim imenom poskrbi, da id vašega klona ostane vaš, zato deljenje ne trči z nikomer drugim. Vse, kar se je nanašalo na `omarchy.clock`, se preusmeri na vaš klon, zato ni treba posodabljati ničesar drugega. In če naredite zmešnjavo, `omarchy plugin remove dhh.clock` vrne vgrajeni vtičnik nazaj.

Shranjevanje datoteke kjer koli pod `~/.config/omarchy/plugins/` vtičnik samodejno znova naloži, zato lahko urejevalnik pustite odprt in opazujete, kako vaše spremembe pristanejo.

## Pisanje lastnega

Vtičnik je imenik z `manifest.json` in nekaj QML, jezikom, v katerem so napisani vmesniki Quickshell. Manifest navede `schemaVersion: 1`, `id`, `name`, `version`, eno ali več `kinds` in objekt `entryPoints`, ki kaže na datoteko QML za vsako vrsto:

| Vrsta | Kaj je |
|------|------------|
| `bar-widget` | Komponenta, ki jo aktivna vrstica lahko spusti v razdelek |
| `panel` | Trajno ali priklicano plavajoče okno |
| `overlay` | Celozaslonski prekrivni element |
| `menu` | Priklicana površina menija |
| `service` | Singleton v ozadju brez uporabniškega vmesnika |
| `bar` | Celotna vrstica, ki nadomesti vgrajeno |

Vtičnik lahko navede več vrst hkrati: medijski vtičnik je tako `service` kot `bar-widget`. Pripomočki za vrstico dobijo dodaten blok `barWidget` s prikaznim imenom, kategorijo, neobveznim `defaultSection` in `allowMultiple`, ki pove, ali je smiselno imeti na vrstici več kot enega. Večina pripomočkov ga nastavi na `false`; distančniki in indikatorji ga nastavijo na `true`.

Preden karkoli objavite, to preverite:

```
omarchy plugin validate ./my-plugin
```

To zažene ista preverjanja kot lupina ob nalaganju: različico sheme, obvezna polja, id, ki ni rezerviran, vstopne točke, ki so varne relativne poti in dejansko obstajajo, vstopno točko za vsako vrsto, ki ste jo navedli, in nobenih simbolnih povezav nikjer znotraj mape.

Za razvoj vtičnikov si oglejte [referenco lupine](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) in [katalog vtičnikov prve osebe](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kaj vtičniki tretjih oseb lahko in česa ne morejo

- Vtičnik tretje osebe dobi vmesnik, omejen na svojo lastno storitev in življenjski cikel, brez neposrednega dostopa do storitev za preverjanje pristnosti. Vizualni vtičniki še vedno delijo sceno QML lupine, vsa koda vtičnikov pa teče z vsem, do česar lahko dostopa vaš uporabniški račun.
- Klon vgrajenega vtičnika obdrži samo konfiguracijske klice in klice uporabniškega vmesnika, ki jih je njegov izvirnik potreboval.
- Nadomestna vrstica lahko prikaže nameščene pripomočke, vendar ima lahko vtičnik tretje osebe, ki je odvisen od svoje lastne storitve v ozadju, tam zmanjšano funkcionalnost, ker vrstica ne sme zahtevati žive storitve drugega vtičnika. Preklopite nazaj na vgrajeno `omarchy.bar`, če tak pripomoček potrebuje svojo spremljevalno storitev.

### Kako se shranjuje stanje omogočenosti

Stanje omogočenosti živi v `~/.config/omarchy/shell.json`. Vtičnik tretje osebe je omogočen natanko takrat, ko se njegov id pojavi nekje v tej datoteki: kot vnos postavitve vrstice, kot vnos v `plugins[]` ali kot `bar.id`. Pri vgrajenih vtičnikih, ki niso pripomočki za vrstico, je obratno: privzeto so vklopljeni in se izklopijo samo tako, da so navedeni v `disabledPlugins[]`.

## Deljenje vašega s svetom

Ko naredite nekaj, kar vam je všeč, to postavite v javni git repo. To je celoten mehanizem distribucije: vsakdo lahko nato zažene `omarchy plugin add` proti vašemu URL-ju in ga ima v nekaj sekundah zagnanega.

Da ljudem pomagate, da ga dejansko najdejo, ga navedite na [plugins.omarchy.org](https://plugins.omarchy.org). To je tudi prvo mesto, kamor pogledate, ko se sprašujete, ali je nekdo že zgradil pripomoček, ki ga nameravate napisati. Prebrskajte po njem, preden začnete!
