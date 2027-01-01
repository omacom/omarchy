# Vtičniki lupine

Skoraj vse, kar vidite na namizju Omarchy, je vtičnik: zgornja vrstica in vsak gradnik na njej, plošče, ki se spustijo pod njo, celozaslonski prekrivni elementi, kot sta izbirnik emojijev in upravitelj odložišča, sam meni Omarchy, zaklenjeni zaslon ter storitve v ozadju, ki spremljajo vašo baterijo in ponoči poskrbijo za toplejši prikaz na zaslonu. Vse to teče znotraj enega dolgo živečega programa z imenom `omarchy-shell`, zgrajenega na Quickshell.

To vam je pomembno, ker pomeni, da lahko dele namizja izklopite, jih zamenjate, dodate takšne, ki so jih naredili drugi, ali napišete svoje, ne da bi se dotaknili ene same vrstice izvorne kode Omarchy.

Obstajata dve vrsti:

- **Vgrajeni vtičniki** so priloženi Omarchy in živijo v `$OMARCHY_PATH/shell/plugins/`. Vsi njihovi id-ji se začnejo z `omarchy.`, na primer `omarchy.clock`, `omarchy.network` in `omarchy.notifications`. Ta predpona je rezervirana, zato je ne more prevzeti noben drug vtičnik.
- **Vtičniki tretjih oseb** je vse, kar dodate sami, vaši lastni poskusi ali nekaj, kar ste našli na spletu. Živijo v `~/.config/omarchy/plugins/` in imajo omejenejši pogled na lupino kot vgrajeni.

## Ogled tega, kar imate

```
omarchy plugin list
```

Ta izpiše vsak vtičnik z njegovim id-jem, ali je omogočen, ali je vgrajen ali od tretje osebe, njegovimi vrstami in njegovim prikaznim imenom. Dodajte `--json`, če ga dovajate čemu drugemu.

## Vklop in izklop

Uporabite _Nastavitev > Vtičniki_ v meniju Omarchy (`Super + Space`), ki ima možnosti Omogoči, Onemogoči, Dodaj, Kloniraj in Odstrani, vsako z izbirnikom, ki ponudi samo vtičnike, ki so smiselni za to dejanje. Ali pa iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama vrstica je vtičnik brez stanja izklopa. Vedno obstaja natanko ena vrstica, zato jo zamenjate tako, da omogočite drugo. Kje na vrstici so gradniki, je opisano v [zgornji vrstici](09-the-top-bar.md).

Pozivi za avtorizacijo na namizju Omarchy (Polkit) potrebujejo zaklenjeni zaslon, da potrdi, da ste odklenjeni. Če onemogočite `omarchy.lock` brez delujoče zamenjave, namizje zavrne zahteve, ne da bi prikazalo poziv, tudi medtem ko uporabljate namizje. Zaženite `omarchy plugin enable omarchy.lock` in poskusite dejanje znova. To ne spremeni delovanja `sudo` v terminalu.

## Dodajanje vtičnika, ki ga je naredil nekdo drug

