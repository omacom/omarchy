# Dodaci ljuske

Gotovo sve što vidite na Omarchy radnoj površini je dodatak: gornja traka i svaki widget na njoj, paneli koji se spuštaju s nje, preklapanja preko cijelog zaslona poput birača emojija i upravitelja međuspremnika, sam Omarchy izbornik, zaslon za zaključavanje i pozadinske usluge koje prate vašu bateriju i noću zagrijavaju vaš zaslon. Svi oni rade unutar jednog dugovječnog programa koji se zove `omarchy-shell`, izgrađenog na Quickshellu.

To vam je važno jer znači da dijelove radne površine možete isključiti, zamijeniti ih, dodati one koje su napravili drugi ljudi ili napisati vlastite, a da ne dotaknete ni retka Omarchyjeva izvornog koda.

Postoje dvije vrste:

- **Ugrađeni dodaci** dolaze s Omarchyjem i nalaze se u `$OMARCHY_PATH/shell/plugins/`. Svi njihovi id-jevi počinju s `omarchy.`, poput `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Taj je prefiks rezerviran, pa ga nijedan tuđi dodatak ne može prisvojiti.
- **Dodaci trećih strana** sve je što sami dodate, vaši vlastiti eksperimenti ili nešto što ste pronašli na internetu. Nalaze se u `~/.config/omarchy/plugins/` i dobivaju ograničeniji pogled na ljusku od ugrađenih.

## Pregled onoga što imate

```
omarchy plugin list
```

To ispisuje svaki dodatak s njegovim id-jem, je li omogućen, je li ugrađen ili od treće strane, njegovim vrstama i njegovim prikazanim imenom. Dodajte `--json` ako ga prosljeđujete nečemu drugom.

## Uključivanje i isključivanje

Koristite _Setup > Plugins_ u Omarchy izborniku (`Super + Space`), koji ima Enable, Disable, Add, Clone i Remove, svaki s biračem koji nudi samo dodatke koji imaju smisla za tu radnju. Ili iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama traka je dodatak bez stanja isključenosti. Uvijek postoji točno jedna traka, pa je zamjenjujete tako da omogućite drugu. Gdje widgeti sjede na traci obrađeno je u [gornjoj traci](09-the-top-bar.md).

## Dodavanje dodatka koji je napravio netko drugi

Krenite od [plugins.omarchy.org](https://plugins.omarchy.org), tržišta za Omarchy dodatke ljuske. Dodatak treće strane samo je git repozitorij s `manifest.json` u svom korijenu, pa ga dodajete s njegovim URL-om, iz _Setup > Plugins > Add_ ili iz terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prije nego što išta napravi, pokaže vam URL i traži da potvrdite. Shvatite to ozbiljno: dodatak je neizolirani kod koji radi unutar vaše radne površine, sa svime što vaš korisnički račun može dosegnuti. Omarchy svoje usluge autentifikacije drži izvan dosega dodatka treće strane, ali to je jedini zid. Dodajte samo repozitorije koje ste spremni pokrenuti i pročitajte ih prije nego što ih omogućite.

Dodavanje dodatka samo kopira datoteke. Preuzima repozitorij, provjerava je li valjan dodatak, odbija ako drugi dodatak već prisvaja isti id i premješta ga u `~/.config/omarchy/plugins/<id>/`. Nikada ne pokreće ništa iz dodatka, nikada ne izvršava kuku za instalaciju i nikada ne traži sudo. Bez `--enable` pita želite li ga sada uključiti, a možete reći ne i prvo otići pročitati kod.

Da biste rekli gdje widget trake ide, dajte mu položaj: `--section tray`, `--index 2` ili `--before`/`--after` drugog widgeta. To ga uključuje upravo tamo, bez pitanja.

### Ažuriranje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id-ja ažurira svaki dodatak koji ste dodali iz gita. Pokazuje vam diff prije nego što ga primijeni, odbija ažurirati ako imate lokalne promjene koje ne može preskočiti fast-forwardom i vraća prethodnu verziju ako nova verzija ne prođe validaciju.

### Uklanjanje

```
omarchy plugin remove acme.weather
```

Uklanjanje prvo onemogućuje dodatak, zatim ga briše ako je došao iz gita (repozitorij je i dalje na internetu) ili uklanja poveznicu na njega ako je simbolička poveznica. Ručno izrađena mapa dodatka bez git repozitorija premješta se u sigurnosnu kopiju s vremenskom oznakom unutar direktorija dodataka umjesto da se odmah izbriše.

## Kloniranje ugrađenog dodatka da biste ga izmijenili

Ovo mi je najdraži dio. Ako želite promijeniti kako se ugrađeni widget ponaša, nemojte uređivati datoteke pod `$OMARCHY_PATH`. One pripadaju paketu i sljedeće ažuriranje će ih prebrisati. Umjesto toga ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira cijeli dodatak u `~/.config/omarchy/plugins/dhh.clock` (vaše korisničko ime, ne moje), preimenuje ga u "My Clock", omogućuje ga i prebacuje ljusku s ugrađenog na vašu kopiju, zadržavajući položaj i postavke postojećeg widgeta trake. Dodajte `--edit` da odmah otvorite novi direktorij u svom `$EDITOR` -u, što za vas radi _Setup > Plugins > Clone_ u izborniku.

Prefiks korisničkog imena čuva da id vašeg klona ostane vaš, pa se dijeljenje ne sudara ni s čijim tuđim. Sve što se odnosilo na `omarchy.clock` preusmjerava se na vaš klon, pa ništa drugo ne treba ažurirati. A ako napravite nered, `omarchy plugin remove dhh.clock` vraća ugrađeni.

Spremanje datoteke bilo gdje pod `~/.config/omarchy/plugins/` automatski ponovno učitava dodatak, pa uređivač možete ostaviti otvorenim i gledati kako vaše promjene stižu.

## Pisanje vlastitog dodatka

Dodatak je direktorij s `manifest.json` i nešto QML-a, jezika na kojem su napisana Quickshell sučelja. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, jednu ili više `kinds` i objekt `entryPoints` koji upućuje na QML datoteku za svaku vrstu:

| Vrsta | Što je to |
|------|------------|
| `bar-widget` | Komponenta koju aktivna traka može ubaciti u odjeljak |
| `panel` | Trajni ili pozvani plutajući prozor |
| `overlay` | Preklapanje preko cijelog zaslona |
| `menu` | Pozvana površina izbornika |
| `service` | Singleton bez sučelja koji radi u pozadini |
| `bar` | Potpuna traka koja zamjenjuje ugrađenu |

Dodatak može odjednom deklarirati nekoliko vrsta: medijski dodatak je i `service` i `bar-widget`. Widgeti trake dobivaju dodatni blok `barWidget` s prikazanim imenom, kategorijom, neobaveznim `defaultSection` i `allowMultiple`, što govori ima li smisla imati ih više od jednog na traci. Većina widgeta postavlja to na `false`; elementi za razmak i indikatori postavljaju to na `true`.

Prije nego što išta objavite, provjerite ga:

```
omarchy plugin validate ./my-plugin
```

To pokreće iste provjere koje ljuska radi pri učitavanju: verziju sheme, obavezna polja, id koji nije rezerviran, ulazne točke koje su sigurne relativne putanje i stvarno postoje, ulaznu točku za svaku vrstu koju ste naveli i da nema simboličkih poveznica nigdje unutar mape.

Za razvoj dodataka pogledajte [referencu ljuske](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalog dodataka prve strane](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Što dodaci trećih strana mogu, a što ne mogu

- Dodatak treće strane dobiva sučelje ograničeno na vlastitu uslugu i životni ciklus, bez izravnog pristupa uslugama autentifikacije. Vizualni dodaci i dalje dijele QML scenu ljuske, a sav kod dodataka radi sa svime što vaš korisnički račun može dosegnuti.
- Klon ugrađenog dodatka zadržava samo konfiguracijske pozive i pozive korisničkog sučelja koji su njegovom izvorniku trebali.
- Zamjenska traka može prikazati instalirane widgete, ali widget treće strane koji ovisi o vlastitoj pozadinskoj usluzi tamo može imati smanjenu funkcionalnost jer traka ne smije zatražiti živu uslugu drugog dodatka. Vratite se na ugrađeni `omarchy.bar` ako takav widget treba svoju prateću uslugu.

### Kako se sprema stanje omogućenosti

Stanje omogućenosti nalazi se u `~/.config/omarchy/shell.json`. Dodatak treće strane omogućen je točno kada se njegov id pojavi negdje u toj datoteci: kao stavka rasporeda trake, kao stavka u `plugins[]` ili kao `bar.id`. S ugrađenim dodacima koji nisu widgeti trake obrnuto je: uključeni su prema zadanim postavkama i isključuju se samo tako da budu navedeni u `disabledPlugins[]`.

## Dijeljenje vašeg dodatka sa svijetom

Kad napravite nešto što vam se sviđa, stavite to u javni git repozitorij. To je cijeli mehanizam distribucije: svatko tada može pokrenuti `omarchy plugin add` na vaš URL i imati ga pokrenutog u nekoliko sekundi.

Da biste ljudima zapravo pomogli da ga pronađu, navedite ga na [plugins.omarchy.org](https://plugins.omarchy.org). To je ujedno prvo mjesto na koje treba pogledati kad se pitate je li netko već napravio widget koji se spremate napisati. Pregledajte ga prije nego što počnete!
