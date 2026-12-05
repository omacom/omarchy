# Dodaci za shell

Radna površina Omarchy radi kao jedan dugovječni proces Quickshell pod nazivom `omarchy-shell`, a gotovo sve što vidiš na zaslonu dodatak je unutar njega. Traka je dodatak. Isto vrijedi i za ploče koje se spuštaju iz nje, preklapanja preko cijelog zaslona poput birača emojija i upravitelja međuspremnika, sam izbornik Omarchy, zaslon za zaključavanje, dijaloški okvir polkit i usluge bez sučelja koje paze na tvoju bateriju i noću zagrijavaju tvoj zaslon.

To nije samo detalj implementacije. To znači da dijelove radne površine možeš isključiti, zamijeniti ih ili napisati vlastite, a da ne diraš ni retka izvornog koda Omarchyja.

Dodaci prve strane isporučuju se s Omarchyjem i nalaze se u `$OMARCHY_PATH/shell/plugins/`. Sve što sam dodaš — vlastite pokuse ili nešto što si pronašao na GitHubu — nalazi se u `~/.config/omarchy/plugins/`. Oboje se otkrivaju na isti način pri pokretanju, ali ugrađeni dodaci dobivaju pouzdana sučelja shella, dok dodaci trećih strana dobivaju ograničeno sučelje ograničeno na vlastitu uslugu i životni ciklus. Klonovi ugrađenih dodataka zadržavaju samo konfiguraciju specifičnu za izvor i pozive korisničkog sučelja potrebne za izvorno ponašanje.

## Kako vidjeti što imaš

```
omarchy plugin list
```

To ispisuje svaki otkriveni dodatak s njegovim id-jem, je li omogućen, je li prve ili treće strane, njegovim vrstama i nazivom za prikaz. Dodaj `--json` ako ga prosljeđuješ nečemu drugom.

