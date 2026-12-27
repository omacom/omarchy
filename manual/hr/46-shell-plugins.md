# Dodaci za ljusku

Gotovo sve što vidite na Omarchy radnoj površini je dodatak: gornja traka i svaki widget na njoj, ploče koje se spuštaju s nje, preklapanja preko cijelog zaslona poput birača emojija i upravitelja međuspremnika, sam Omarchy izbornik, zaključani zaslon i pozadinske usluge koje prate vašu bateriju i noću zagrijavaju vaš zaslon. Svi se izvode unutar jednog dugovječnog programa zvanog `omarchy-shell`, izgrađenog na Quickshellu.

To vam je važno jer to znači da možete isključiti dijelove radne površine, zamijeniti ih, dodati one koje su napravili drugi ljudi ili napisati vlastite, bez diranja ijedne linije Omarchyjevog izvornog koda.

Postoje dvije vrste:

- **Ugrađeni dodaci** isporučuju se s Omarchyjem i žive u `$OMARCHY_PATH/shell/plugins/`. Njihovi id-jevi svi počinju s `omarchy.`, poput `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Taj je prefiks rezerviran, pa ga nijedan tuđi dodatak ne može prisvojiti.
- **Dodaci trećih strana** sve je što sami dodate, vaši vlastiti pokusi ili nešto što ste pronašli na internetu. Žive u `~/.config/omarchy/plugins/` i dobivaju ograničeniji pogled na ljusku od ugrađenih.

## Pregled onoga što imate

```
omarchy plugin list
```

To ispisuje svaki dodatak s njegovim id-jem, je li omogućen, je li ugrađen ili od treće strane, njegovim vrstama i njegovim prikaznim imenom. Dodajte `--json` ako ga prosljeđujete nečemu drugom.

## Uključivanje i isključivanje

Koristite _Postavljanje > Dodaci_ u Omarchy izborniku (`Super + Space`), koji ima Omogući, Onemogući, Dodaj, Kloniraj i Ukloni, svaki s biračem koji nudi samo dodatke koji imaju smisla za tu radnju. Ili iz terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sama traka je dodatak bez stanja isključenosti. Uvijek postoji točno jedna traka, pa je zamjenjujete omogućivanjem druge. Gdje widgeti sjede na traci objašnjeno je u [gornjoj traci](09-the-top-bar.md).

Omarchyjevi upiti za autorizaciju na radnoj površini (Polkit) trebaju zaključani zaslon kako bi potvrdili da ste otključani. Ako onemogućite `omarchy.lock` bez funkcionalne zamjene, radna površina odbija zahtjeve bez prikazivanja upita, čak i dok koristite radnu površinu. Pokrenite `omarchy plugin enable omarchy.lock` i ponovno pokušajte radnju. To ne mijenja način na koji `sudo` radi u terminalu.

## Dodavanje dodatka koji je napravio netko drugi

Krenite od [plugins.omarchy.org](https://plugins.omarchy.org), tržišta za Omarchy dodatke za ljusku. Dodatak treće strane samo je git repozitorij s `manifest.json` u svom korijenu, pa jedan dodajete njegovim URL-om, iz _Postavljanje > Dodaci > Dodaj_ ili terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prije nego što išta učini, prikazuje vam URL i traži da potvrdite. Shvatite to ozbiljno: dodatak je kod bez sandboxa koji se izvodi unutar vaše radne površine, sa svime do čega vaš korisnički račun može doći. Omarchy drži svoje usluge provjere autentičnosti izvan dosega dodatka treće strane, ali to je jedini zid. Dodajte samo repozitorije koje ste voljni pokrenuti i pročitajte ih prije nego što ih omogućite.

Dodavanje dodatka samo kopira datoteke. Preuzima repozitorij, provjerava je li valjani dodatak, odbija ako drugi dodatak već prisvaja isti id i premješta ga u `~/.config/omarchy/plugins/<id>/`. Nikada ne pokreće ništa iz dodatka, nikada ne izvršava instalacijsku kuku i nikada ne traži sudo. Bez `--enable` pita želite li ga sada uključiti, a možete reći ne i prvo otići pročitati kod.

Da biste rekli gdje widget za traku ide, dajte mu položaj: `--section tray`, `--index 2` ili `--before`/`--after` drugog widgeta. To ga uključuje upravo ondje, bez pitanja.

### Ažuriranje

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id-ja ažurira svaki dodatak koji ste dodali iz gita. Prikazuje vam razliku prije primjene, odbija ažuriranje ako imate lokalne promjene pokraj kojih se ne može fast-forwardati i vraća se natrag ako nova verzija ne prođe validaciju.

### Uklanjanje

```
omarchy plugin remove acme.weather
```

Uklanjanje prvo onemogućuje dodatak, zatim ga briše ako je došao iz gita (repozitorij je još uvijek na internetu) ili uklanja poveznicu ako je simbolička poveznica. Mapa dodatka izrađena rukom bez git repozitorija premješta se u sigurnosnu kopiju s vremenskom oznakom unutar direktorija dodataka umjesto da se izravno izbriše.

## Kloniranje ugrađenog dodatka za izmjenu

Ovo mi je najdraži dio. Ako želite promijeniti kako se ugrađeni widget ponaša, nemojte uređivati datoteke pod `$OMARCHY_PATH`. One pripadaju paketu i sljedeće ažuriranje će ih prepisati. Umjesto toga ga klonirajte:

```
omarchy plugin clone omarchy.clock
```

To kopira cijeli dodatak u `~/.config/omarchy/plugins/dhh.clock` (vaše korisničko ime, ne moje), preimenuje ga u "Moj sat", omogućuje ga i prebacuje ljusku s ugrađenog na vašu kopiju, zadržavajući položaj i postavke postojećeg widgeta za traku. Dodajte `--edit` da novi direktorij odmah otvorite u svom `$EDITOR`, što izbornik _Postavljanje > Dodaci > Kloniraj_ čini za vas.

Prefiks korisničkog imena čini id vašeg klona vašim, pa dijeljenje ne dolazi u sukob ni s čijim tuđim. Sve što se odnosilo na `omarchy.clock` usmjerava se na vaš klon, pa ništa drugo ne treba ažurirati. A ako napravite nered, `omarchy plugin remove dhh.clock` vraća ugrađeni.

Spremanje datoteke bilo gdje pod `~/.config/omarchy/plugins/` automatski ponovno učitava dodatak, pa možete ostaviti uređivač otvorenim i gledati kako vaše promjene stižu.

## Pisanje vlastitog

Dodatak je direktorij s `manifest.json` i nešto QML-a, jezika u kojem se pišu Quickshell sučelja. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, jednu ili više `kinds` i objekt `entryPoints` koji upućuje na QML datoteku za svaku vrstu:

| Vrsta | Što je to |
|------|------------|
| `bar-widget` | Komponenta koju aktivna traka može ubaciti u odjeljak |
| `panel` | Trajni ili pozvani plutajući prozor |
| `overlay` | Preklapanje preko cijelog zaslona |
| `menu` | Pozvana površina izbornika |
| `service` | Singleton bez grafičkog sučelja koji radi u pozadini |
| `bar` | Potpuna traka koja zamjenjuje ugrađenu |

Dodatak može deklarirati nekoliko vrsta odjednom: medijski dodatak je i `service` i `bar-widget`. Widgeti za traku dobivaju dodatni blok `barWidget` s prikaznim imenom, kategorijom, neobaveznim `defaultSection` i `allowMultiple`, koji govori ima li smisla imati ih više od jednog na traci. Većina widgeta postavlja to na `false`; razdjelnici i pokazatelji postavljaju to na `true`.

Prije nego što išta objavite, provjerite ga:

```
omarchy plugin validate ./my-plugin
```

To pokreće iste provjere koje ljuska radi pri učitavanju: verziju sheme, obavezna polja, id koji nije rezerviran, ulazne točke koje su sigurni relativni putovi i zapravo postoje, ulaznu točku za svaku vrstu koju ste naveli i odsutnost simboličkih poveznica bilo gdje unutar mape.

Za razvoj dodataka pogledajte [referencu za ljusku](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalog dodataka prve strane](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Što dodaci trećih strana mogu, a što ne mogu

- Dodatak treće strane dobiva sučelje ograničeno na vlastitu uslugu i životni ciklus, bez izravnog pristupa uslugama provjere autentičnosti. Vizualni dodaci i dalje dijele QML scenu ljuske, a sav kod dodataka izvodi se sa svime do čega vaš korisnički račun može doći.
- Klon ugrađenog dodatka zadržava samo konfiguracijske i UI pozive koji su njegovom izvorniku bili potrebni.
- Zamjenska traka može prikazivati instalirane widgete, ali widget treće strane koji ovisi o vlastitoj pozadinskoj usluzi ondje može imati smanjenu funkcionalnost, jer traka ne smije zatražiti živu uslugu drugog dodatka. Vratite se na ugrađeni `omarchy.bar` ako takav widget treba svoju prateću uslugu.

### Kako se pohranjuje omogućeno stanje

Omogućeno stanje živi u `~/.config/omarchy/shell.json`. Dodatak treće strane omogućen je točno kada se njegov id pojavi negdje u toj datoteci: kao stavka rasporeda trake, kao stavka u `plugins[]` ili kao `bar.id`. Ugrađeni dodaci koji nisu widgeti za traku rade obrnuto: uključeni su prema zadanim postavkama i isključuju se samo ako su navedeni u `disabledPlugins[]`.

## Dijeljenje vašeg sa svijetom

Kada napravite nešto što vam se sviđa, stavite to u javni git repozitorij. To je cijeli mehanizam distribucije: svatko tada može pokrenuti `omarchy plugin add` na vaš URL i imati ga pokrenutog u nekoliko sekundi.

Da biste ljudima pomogli da ga zapravo pronađu, navedite ga na [plugins.omarchy.org](https://plugins.omarchy.org). To je ujedno prvo mjesto na kojem treba potražiti kada se pitate je li netko već izradio widget koji ćete upravo napisati. Pregledajte ga prije nego što počnete!
