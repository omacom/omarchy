# Dodaci za ljusku

Gotovo sve što vidite na Omarchy radnoj površini je dodatak: gornja traka i svaki widget na njoj, paneli koji se spuštaju s nje, preklapanja preko cijelog zaslona poput alata za odabir emojija i upravitelja međuspremnika, sam Omarchy izbornik, zaslon za zaključavanje i pozadinske usluge koje prate vašu bateriju i noću zagrijavaju vaš zaslon. Svi se izvode unutar jednog dugotrajnog programa nazvanog `omarchy-shell`, izgrađenog na Quickshellu.

To vam je važno jer to znači da možete isključiti dijelove radne površine, zamijeniti ih, dodati one koje su izradili drugi ljudi ili napisati vlastite, bez dodirivanja ijednog retka izvornog koda Omarchyja.

Postoje dvije vrste:

- **Ugrađeni dodaci** isporučuju se s Omarchyjem i nalaze se u `$OMARCHY_PATH/shell/plugins/`. Svi njihovi id-jevi počinju s `omarchy.`, poput `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Taj je prefiks rezerviran, pa ga nijedan tuđi dodatak ne može prisvojiti.
- **Dodaci trećih strana** sve je što sami dodate, vaši vlastiti eksperimenti ili nešto što ste pronašli na internetu. Nalaze se u `~/.config/omarchy/plugins/` i dobivaju ograničeniji pogled na ljusku od ugrađenih.

## Pregled onoga što imate

```
omarchy plugin list
```

To ispisuje svaki dodatak s njegovim id-jem, je li omogućen, je li ugrađen ili od treće strane, njegovim vrstama i njegovim nazivom za prikaz. Dodajte `--json` ako ga prosljeđujete nečem drugom.

## Uključivanje i isključivanje

Upotrijebite _Setup > Plugins_ u Omarchy izborniku (`Super + Space`), koji ima Enable, Disable, Add, Clone i Remove, svaki s alatom za odabir koji nudi samo dodatke koji imaju smisla za tu radnju. Ili iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama traka je dodatak bez stanja isključenosti. Uvijek postoji točno jedna traka, pa je zamjenjujete omogućavanjem druge. Gdje se widgeti nalaze na traci opisano je u [gornjoj traci](09-the-top-bar.md).

## Dodavanje dodatka koji je izradio netko drugi

Započnite na [plugins.omarchy.org](https://plugins.omarchy.org), tržištu za dodatke za Omarchy ljusku. Dodatak treće strane samo je git repozitorij s datotekom `manifest.json` u svom korijenu, pa ga dodajete pomoću njegove URL adrese, iz _Setup > Plugins > Add Plugin_ ili iz terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prije nego što išta učini, prikazuje vam URL i traži da potvrdite. Shvatite to ozbiljno: dodatak je kod bez sandboxa koji se izvodi unutar vaše radne površine, sa svime do čega vaš korisnički račun može doći. Omarchy svoje usluge provjere autentičnosti drži izvan dosega dodatka treće strane, ali to je jedini zid. Dodajte samo repozitorije koje ste spremni pokretati i pročitajte ih prije nego što ih omogućite.

Dodavanje dodatka samo kopira datoteke. Preuzima repozitorij, provjerava je li to valjan dodatak, odbija ako drugi dodatak već prisvaja isti id i premješta ga u `~/.config/omarchy/plugins/<id>/`. Nikada ne pokreće ništa iz dodatka, nikada ne izvršava instalacijsku kuku i nikada ne traži sudo. Bez `--enable` pita želite li ga sada uključiti, a možete reći ne i prvo otići pročitati kod.

Da biste odredili gdje ide widget na traci, dodijelite mu položaj: `--section tray`, `--index 2` ili `--before`/`--after` drugog widgeta. Time ga uključujete točno tamo, bez pitanja.

### Ažuriranje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id-ja ažurira svaki dodatak koji ste dodali iz gita. Prikazuje vam diff prije nego što ga primijeni, odbija ažuriranje ako imate lokalne promjene pokraj kojih ne može napraviti fast-forward i vraća se natrag ako nova verzija ne prođe provjeru valjanosti.

### Uklanjanje

```
omarchy plugin remove acme.weather
```

Uklanjanje prvo onemogućuje dodatak, a zatim ga briše ako je došao iz gita (repozitorij je i dalje na internetu) ili uklanja poveznicu na njega ako je simbolička poveznica. Ručno izrađena mapa dodatka bez git repozitorija premješta se u sigurnosnu kopiju s vremenskom oznakom unutar direktorija dodataka umjesto da se izravno izbriše.

## Kloniranje ugrađenog dodatka radi njegove izmjene

Ovo je moj omiljeni dio. Ako želite promijeniti kako se ugrađeni widget ponaša, nemojte uređivati datoteke pod `$OMARCHY_PATH`. One pripadaju paketu i sljedeće ažuriranje će ih prepisati. Umjesto toga ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira cijeli dodatak u `~/.config/omarchy/plugins/dhh.clock` (vaše korisničko ime, ne moje), preimenuje ga u "My Clock", omogućuje ga i prebacuje ljusku s ugrađenog na vašu kopiju, zadržavajući položaj i postavke postojećeg widgeta na traci. Dodajte `--edit` da biste novi direktorij odmah otvorili u svom `$EDITOR`-u, što izbornik _Setup > Plugins > Clone Plugin_ čini za vas.

Prefiks s korisničkim imenom čuva id vašeg klona vašim, pa dijeljenje ne dolazi u sukob ni s čijim tuđim. Sve što se odnosilo na `omarchy.clock` usmjerava se na vaš klon, pa ništa drugo nije potrebno ažurirati. A ako od toga napravite nered, `omarchy plugin remove dhh.clock` vraća ugrađeni.

Spremanje datoteke bilo gdje pod `~/.config/omarchy/plugins/` automatski ponovno učitava dodatak, pa urednik možete ostaviti otvorenim i gledati kako vaše promjene stižu.

## Pisanje vlastitog

Dodatak je direktorij s datotekom `manifest.json` i nešto QML-a, jezika kojim su pisana sučelja Quickshella. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, jednu ili više `kinds` i objekt `entryPoints` koji upućuje na QML datoteku za svaku vrstu:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponenta koju aktivna traka može smjestiti u odjeljak |
| `panel` | Trajni ili pozvani plutajući prozor |
| `overlay` | Preklapanje preko cijelog zaslona |
| `menu` | Pozvana površina izbornika |
| `service` | Jedinstvena pozadinska instanca bez korisničkog sučelja |
| `bar` | Cijela traka koja zamjenjuje ugrađenu |

Dodatak može odjednom deklarirati nekoliko vrsta: dodatak za medije istodobno je `service` i `bar-widget`. Widgeti za traku dobivaju dodatni blok `barWidget` s nazivom za prikaz, kategorijom, neobaveznim `defaultSection` i `allowMultiple`, što govori ima li smisla imati ih više od jednog na traci. Većina widgeta postavlja to na `false`; razdjelnici i indikatori postavljaju to na `true`.

Prije nego što išta objavite, provjerite ga:

```
omarchy plugin validate ./my-plugin
```

To pokreće iste provjere koje ljuska provodi pri učitavanju: verziju sheme, obavezna polja, id koji nije rezerviran, ulazne točke koje su sigurne relativne putanje i stvarno postoje, ulaznu točku za svaku vrstu koju ste prisvojili i nepostojanje simboličkih poveznica bilo gdje unutar mape.

Za razvoj dodataka pogledajte [referencu za ljusku](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalog dodataka prve strane](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Što dodaci trećih strana mogu i ne mogu raditi

- Dodatak treće strane dobiva sučelje ograničeno na vlastitu uslugu i životni ciklus, bez izravnog pristupa uslugama provjere autentičnosti. Vizualni dodaci i dalje dijele QML scenu ljuske, a sav kod dodataka izvodi se sa svime do čega vaš korisnički račun može doći.
- Klon ugrađenog dodatka zadržava samo konfiguracijske i UI pozive koji su njegovu izvorniku bili potrebni.
- Zamjenska traka može prikazivati instalirane widgete, ali widget treće strane koji ovisi o vlastitoj pozadinskoj usluzi tamo može imati smanjenu funkcionalnost jer traka ne smije zatražiti živu uslugu drugog dodatka. Vratite se na ugrađeni `omarchy.bar` ako takav widget treba svoju prateću uslugu.

### Kako se pohranjuje stanje omogućenosti

Stanje omogućenosti nalazi se u `~/.config/omarchy/shell.json`. Dodatak treće strane omogućen je točno kada se njegov id pojavi negdje u toj datoteci: kao stavka rasporeda trake, kao stavka u `plugins[]` ili kao `bar.id`. Ugrađeni dodaci koji nisu widgeti za traku obrnuti su: uključeni su prema zadanim postavkama i isključuju se samo ako su navedeni u `disabledPlugins[]`.

## Dijeljenje vašeg sa svijetom

Kad izradite nešto što vam se sviđa, stavite to u javni git repozitorij. To je cijeli mehanizam distribucije: svatko tada može pokrenuti `omarchy plugin add` s vašim URL-om i imati ga pokrenutog u nekoliko sekundi.

Kako biste ljudima pomogli da ga stvarno pronađu, uvrstite ga na [plugins.omarchy.org](https://plugins.omarchy.org). To je također prvo mjesto na koje treba pogledati kad se pitate je li netko već izradio widget koji se spremate napisati. Pregledajte ga prije nego što počnete!
