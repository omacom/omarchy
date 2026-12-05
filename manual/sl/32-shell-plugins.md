# Vtičniki lupine

Namizje Omarchy teče kot en sam dolgotrajen proces Quickshell z imenom `omarchy-shell`, skoraj vse, kar vidite na zaslonu, pa je vtičnik v njem. Vrstica je vtičnik. Prav tako so to plošče, ki se odprejo iz nje, celozaslonski prekrivni prikazi, kot sta izbirnik emodžijev in upravitelj odložišča, sam meni Omarchy, zaklenjeni zaslon, pogovorno okno polkit in storitve brez grafičnega vmesnika, ki spremljajo vašo baterijo in ponoči ogrejejo vaš zaslon.

To ni le podrobnost izvedbe. Pomeni, da lahko dele namizja izklopite, jih zamenjate ali napišete svoje, ne da bi se dotaknili ene same vrstice izvorne kode sistema Omarchy.

Vtičniki prvega proizvajalca so priloženi sistemu Omarchy in so shranjeni v `$OMARCHY_PATH/shell/plugins/`. Vse, kar dodate sami — svoje poskuse ali kaj, kar ste našli na GitHubu — je shranjeno v `~/.config/omarchy/plugins/`. Oboji so ob zagonu odkriti na enak način, vendar vgrajeni prejmejo zaupanja vredne vmesnike lupine, vtičniki tretjih oseb pa omejen vmesnik, ki je omejen na njihovo storitev in življenjski cikel. Kloni vgrajenih vtičnikov obdržijo le konfiguracijo in klice uporabniškega vmesnika, specifične za vir, ki so potrebni za izvirno delovanje.

## Pregled tega, kar imate

```
omarchy plugin list
```

To izpiše vsak odkriti vtičnik z njegovim id-jem, ali je omogočen, ali je vtičnik prvega proizvajalca ali tretje osebe, njegovimi vrstami in prikaznim imenom. Dodajte `--json`, če izhod posredujete nečemu drugemu.

