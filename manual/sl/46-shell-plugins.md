# Vtičniki lupine

Skoraj vse, kar vidite na namizju Omarchy, je vtičnik: zgornja vrstica in vsak gradnik na njej, plošče, ki se odprejo iz nje, celozaslonski prekrivni elementi, kot sta izbirnik emodžijev in upravitelj odložišča, sam meni Omarchy, zaklenjeni zaslon in storitve v ozadju, ki spremljajo vašo baterijo in ponoči ogrejejo zaslon. Vsi se izvajajo v enem dolgo živečem programu z imenom `omarchy-shell`, zgrajenem na Quickshell.

To je za vas pomembno, ker pomeni, da lahko dele namizja izklopite, jih zamenjate, dodate tiste, ki so jih izdelali drugi, ali napišete svoje, ne da bi se dotaknili ene same vrstice izvorne kode Omarchy.

Obstajata dve vrsti:

- **Vgrajeni vtičniki** so priloženi Omarchy in živijo v `$OMARCHY_PATH/shell/plugins/`. Njihovi id-ji se vsi začnejo z `omarchy.`, kot so `omarchy.clock`, `omarchy.network` in `omarchy.notifications`. Ta predpona je rezervirana, zato je ne more prevzeti noben drug vtičnik.
- **Vtičniki tretjih oseb** je vse, kar dodate sami, vaši lastni poskusi ali nekaj, kar ste našli na spletu. Živijo v `~/.config/omarchy/plugins/` in imajo bolj omejen pogled na lupino kot vgrajeni.

## Ogled tega, kar imate

```
omarchy plugin list
```

To izpiše vsak vtičnik z njegovim id-jem, ali je omogočen, ali je vgrajen ali od tretje osebe, njegovimi vrstami in prikaznim imenom. Dodajte `--json`, če ga posredujete nečemu drugemu.

## Vklapljanje in izklapljanje

Uporabite _Setup > Plugins_ v meniju Omarchy (`Super + Space`), ki ima Enable, Disable, Add, Clone in Remove, vsakega z izbirnikom, ki ponudi samo vtičnike, ki so smiselni za to dejanje. Ali iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama vrstica je vtičnik brez stanja izklopa. Vedno obstaja natanko ena vrstica, zato jo zamenjate tako, da omogočite drugo. Kje gradniki sedijo na vrstici, je opisano v [zgornji vrstici](09-the-top-bar.md).

## Dodajanje vtičnika, ki ga je izdelal nekdo drug

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), tržnici za vtičnike lupine Omarchy. Vtičnik tretje osebe je samo git repozitorij z `manifest.json` v svojem korenu, zato ga dodate z njegovim URL-jem, iz _Setup > Plugins > Add_ ali terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Preden karkoli naredi, vam pokaže URL in vas prosi za potrditev. Vzemite to resno: vtičnik je nepeskovniška koda, ki se izvaja znotraj vašega namizja, z vsem, do česar lahko dostopa vaš uporabniški račun. Omarchy svoje storitve za preverjanje pristnosti drži izven dosega vtičnika tretje osebe, vendar je to edini zid. Dodajajte samo repozitorije, ki ste jih pripravljeni izvajati, in jih preberite, preden jih omogočite.

Dodajanje vtičnika samo kopira datoteke. Prenese repozitorij, preveri, ali je veljaven vtičnik, zavrne, če drug vtičnik že trdi isti id, in ga premakne v `~/.config/omarchy/plugins/<id>/`. Nikoli ne zažene ničesar iz vtičnika, nikoli ne izvede namestitvenega kavlja in nikoli ne zahteva sudo. Brez `--enable` vpraša, ali ga želite zdaj vklopiti, in lahko rečete ne in najprej greste prebrati kodo.

Če želite povedati, kam gre gradnik vrstice, mu dajte umestitev: `--section tray`, `--index 2` ali `--before`/`--after` drug gradnik. To ga vklopi kar tam, brez vprašanja.

### Posodabljanje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Brez id-ja posodobi vsak vtičnik, ki ste ga dodali iz gita. Pred uporabo vam pokaže diff, zavrne posodobitev, če imate lokalne spremembe, mimo katerih ne more hitro napredovati, in se vrne nazaj, če nova različica ne uspe pri preverjanju.

### Odstranjevanje

```
omarchy plugin remove acme.weather
```

Odstranitev najprej onemogoči vtičnik, nato ga izbriše, če je prišel iz gita (repozitorij je še vedno na spletu), ali prekine povezavo, če je simbolna povezava. Ročno izdelana mapa vtičnika brez git repozitorija se premakne v časovno označeno varnostno kopijo znotraj imenika vtičnikov, namesto da bi bila dokončno izbrisana.

## Kloniranje vgrajenega vtičnika za spreminjanje

