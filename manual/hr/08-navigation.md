# Prozori i radni prostori

Omarchy je popločana radna površina: prozori se sami raspoređuju kako bi ispunili zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih radnih površina) krećete se s tipkovnice. Sve u Omarchyju događa se putem tipkovnice. _SVE!_

Kad se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dockom, a možete kliknuti aplikaciju u docku ili logotip Omarchyja u gornjoj traci. Ali brzi je način pritisnuti `Super + Space` kako biste otkrili izbornik Omarchyja, a odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dockom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali izbornik Omarchyja većinu vremena nije ni zamišljen kao glavni način upravljanja sustavom. Možete biti brži od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno, pa drugo, i vidjet ćete magiju Hyprlandova popločavanja na djelu:

![Preglednik i terminal popločani jedan pokraj drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` kako biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

![Preglednik složen na vrhu terminala](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` kako biste ih vratili u položaje jedan pokraj drugoga. Zatim, dok ste u pregledniku, isprobajte `Super + Shift + Arrow Right` kako biste zamijenili prozore.

Sada isprobajte `Super + Shift + T` kako biste pokrenuli Monitor aktivnosti. On će se pojaviti kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor ima jednu, gdje god se nalazio. Možete ga popločati pomoću njegova gumba za popločavanje ili `Super + T` (i ponovno pritisnuti to isto kako bi opet postao plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` kako biste otvorili upravitelj datoteka. Imat ćete uredno četverostruko postavljanje:

![Četiri popločana prozora: preglednik, terminal, monitor aktivnosti i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje uokolo

Ovo su prečaci koje ćete koristiti cijeli dan. Potpuni je popis u [tipkovničkim prečacima](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Arrow` | Pomaknite fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamijenite prozor s onim u tom smjeru |
| `Super + 2` | Idite na drugi radni prostor |
| `Super + Shift + 2` | Premjestite fokusirani prozor na drugi radni prostor (`Super + Shift + 1` vraća ga natrag) |
| `Super + Shift + Alt + 2` | Premjestite fokusirani prozor na drugi radni prostor bez prebacivanja na njega |
| `Super + W` ili `Super + Q` | Zatvorite prozor |
| `Ctrl + Alt + Delete` | Zatvorite sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (dobro za YouTube!) |

Ako držite pritisnutu tipku `Super` i mišem kliknete prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora svaki monitor ima vlastitih radnih prostora 1 do 10, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite.
- `Super + Shift + Ctrl + Arrows` premješta prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` premješta radni prostor na kojem se nalazite na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan.

Monitor zadržava svoje radne prostore kad ga isključite: oni se pridružuju drugom zaslonu, numerirani iza onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

### Dwindle naspram rasporeda s pomicanjem

Zadani raspored Omarchyja zove se dwindle. On sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

![Raspored dwindle s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali također možete odabrati pretvoriti radni prostor u raspored s pomicanjem u kojem su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

![Raspored s pomicanjem s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na pomicanje](images/navigation-scrolling-layout.webp)

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje pomični, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom.

Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za pomicanje. Klik na tu oznaku također kruži kroz raspored, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

Odabir je po radnom prostoru i ostaje. Tako radni prostor 1 možete držati na dwindleu za pregledavanje, a radni prostor 2 na pomicanju za kod, i vratit će se tako nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća) nastavlja plutati kad se radni prostor vrati na popločavanje.

### Zadani raspored

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Odaberite ga pod _Izgled > Raspored radnog prostora_: Popločavanje, Plutajuće ili Pomicanje. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda ponovno ga postavlja na svaki radni prostor bez prozora, dok onaj s prozorima na njemu zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi poput tradicionalne radne površine: prozori se preklapaju, a vi ih sami premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje.

![Plutajući radni prostor s prozorima koji se preklapaju, od kojih svaki ima naslovnu traku i gumbe za minimiziranje, maksimiziranje, popločavanje i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor kako biste ga doveli u prednji plan.
- Mijenjajte mu veličinu s bilo kojeg ruba ili kuta.
- Dvokliknite naslovnu traku kako biste maksimizirali prozor uz zadržavanje gornje trake u vidnom polju, i ponovno kako biste vratili njegovu staru veličinu.
- `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju kako biste ga vratili.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na njegov vlastiti okvir preskače naslovnu traku i umjesto toga koristi vlastito zaglavlje; `Super + Alt + F` ga maksimizira, a `Super + M` ga minimizira.

### Dock

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svake aplikacije. `Super + Alt + Space` i _Aplikacije_ u izborniku Omarchyja također otvaraju tu mrežu. Dock ostaje vidljiv dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dođe do njegova ruba. Prozor na cijelom zaslonu skriva ga u potpunosti.

![Dock prikazan preko dva popločana prozora, upravitelja datoteka i Neovima](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Učinite ovo | Za |
| --- | --- |
| Kliknite aplikaciju | Otvorite je ili dovedite njezin prozor u prednji plan. Kliknite ponovno kako biste kružili kroz njezine prozore |
| Kliknite aplikaciju srednjom tipkom miša | Otvorite novi prozor |
| Kliknite aplikaciju desnom tipkom miša | Zadržite je u docku, izvadite je iz njega ili je zatvorite |
| Povucite ikonu duž docka | Premjestite je. Povlačenje pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Premjestite dock onamo |
| Kliknite desnom tipkom miša gumb za aplikacije | Postavite _Položaj_, _Raspored_, _Vidljivost_ i _Pozadinu_ |
| Kliknite desnom tipkom miša aplikaciju na mreži ili pritisnite `Delete` | Deinstalirajte je |

Nekoliko aplikacija na klik odgovara drukčije. Files vraća samo prozor s radnog prostora na kojem se nalazite, a inače otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor prvo vraća. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Izgled_ u izborniku Omarchyja i naredbe u terminalu mijenjaju iste postavke:

| Postavka | Što radi | U izborniku Omarchyja | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Odabire rub zaslona na kojem se dock nalazi | _Izgled > Dock > Položaj_ | `omarchy dock position left` |
| _Raspored_ | Postavlja [zadani raspored](#the-default-layout) | _Izgled > Raspored radnog prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidljivost_ | Drži dock uvijek vidljivim, čini da ga prva aplikacija skriva ili ga drži uvijek skrivenim | _Izgled > Dock > Vidljivost_ | `omarchy dock visibility always` |
| _Pozadina_ | Drži ikone uvijek _Staklastima_ ili _Prozirnima_ | _Izgled > Dock > Pozadina_ | `omarchy dock background glassy` |

Ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru, a na staklenoj polici koja zamućuje što god je iza njih kad radni prostor dobije prozor.

Kako biste isključili dock, upotrijebite _Izgled > Dock > Vidljivost > Isključi_ ili `omarchy dock visibility off`.

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` kako biste izravno išli na grupirane prozore po redu.

Prozor možete izvesti iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Na kraju, prozore izvan grupe možete u nju premjestiti sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnog prostora sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor otišli. Odlično za reproduktore videozapisa i slično.

![Monitor aktivnosti izdvojen i pluta iznad dva popločana prozora](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore tamo postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Na kraju, tu je Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (gravis na američkim rasporedima), a prozor tamo postavljate pomoću `Super + Shift + the key above Tab`.

Prvi put kad se otvori, pokreće vašeg zadanog [agenta](32-ai.md) ili traži da ga odaberete ako ga još niste izabrali. Dok konzola drži jedan prozor, spušta se kao središnja ploča umjesto da se proteže preko zaslona. Postavite drugu aplikaciju na nju i vraća se na punu širinu, tako da oboje imaju mjesta sjediti jedno pokraj drugoga.

Kako biste prozor maknuli sa scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine upravljanom mišem!