Id-ji vtičnikov so v imenskem prostoru. Vsi vgrajeni se začnejo z `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — in ta imenski prostor je rezerviran, zato ga vtičnik tretje osebe nikoli ne more prevzeti.

## Vklop in izklop

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ali uporabite meni: _Setup > Plugins_ ima Enable, Disable, Add, Clone in Remove, vsak z izbirnikom, ki ponudi le vtičnike, ki so smiselni za to dejanje.

Stanje omogočenosti je shranjeno v `~/.config/omarchy/shell.json`, pravilo pa se za obe vrsti vtičnikov nekoliko razlikuje. Vtičnik tretje osebe je omogočen natanko takrat, ko se njegov id nekje pojavi v tej datoteki — kot vnos v postavitvi vrstice, kot vnos v `plugins[]` ali kot `bar.id`. Pri vtičnikih prvega proizvajalca, ki niso gradniki vrstice, je obratno: privzeto so vklopljeni in se izklopijo le tako, da so navedeni v `disabledPlugins[]`.

Vtičnik celotne vrstice sploh nima stanja izklopa. Vedno je natanko ena vrstica, zato jo nadomestite tako, da omogočite drugo. Postavitev gradnikov vrstice je obravnavana v [zgornji vrstici](05-the-top-bar.md).

## Dodajanje vtičnika iz gita

Vtičnik tretje osebe je preprosto repozitorij git z `manifest.json` v svojem korenu.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Preden karkoli naredi, vam jasno pove, da se vtičniki izvajajo kot poljubna koda brez peskovnika znotraj vašega dolgotrajnega procesa lupine, pokaže vam URL in vas prosi za potrditev. Vzemite to resno. Vmesnik vtičnikov tretjih oseb ne izpostavlja neposredno storitev za preverjanje pristnosti, nadomestna vrstica pa prejme le omejene zmožnosti za konfiguriran uporabniški vmesnik brez preverjanja pristnosti. Vizualni vtičniki še vedno delijo sceno QML lupine in lahko prečkajo običajne nadrejene objekte, vsa koda vtičnikov pa se izvaja z vsem, do česar lahko dostopa vaš uporabniški račun. Stanje preverjanja pristnosti je ločeno zaščiteno tako, da so te storitve zunaj dosegljivega grafa gostiteljskih objektov. Dodajajte le repozitorije, ki ste jih pripravljeni izvajati, in jih preberite, preden jih omogočite.

Nadomestna vrstica lahko prikaže nameščene gradnike, vendar imajo gradniki tretjih oseb, ki se opirajo na storitve, tam lahko zmanjšano funkcionalnost, ker vrstica ne sme zahtevati objekta žive storitve drugega vtičnika. Preklopite nazaj na vgrajeno `omarchy.bar`, če tak gradnik potrebuje svojo spremljevalno storitev.

Nato repozitorij klonira v pripravljalni imenik, preveri manifest, zavrne namestitev, če drug vtičnik že prevzema ta id, in ga premakne v `~/.config/omarchy/plugins/<id>/`. Brez `--enable` vas vpraša, ali ga želite zdaj vklopiti, vi pa lahko rečete ne in najprej preberete kodo. Če želite povedati, kam gre gradnik vrstice, mu določite postavitev — `--section tray`, `--index 2` ali `--before`/`--after` drugega gradnika — kar ga vklopi kar tam, brez vprašanj. Nikoli ne zažene ničesar iz vtičnika, nikoli ne izvede namestitvenega hooka in nikoli ne zahteva sudo — klonira datoteke, preveri manifest in prek IPC obrne en bit.

Posodabljanje je poteg fast-forward istega delovnega izvoda:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Brez id-ja posodobi vsak vtičnik, upravljan z gitom, ki ga imate. Pred uporabo vam pokaže diff, zavrne posodobitev, če imate lokalne spremembe, mimo katerih ne more narediti fast-forwarda, in se povrne nazaj, če nova revizija ne prestane preverjanja.

```
omarchy plugin remove acme.weather
```

Odstranitev vtičnik najprej onemogoči, nato ga izbriše, če je delovni izvod gita (repozitorij še vedno obstaja navzgor), ali odstrani povezavo nanj, če je simbolna povezava. Ročno izdelana mapa vtičnika brez repozitorija git se namesto, da bi bila dokončno izbrisana, premakne v časovno označeno varnostno kopijo znotraj imenika vtičnikov.

## Kloniranje vgrajenega vtičnika za spreminjanje

To je moj najljubši del. Če želite spremeniti delovanje vgrajenega gradnika, ne urejajte datotek pod `$OMARCHY_PATH` — te pripadajo paketu in naslednja posodobitev jih bo prepisala. Namesto tega ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira celoten vtičnik v `~/.config/omarchy/plugins/dhh.clock` (vaše uporabniško ime, ne moje), ga preimenuje v "Moja ura", ga omogoči in preklopi lupino z vgrajenega na vašo kopijo — pri tem ohrani položaj in nastavitve obstoječega gradnika vrstice. Dodajte `--edit`, da novi imenik takoj odprete v svojem `$EDITOR`, kar za vas naredi meni _Setup > Plugins > Clone Plugin_.

Predpona z uporabniškim imenom poskrbi, da id vašega klona ostane vaš, zato deljenje ne trči z nikomer drugim. Klici na izvirni vgrajeni id se preusmerijo na vaš klon, zato ni treba posodabljati ničesar, kar se je sklicevalo na `omarchy.clock`. In če naredite zmešnjavo, `omarchy plugin remove dhh.clock` vrne vgrajenega nazaj.

Shranjevanje datoteke kjer koli pod `~/.config/omarchy/plugins/` samodejno znova naloži kodo vtičnika, tako da lahko urejevalnik pustite odprt in opazujete, kako vaše spremembe začnejo veljati.

## Pisanje lastnega vtičnika

Vtičnik je imenik z `manifest.json` in nekaj QML. Manifest navede `schemaVersion: 1`, `id`, `name`, `version`, eno ali več `kinds` in objekt `entryPoints`, ki kaže na datoteko QML za vsako vrsto:

| Vrsta | Kaj je |
|------|------------|
| `bar-widget` | Komponenta, ki jo aktivna vrstica lahko vstavi v razdelek |
| `panel` | Trajno ali priklicano plavajoče okno |
| `overlay` | Celozaslonski prekrivni prikaz |
| `menu` | Priklicana površina menija |
| `service` | Singleton brez grafičnega vmesnika in brez uporabniškega vmesnika |
| `bar` | Celotna vrstica, ki nadomesti vgrajeno |

Vtičnik lahko navede več vrst hkrati — medijski vtičnik je hkrati `service` in `bar-widget`. Gradniki vrstice dobijo dodatni blok `barWidget` s prikaznim imenom, kategorijo, neobveznim `defaultSection` in `allowMultiple`, ki pove, ali je smiselno imeti na vrstici več kot enega. Večina gradnikov ga nastavi na `false`; distančniki in kazalniki ga nastavijo na `true`.

Preden karkoli objavite, to preverite:

```
omarchy plugin validate ./my-plugin
```

To zažene ista preverjanja, kot jih lupina izvaja ob nalaganju: različico sheme, obvezna polja, id, ki ni rezerviran, vstopne točke, ki so varne relativne poti in dejansko obstajajo, vstopno točko za vsako vrsto, ki ste jo navedli, in nobenih simbolnih povezav kjer koli znotraj mape.

Za razvoj vtičnikov glejte [referenco lupine](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) in [katalog vtičnikov prvega proizvajalca](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Deljenje vašega vtičnika s svetom

Ko naredite nekaj, kar vam je všeč, to postavite v javni repozitorij git. To je celoten mehanizem distribucije — kdorkoli lahko nato zoper vaš URL zažene `omarchy plugin add` in ga ima v nekaj sekundah zagnanega.

Da ga ljudje dejansko najdejo, ga navedite na [plugins.omarchy.org](https://plugins.omarchy.org). To je tržnica za vtičnike lupine Omarchy in prvo mesto, kamor je treba pogledati, ko se sprašujete, ali je kdo že izdelal gradnik, ki ga nameravate napisati. Prebrskajte jo, preden začnete!