To je moj najljubši del. Če želite spremeniti, kako se vede vgrajen gradnik, ne urejajte datotek pod `$OMARCHY_PATH`. Te pripadajo paketu in naslednja posodobitev jih bo prepisala. Namesto tega ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira celoten vtičnik v `~/.config/omarchy/plugins/dhh.clock` (vaše uporabniško ime, ne moje), ga preimenuje v "My Clock", ga omogoči in preklopi lupino z vgrajenega na vašo kopijo, pri čemer ohrani položaj in nastavitve obstoječega gradnika vrstice. Dodajte `--edit`, da takoj odprete nov imenik v svojem `$EDITOR`, kar menijski _Setup > Plugins > Clone_ naredi za vas.

Predpona uporabniškega imena ohranja id vašega klona kot vaš, zato njegovo deljenje ne trči z nikomer drugim. Vse, kar se je sklicevalo na `omarchy.clock`, je preusmerjeno na vaš klon, zato ničesar drugega ni treba posodabljati. In če naredite zmešnjavo, `omarchy plugin remove dhh.clock` vrne vgrajenega nazaj.

Shranjevanje datoteke kjer koli pod `~/.config/omarchy/plugins/` samodejno znova naloži vtičnik, zato lahko urejevalnik pustite odprt in opazujete, kako vaše spremembe pristanejo.

## Pisanje lastnega

Vtičnik je imenik z `manifest.json` in nekaj QML, jezikom, v katerem so napisani vmesniki Quickshell. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, eno ali več `kinds` in objekt `entryPoints`, ki kaže na datoteko QML za vsako vrsto:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponenta, ki jo aktivna vrstica lahko spusti v razdelek |
| `panel` | Vztrajno ali priklicano plavajoče okno |
| `overlay` | Celozaslonski prekrivni element |
| `menu` | Priklicana menijska površina |
| `service` | Singleton brez glave brez uporabniškega vmesnika |
| `bar` | Celotna vrstica, ki nadomesti vgrajeno |

Vtičnik lahko deklarira več vrst hkrati: medijski vtičnik je hkrati `service` in `bar-widget`. Gradniki vrstice dobijo dodaten blok `barWidget` s prikaznim imenom, kategorijo, neobveznim `defaultSection` in `allowMultiple`, ki pove, ali je smiselno imeti več kot enega na vrstici. Večina gradnikov ga nastavi na `false`; distančniki in indikatorji ga nastavijo na `true`.

Preden karkoli objavite, to preverite:

```
omarchy plugin validate ./my-plugin
```

To zažene ista preverjanja, ki jih lupina izvaja ob nalaganju: različico sheme, obvezna polja, id, ki ni rezerviran, vstopne točke, ki so varne relativne poti in dejansko obstajajo, vstopno točko za vsako vrsto, ki ste jo zahtevali, in nobenih simbolnih povezav nikjer znotraj mape.

Za razvoj vtičnikov si oglejte [referenco za lupino](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) in [katalog vtičnikov prvega proizvajalca](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kaj lahko in česa ne morejo vtičniki tretjih oseb

- Vtičnik tretje osebe dobi vmesnik, omejen na svojo lastno storitev in življenjski cikel, brez neposrednega dostopa do storitev za preverjanje pristnosti. Vizualni vtičniki še vedno delijo sceno QML lupine in vsa koda vtičnikov se izvaja z vsem, do česar lahko dostopa vaš uporabniški račun.
- Klon vgrajenega vtičnika obdrži samo klice za konfiguracijo in uporabniški vmesnik, ki jih je njegov izvirnik potreboval.
- Nadomestna vrstica lahko prikaže nameščene gradnike, vendar ima vtičnik tretje osebe, ki je odvisen od svoje lastne storitve v ozadju, tam lahko zmanjšano funkcionalnost, ker vrstica ne sme zahtevati žive storitve drugega vtičnika. Preklopite nazaj na vgrajeno `omarchy.bar`, če tak gradnik potrebuje svojo spremljevalno storitev.

### Kako je shranjeno omogočeno stanje

Omogočeno stanje živi v `~/.config/omarchy/shell.json`. Vtičnik tretje osebe je omogočen natanko takrat, ko se njegov id pojavi nekje v tej datoteki: kot vnos postavitve vrstice, kot vnos v `plugins[]` ali kot `bar.id`. Vgrajeni vtičniki, ki niso gradniki vrstice, so obratno: privzeto so vklopljeni in se izklopijo samo tako, da so navedeni v `disabledPlugins[]`.

## Deljenje vašega s svetom

Ko naredite nekaj, kar vam je všeč, to postavite v javni git repozitorij. To je celoten mehanizem distribucije: kdorkoli lahko nato zažene `omarchy plugin add` proti vašemu URL-ju in ga ima delujočega v nekaj sekundah.

Da bi ga ljudje dejansko našli, ga navedite na [plugins.omarchy.org](https://plugins.omarchy.org). To je tudi prvo mesto, kamor pogledate, ko se sprašujete, ali je nekdo že izdelal gradnik, ki ga boste kmalu napisali. Prebrskajte ga, preden začnete!