ID-jevi dodataka nalaze se u imenskim prostorima. Svi ugrađeni počinju s `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — i taj je imenski prostor rezerviran, pa ga dodatak treće strane nikada ne može prisvojiti.

## Uključivanje i isključivanje

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ili upotrijebi izbornik: _Postavke > Dodaci_ ima Omogući, Onemogući, Dodaj, Kloniraj i Ukloni, svaki s biračem koji nudi samo dodatke koji imaju smisla za tu radnju.

Stanje omogućenosti pohranjeno je u `~/.config/omarchy/shell.json`, a pravilo se malo razlikuje za dvije vrste dodataka. Dodatak treće strane omogućen je točno kada se njegov id pojavi negdje u toj datoteci — kao stavka rasporeda trake, kao stavka u `plugins[]` ili kao `bar.id`. Za dodatke prve strane koji nisu widgeti trake vrijedi obratno: uključeni su prema zadanim postavkama i isključuju se samo ako se navedu u `disabledPlugins[]`.

Dodatak za cijelu traku uopće nema isključeno stanje. Uvijek postoji točno jedna traka, pa je zamjenjuješ omogućivanjem druge. Raspored widgeta trake obrađen je u [gornjoj traci](05-the-top-bar.md).

## Dodavanje dodatka iz gita

Dodatak treće strane samo je git repozitorij s datotekom `manifest.json` u korijenu.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prije nego što išta učini, izravno ti kaže da se dodaci izvode kao proizvoljan kôd bez sandboxa unutar tvog dugovječnog procesa shella, pokaže ti URL i traži da potvrdiš. Shvati to ozbiljno. Sučelje dodataka trećih strana ne izlaže izravno usluge autentifikacije, a zamjenska traka dobiva samo ograničene mogućnosti za konfigurirano korisničko sučelje koje nije za autentifikaciju. Vizualni dodaci i dalje dijele QML scenu shella i mogu prolaziti kroz obične nadređene objekte, dok se sav kôd dodataka izvodi sa svime čemu tvoj korisnički račun može pristupiti. Stanje autentifikacije zaštićeno je zasebno tako što se te usluge drže izvan grafa host objekata koji je dostupan. Dodaj samo repozitorije koje si spreman pokrenuti i pročitaj ih prije nego što ih omogućiš.

Zamjenska traka može prikazivati instalirane widgete, ali widgeti trećih strana koji se oslanjaju na usluge tamo mogu imati smanjenu funkcionalnost jer traka ne smije zatražiti objekt žive usluge drugog dodatka. Vrati se na ugrađenu `omarchy.bar` ako takav widget treba svoju prateću uslugu.

Zatim klonira repozitorij u privremeni direktorij za pripremu, provjerava manifest, odbija instalaciju ako drugi dodatak već prisvaja taj id i premješta ga u `~/.config/omarchy/plugins/<id>/`. Bez `--enable` pita želiš li ga sada uključiti, a ti možeš reći ne i prvo otići pročitati kôd. Da bi odredio gdje ide widget trake, navedi mu položaj — `--section tray`, `--index 2` ili `--before`/`--after` drugog widgeta — čime ga uključuješ baš tamo, bez ikakvih pitanja. Nikada ne pokreće ništa iz dodatka, nikada ne izvršava instalacijsku kuku i nikada ne traži sudo — klonira datoteke, provjerava manifest i preko IPC-a okreće jedan bit.

Ažuriranje je povlačenje istog tog check-outa metodom fast-forward:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id-ja ažurira svaki dodatak koji imaš, a kojim se upravlja gitom. Pokazuje ti diff prije primjene, odbija ažuriranje ako imaš lokalne promjene preko kojih ne može napraviti fast-forward i vraća se natrag ako nova revizija ne prođe provjeru.

```
omarchy plugin remove acme.weather
```

Uklanjanje prvo onemogućuje dodatak, zatim ga briše ako je git check-out (repozitorij i dalje postoji uzvodno) ili uklanja poveznicu ako je simbolička poveznica. Ručno izrađena mapa dodatka bez git repozitorija premješta se u sigurnosnu kopiju s vremenskom oznakom unutar direktorija dodataka umjesto da se odmah obriše.

## Kloniranje ugrađenog dodatka radi izmjene

Ovo mi je omiljeni dio. Ako želiš promijeniti kako se ugrađeni widget ponaša, nemoj uređivati datoteke pod `$OMARCHY_PATH` — one pripadaju paketu i sljedeće će ih ažuriranje prebrisati. Umjesto toga ga kloniraj:

```
omarchy plugin clone omarchy.clock
```

To kopira cijeli dodatak u `~/.config/omarchy/plugins/dhh.clock` (tvoje korisničko ime, ne moje), preimenuje ga u „Moj sat”, omogućuje ga i prebacuje shell s ugrađenog na tvoju kopiju — zadržavajući položaj i postavke postojećeg widgeta trake. Dodaj `--edit` da novi direktorij odmah otvoriš u svom `$EDITOR`, što za tebe radi izbornik _Postavke > Dodaci > Kloniraj dodatak_.

Prefiks korisničkog imena čini da id tvog klona ostane tvoj, pa dijeljenje ne dolazi u sukob ni s čijim drugim. Pozivi upućeni izvornom ugrađenom id-ju preusmjeravaju se na tvoj klon, pa ništa što se pozivalo na `omarchy.clock` nije potrebno ažurirati. A ako sve zabrljaš, `omarchy plugin remove dhh.clock` vraća ugrađeni dodatak.

Spremanje datoteke bilo gdje pod `~/.config/omarchy/plugins/` automatski ponovno učitava kôd dodatka, pa uređivač možeš ostaviti otvorenim i gledati kako tvoje promjene stupaju na snagu.

## Pisanje vlastitog dodatka

Dodatak je direktorij s datotekom `manifest.json` i nešto QML-a. Manifest deklarira `schemaVersion: 1`, `id`, `name`, `version`, jednu ili više `kinds` i objekt `entryPoints` koji upućuje na QML datoteku za svaku vrstu:

| Vrsta | Što je to |
|------|------------|
| `bar-widget` | Komponenta koju aktivna traka može umetnuti u odjeljak |
| `panel` | Trajni ili pozvani plutajući prozor |
| `overlay` | Preklapanje preko cijelog zaslona |
| `menu` | Pozvana površina izbornika |
| `service` | Singleton bez sučelja koji radi u pozadini |
| `bar` | Cijela traka koja zamjenjuje ugrađenu |

Dodatak može deklarirati nekoliko vrsta odjednom — dodatak za medije istovremeno je `service` i `bar-widget`. Widgeti trake dobivaju dodatni blok `barWidget` s nazivom za prikaz, kategorijom, neobaveznim `defaultSection` i `allowMultiple`, koji govori ima li smisla imati ih više od jednog na traci. Većina widgeta postavlja ga na `false`; razmaknici i indikatori postavljaju ga na `true`.

Prije nego što išta objaviš, provjeri to:

```
omarchy plugin validate ./my-plugin
```

To pokreće iste provjere koje shell radi pri učitavanju: verziju sheme, obavezna polja, id koji nije rezerviran, ulazne točke koje su sigurne relativne staze i stvarno postoje, ulaznu točku za svaku vrstu koju si naveo i nijednu simboličku poveznicu nigdje unutar mape.

Za razvoj dodataka pogledaj [referencu za shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalog dodataka prve strane](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Dijeljenje svojeg dodatka sa svijetom

Kada napraviš nešto što ti se sviđa, stavi to u javni git repozitorij. To je cijeli mehanizam distribucije — svatko zatim može pokrenuti `omarchy plugin add` na tvoj URL i imati ga pokrenutog za nekoliko sekundi.

Da bi ga ljudi stvarno mogli pronaći, navedi ga na [plugins.omarchy.org](https://plugins.omarchy.org). To je tržište za dodatke shella za Omarchy i prvo mjesto na koje trebaš pogledati kada se pitaš je li netko već napravio widget koji se spremaš napisati. Pregledaj ga prije nego što počneš!