Začnite na [plugins.omarchy.org](https://plugins.omarchy.org), tržnici za vtičnike lupine Omarchy. Vtičnik tretje osebe je preprosto git repozitorij z `manifest.json` v korenu, zato ga dodate z njegovim URL-jem, iz _Nastavitev > Vtičniki > Dodaj_ ali iz terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Preden naredi kar koli, vam pokaže URL in vas prosi za potrditev. Vzemite to resno: vtičnik je koda brez peskovnika, ki teče znotraj vašega namizja, z dostopom do vsega, do česar lahko dostopa vaš uporabniški račun. Omarchy svoje storitve za preverjanje pristnosti drži zunaj dosega vtičnikov tretjih oseb, vendar je to edini zid. Dodajajte samo repozitorije, ki ste jih pripravljeni zagnati, in jih preberite, preden jih omogočite.

Dodajanje vtičnika samo kopira datoteke. Prenese repozitorij, preveri, ali gre za veljaven vtičnik, zavrne, če drug vtičnik že uporablja isti id, in ga premakne v `~/.config/omarchy/plugins/<id>/`. Nikoli ne zažene ničesar iz vtičnika, nikoli ne izvede namestitvene kljuke in nikoli ne zahteva `sudo`. Brez `--enable` vas vpraša, ali ga želite vklopiti zdaj, lahko pa rečete ne in najprej greste prebrat kodo.

Če želite povedati, kam sodi gradnik vrstice, mu podajte umestitev: `--section tray`, `--index 2` ali `--before`/`--after` za drug gradnik. To ga vklopi kar tam, brez vprašanja.

### Posodabljanje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Brez id-ja posodobi vsak vtičnik, ki ste ga dodali iz gita. Pred uporabo vam pokaže razliko in zavrne posodobitve, ki bi prepisale lokalne spremembe ali prezrte datoteke. Posodobitev skupaj z morebitnimi ohranjenimi lokalnimi spremembami preveri, preden spremeni nameščeno kopijo. Če preverjanje ne uspe, ostaneta nameščena različica in lokalne spremembe takšne, kot so bile.

### Odstranjevanje

```
omarchy plugin remove acme.weather
```

Odstranitev vtičnik najprej onemogoči, nato ga izbriše, če je prišel iz gita (repozitorij je še vedno na spletu), ali prekine povezavo, če gre za simbolno povezavo. Ročno izdelana mapa vtičnika brez git repozitorija se premakne v varnostno kopijo s časovnim žigom znotraj imenika z vtičniki, namesto da bi bila dokončno izbrisana.

## Kloniranje vgrajenega vtičnika za spreminjanje

To je moj najljubši del. Če želite spremeniti delovanje vgrajenega gradnika, ne urejajte datotek pod `$OMARCHY_PATH`. Te pripadajo paketu in naslednja posodobitev jih bo prepisala. Namesto tega ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira celoten vtičnik v `~/.config/omarchy/plugins/dhh.clock` (vaše uporabniško ime, ne moje), ga preimenuje v "Moja ura", ga omogoči in preklopi lupino z vgrajenega na vašo kopijo, pri čemer ohrani položaj in nastavitve obstoječega gradnika vrstice. Dodajte `--edit`, da takoj odprete novi imenik v svojem `$EDITOR`, kar za vas naredi menijska možnost _Nastavitev > Vtičniki > Kloniraj_.

Predpona z uporabniškim imenom poskrbi, da id vašega klona ostane vaš, zato njegovo deljenje ne trči z nikomer drugim. Vse, kar se je sklicevalo na `omarchy.clock`, se preusmeri na vaš klon, zato ni treba posodabljati ničesar drugega. In če naredite zmešnjavo, `omarchy plugin remove dhh.clock` vrne vgrajeni vtičnik nazaj.

Shranjevanje datoteke kjer koli pod `~/.config/omarchy/plugins/` samodejno znova naloži vtičnik, zato lahko urejevalnik pustite odprt in opazujete, kako se vaše spremembe uveljavijo.

## Pisanje lastnega vtičnika

Vtičnik je imenik z `manifest.json` in nekaj QML, jezika, v katerem so napisani vmesniki Quickshell. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, eno ali več `kinds` ter objekt `entryPoints`, ki kaže na datoteko QML za vsako vrsto:

| Vrsta | Kaj je |
|------|------------|
| `bar-widget` | Sestavni del, ki ga aktivna vrstica lahko umesti v razdelek |
| `panel` | Vztrajno ali priklicano plavajoče okno |
| `overlay` | Celozaslonski prekrivni element |
| `menu` | Priklicana menijska površina |
| `service` | Brezglavi singleton brez uporabniškega vmesnika |
| `bar` | Celotna vrstica, ki zamenja vgrajeno |

Vtičnik lahko hkrati deklarira več vrst: medijski vtičnik je hkrati `service` in `bar-widget`. Gradniki vrstice dobijo dodaten blok `barWidget` s prikaznim imenom, kategorijo, neobveznim `defaultSection` in `allowMultiple`, ki pove, ali je smiselno imeti na vrstici več kot enega. Večina gradnikov ga nastavi na `false`; distančniki in kazalniki ga nastavijo na `true`.

Preden karkoli objavite, to preverite:

```
omarchy plugin validate ./my-plugin
```

To zažene enaka preverjanja, kot jih lupina opravi ob nalaganju: različico sheme, obvezna polja, id, ki ni rezerviran, vstopne točke, ki so varne relativne poti in dejansko obstajajo, vstopno točko za vsako vrsto, ki ste jo navedli, ter odsotnost simbolnih povezav kjer koli znotraj mape.

Za razvoj vtičnikov si oglejte [referenco za lupino](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) in [katalog izvornih vtičnikov](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kaj vtičniki tretjih oseb zmorejo in česa ne

- Vtičnik tretje osebe dobi vmesnik, omejen na svojo storitev in življenjski cikel, brez neposrednega dostopa do storitev za preverjanje pristnosti. Vizualni vtičniki še vedno delijo sceno QML lupine in vsa koda vtičnikov teče z dostopom do vsega, do česar lahko dostopa vaš uporabniški račun.
- Klon vgrajenega vtičnika obdrži samo konfiguracijske klice in klice uporabniškega vmesnika, ki jih je izvirnik potreboval.
- Nadomestna vrstica lahko prikaže nameščene gradnike, vendar ima gradnik tretje osebe, ki je odvisen od svoje storitve v ozadju, tam lahko omejeno funkcionalnost, ker vrstica ne sme zahtevati žive storitve drugega vtičnika. Preklopite nazaj na vgrajeno `omarchy.bar`, če tak gradnik potrebuje svojo spremljevalno storitev.

### Kako se shranjuje stanje omogočenosti

Stanje omogočenosti živi v `~/.config/omarchy/shell.json`. Vtičnik tretje osebe je omogočen natanko takrat, ko se njegov id pojavi nekje v tej datoteki: kot vnos postavitve vrstice, kot vnos v `plugins[]` ali kot `bar.id`. Pri vgrajenih vtičnikih, ki niso gradniki vrstice, je obratno: privzeto so vklopljeni in se izklopijo samo, če so navedeni v `disabledPlugins[]`.

## Deljenje vašega vtičnika s svetom

Ko naredite nekaj, kar vam je všeč, to postavite v javni git repozitorij. To je ves mehanizem distribucije: vsak lahko nato zažene `omarchy plugin add` na vaš URL in ga ima zagnanega v nekaj sekundah.

Da ljudem dejansko pomagate, da ga najdejo, ga navedite na [plugins.omarchy.org](https://plugins.omarchy.org). To je tudi prvo mesto, kamor poglejte, ko se sprašujete, ali je nekdo že naredil gradnik, ki ga nameravate napisati. Prebrskajte ga, preden začnete!
