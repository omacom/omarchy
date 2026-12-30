# Dodaci za ljusku

Gotovo sve što vidite na radnoj površini sustava Omarchy dodatak je: gornja traka i svaki widget na njoj, ploče koje se spuštaju s nje, preklapanja preko cijelog zaslona poput birača emojija i upravitelja međuspremnika, sam izbornik Omarchy, zaslon za zaključavanje i pozadinske usluge koje prate vašu bateriju i noću zagrijavaju vaš zaslon. Svi se izvode unutar jednog dugotrajnog programa pod nazivom `omarchy-shell`, izgrađenog na Quickshellu.

To vam je važno jer znači da dijelove radne površine možete isključiti, zamijeniti ih, dodati one koje su izradili drugi ljudi ili napisati vlastite, a da ne dirate ni redak izvornog kôda sustava Omarchy.

Postoje dvije vrste:

- **Ugrađeni dodaci** isporučuju se s Omarchyjem i nalaze se u `$OMARCHY_PATH/shell/plugins/`. Svi njihovi id-jevi počinju s `omarchy.`, poput `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Taj je prefiks rezerviran, pa ga nijedan tuđi dodatak ne može prisvojiti.
- **Dodaci trećih strana** sve je što sami dodate, vaši vlastiti pokusi ili nešto što ste pronašli na internetu. Nalaze se u `~/.config/omarchy/plugins/` i dobivaju ograničeniji pogled na ljusku nego ugrađeni.

## Kako vidjeti što imate

```
omarchy plugin list
```

To ispisuje svaki dodatak s njegovim id-jem, je li omogućen, je li ugrađen ili od treće strane, njegovim vrstama i nazivom za prikaz. Dodajte `--json` ako ga prosljeđujete nečemu drugome.

## Uključivanje i isključivanje

Koristite _Postavljanje > Dodaci_ u izborniku Omarchy (`Super + Space`), koji ima Omogući, Onemogući, Dodaj, Kloniraj i Ukloni, svaki s biračem koji nudi samo dodatke koji imaju smisla za tu radnju. Ili iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama traka dodatak je bez stanja isključenosti. Uvijek postoji točno jedna traka, pa je zamjenjujete omogućivanjem druge. Gdje widgeti sjede na traci obrađeno je u [gornjoj traci](09-the-top-bar.md).

Upute za autorizaciju radne površine sustava Omarchy (Polkit) trebaju zaslon za zaključavanje kako bi potvrdile da ste otključani. Ako onemogućite `omarchy.lock` bez funkcionalne zamjene, radna površina odbija zahtjeve bez prikazivanja upita, čak i dok koristite radnu površinu. Pokrenite `omarchy plugin enable omarchy.lock` i ponovno pokušajte radnju. To ne mijenja način na koji `sudo` radi u terminalu.

## Dodavanje dodatka koji je izradio netko drugi

Počnite na [plugins.omarchy.org](https://plugins.omarchy.org), tržištu za dodatke za ljusku sustava Omarchy. Dodatak treće strane jednostavno je git repozitorij s `manifest.json` u svom korijenu, pa ga dodajete njegovim URL-om, iz _Postavljanje > Dodaci > Dodaj_ ili iz terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prije nego što išta učini, pokazuje vam URL i traži da potvrdite. Shvatite to ozbiljno: dodatak je neizolirani kôd koji se izvodi unutar vaše radne površine, sa svime što vaš korisnički račun može dosegnuti. Omarchy svoje usluge autentifikacije drži izvan dosega dodatka treće strane, ali to je jedini zid. Dodajte samo repozitorije koje ste voljni pokrenuti i pročitajte ih prije nego što ih omogućite.

Dodavanje dodatka samo kopira datoteke. Preuzima repozitorij, provjerava je li valjan dodatak, odbija ako drugi dodatak već prisvaja isti id i premješta ga u `~/.config/omarchy/plugins/<id>/`. Nikada ne pokreće ništa iz dodatka, nikada ne izvršava instalacijsku kuku i nikada ne traži sudo. Bez `--enable` pita želite li ga sada uključiti, a možete reći ne i prvo otići pročitati kôd.

Da biste rekli gdje ide widget trake, dajte mu smještaj: `--section tray`, `--index 2` ili `--before`/`--after` drugog widgeta. To ga uključuje upravo tamo, bez pitanja.

### Ažuriranje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id-ja ažurira svaki dodatak koji ste dodali iz gita. Pokazuje vam diff prije nego što ga primijeni i odbija ažuriranja koja bi prebrisala lokalne izmjene ili zanemarene datoteke. Ažuriranje provjerava zajedno sa svim zadržanim lokalnim izmjenama prije nego što promijeni instaliranu kopiju. Ako provjera ne uspije, instalirana verzija i lokalne izmjene ostaju kakve su bile.

### Uklanjanje

```
omarchy plugin remove acme.weather
```

Uklanjanje prvo onemogućuje dodatak, a zatim ga briše ako je došao iz gita (repozitorij je i dalje na internetu) ili uklanja poveznicu ako je simbolička poveznica. Ručno izrađena mapa dodatka bez git repozitorija premješta se u sigurnosnu kopiju s vremenskom oznakom unutar direktorija dodataka umjesto da se izravno izbriše.

## Kloniranje ugrađenog dodatka radi njegove izmjene

Ovo mi je najdraži dio. Ako želite promijeniti kako se ugrađeni widget ponaša, nemojte uređivati datoteke pod `$OMARCHY_PATH`. One pripadaju paketu i sljedeće ažuriranje će ih prebrisati. Umjesto toga ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira cijeli dodatak u `~/.config/omarchy/plugins/dhh.clock` (vaše korisničko ime, ne moje), preimenuje ga u "Moj sat", omogućuje ga i prebacuje ljusku s ugrađenog na vašu kopiju, zadržavajući položaj i postavke postojećeg widgeta trake. Dodajte `--edit` da novi direktorij odmah otvorite u svom `$EDITOR`, što izbornik _Postavljanje > Dodaci > Kloniraj_ čini za vas.

Prefiks korisničkog imena čuva da id vašeg klona ostane vaš, pa njegovo dijeljenje ne dolazi u sukob ni s čijim drugim. Sve što se odnosilo na `omarchy.clock` usmjerava se na vaš klon, pa ništa drugo ne treba ažurirati. A ako od njega napravite zbrku, `omarchy plugin remove dhh.clock` vraća ugrađeni.

Spremanje datoteke bilo gdje pod `~/.config/omarchy/plugins/` automatski ponovno učitava dodatak, pa uređivač možete ostaviti otvorenim i gledati kako vaše promjene sjedaju.

## Pisanje vlastitog

Dodatak je direktorij s `manifest.json` i nešto QML-a, jezika na kojem su napisana sučelja Quickshella. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, jednu ili više `kinds` i objekt `entryPoints` koji upućuje na QML datoteku za svaku vrstu:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponenta koju aktivna traka može ubaciti u odjeljak |
| `panel` | Trajni ili prizvani plutajući prozor |
| `overlay` | Preklapanje preko cijelog zaslona |
| `menu` | Prizvana površina izbornika |
| `service` | Singleton bez sučelja i bez UI-ja |
| `bar` | Potpuna traka koja zamjenjuje ugrađenu |

Dodatak može odjednom deklarirati nekoliko vrsta: medijski dodatak istodobno je `service` i `bar-widget`. Widgeti trake dobivaju dodatni blok `barWidget` s nazivom za prikaz, kategorijom, neobaveznim `defaultSection` i `allowMultiple`, koji govori ima li smisla imati ih više od jednog na traci. Većina widgeta postavlja ga na `false`; razmaknice i indikatori postavljaju ga na `true`.

Prije nego što išta objavite, provjerite ga:

```
omarchy plugin validate ./my-plugin
```

To pokreće iste provjere koje ljuska provodi pri učitavanju: verziju sheme, obavezna polja, id koji nije rezerviran, ulazne točke koje su sigurne relativne putanje i stvarno postoje, ulaznu točku za svaku vrstu koju ste prisvojili i nijednu simboličku poveznicu nigdje unutar mape.

Za razvoj dodataka pogledajte [referencu za ljusku](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalog službenih dodataka](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Što dodaci trećih strana mogu, a što ne mogu

- Dodatak treće strane dobiva sučelje ograničeno na vlastitu uslugu i životni ciklus, bez izravnog pristupa uslugama autentifikacije. Vizualni dodaci i dalje dijele QML scenu ljuske, a sav kôd dodataka izvodi se sa svime što vaš korisnički račun može dosegnuti.
- Klon ugrađenog dodatka zadržava samo konfiguracijske i UI pozive koji su njegovom izvorniku bili potrebni.
- Zamjenska traka može prikazivati instalirane widgete, ali widget treće strane koji ovisi o vlastitoj pozadinskoj usluzi ondje može imati smanjenu funkcionalnost jer traci nije dopušteno zatražiti živu uslugu drugog dodatka. Vratite se na ugrađenu `omarchy.bar` ako takav widget treba svoju prateću uslugu.

### Kako se pohranjuje omogućeno stanje

Omogućeno stanje živi u `~/.config/omarchy/shell.json`. Dodatak treće strane omogućen je točno kada se njegov id pojavi negdje u toj datoteci: kao stavka rasporeda trake, kao stavka u `plugins[]` ili kao `bar.id`. Ugrađeni dodaci koji nisu widgeti trake obrnuti su: uključeni su prema zadanim postavkama i isključuju se samo tako da budu navedeni u `disabledPlugins[]`.

## Dijeljenje vašeg sa svijetom

Kada izradite nešto što vam se sviđa, stavite to u javni git repozitorij. To je cijeli mehanizam distribucije: svatko tada može pokrenuti `omarchy plugin add` prema vašem URL-u i imati ga pokrenutog u nekoliko sekundi.

Kako biste ljudima pomogli da ga stvarno pronađu, navedite ga na [plugins.omarchy.org](https://plugins.omarchy.org). To je i prvo mjesto na koje treba pogledati kada se pitate je li netko već izradio widget koji ćete upravo napisati. Pregledajte ga prije nego što počnete!
