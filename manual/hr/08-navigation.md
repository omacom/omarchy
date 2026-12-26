# Prozori i radni prostori

Omarchy je radna površina s popločavanjem: prozori se sami raspoređuju kako bi ispunili zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih radnih površina) krećete se s tipkovnice. Sve u Omarchyju radi se putem tipkovnice. _SVE!_

Kad se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dockom, a možete kliknuti aplikaciju u docku ili logotip Omarchyja u gornjoj traci. Ali brzi način je pritisnuti `Super + Space` za otkrivanje izbornika Omarchy, i odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dockom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali izbornik Omarchy nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možete biti brži od toga! Sve najvažnije aplikacije izravno su povezane s pojedinačnim prečacima. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja u akciji:

![Preglednik i terminal popločani jedan pokraj drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da ih složite jedan na drugi umjesto jedan pokraj drugoga:

![Preglednik složen na terminal](images/navigation-stacked.webp)

Pritisnite `Super + J` ponovno da ih vratite u položaj jedan pokraj drugoga. Zatim pokušajte `Super + Shift + Arrow Right` dok ste u pregledniku da zamijenite prozore.

Sada pokušajte `Super + Shift + T` da pokrenete Activity Monitor. On će se pojaviti kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god bio. Možete ga popločati koristeći njegov gumb za popločavanje ili `Super + T` (i pritisnuti to ponovno da opet postane plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` da otvorite upravitelj datoteka. Imat ćete uredno četverostruko postavljanje:

![Četiri popločana prozora: preglednik, terminal, monitor aktivnosti i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje uokolo

Ovo su prečaci koje ćete koristiti cijeli dan. Potpuni popis nalazi se u [prečaci](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Prečac | Funkcija |
| --- | --- |
| `Super + Arrow` | Premjesti fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamijeni prozor s onim u tom smjeru |
| `Super + 2` | Idi na drugi radni prostor |
| `Super + Shift + 2` | Premjesti prozor u fokusu na drugi radni prostor (`Super + Shift + 1` vraća ga natrag) |
| `Super + Shift + Alt + 2` | Premjesti prozor u fokusu na drugi radni prostor bez prebacivanja na njega |
| `Super + W` ili `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Delete` | Zatvori sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (odlično za YouTube!) |

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutno prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem ste.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem ste.
- `Super + Shift + Ctrl + Arrows` pomiče prozor na kojem ste na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` pomiče radni prostor na kojem ste na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan.

Monitor zadržava svoje radne prostore kad ga iskopčate: oni se pridružuju radnim prostorima drugog zaslona, numerirani iza onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

### Dwindle u odnosu na klizni raspored

Zadani raspored Omarchyja zove se dwindle. On drži sve prozore koje otvorite na jednom radnom prostoru vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

![Raspored dwindle s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali također možete odabrati pretvoriti radni prostor u klizni raspored, gdje su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

![Klizni raspored s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na klizni](images/navigation-scrolling-layout.webp)

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje klizni, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom.

Gornja traka označava radni prostor na kojem ste njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za klizni. Klik na tu oznaku također kruži kroz rasporede, kao i tipka za zaslon na prijenosnim računalima koja je imaju.

Odabir je po radnom prostoru i ostaje spremljen. Tako možete držati radni prostor 1 na dwindleu za pregledavanje, a radni prostor 2 na kliznom za kod, i vratit će se tako nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara kao plutajuća) ostaje plutajući kad se radni prostor vrati na popločavanje.

### Zadani raspored

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Odaberite ga pod _Izgled > Raspored radnog prostora_: Popločavanje, Plutajući ili Klizni. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda postavlja svaki radni prostor bez prozora na njega, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje.

![Plutajući radni prostor s preklapajućim prozorima, svaki s naslovnom trakom i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor da ga iznesete u prvi plan.
- Promijenite mu veličinu s bilo kojeg ruba ili kuta.
- Dvokliknite naslovnu traku da maksimizirate prozor uz zadržavanje gornje trake u vidokrugu, i ponovno da vratite njegovu staru veličinu.
- `Super + M` također minimizira prozor u fokusu. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da ga vratite.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na vlastiti okvir preskače naslovnu traku i umjesto nje koristi vlastito zaglavlje; `Super + Alt + F` maksimizira ga, a `Super + M` minimizira ga.

### Dock

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svih aplikacija. `Super + Alt + Space` i _Aplikacije_ u izborniku Omarchy također otvaraju tu mrežu. Dock ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dođe do njegova ruba. Prozor preko cijelog zaslona skriva ga u potpunosti.

![Dock prikazan preko dva popločana prozora, upravitelja datoteka i Neovim](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Učinite ovo | Da biste |
| --- | --- |
| Kliknite aplikaciju | Otvorili je ili iznijeli njezin prozor u prvi plan. Kliknite ponovno za kruženje kroz njezine prozore |
| Srednji klik na aplikaciju | Otvorili novi prozor |
| Desni klik na aplikaciju | Zadržali je u docku, izvadili je ili je zatvorili |
| Povucite ikonu duž docka | Pomaknuli je. Povlačenjem pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Premjestili dock onamo |
| Desni klik na gumb za aplikacije | Postavili _Položaj_, _Raspored_, _Vidljivost_ i _Pozadinu_ |
| Desni klik na aplikaciju na mreži ili pritisnite `Delete` | Deinstalirali je |

Nekoliko aplikacija na klik odgovara drukčije. Files vraća samo prozor s radnog prostora na kojem ste i inače otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor prvo vraća. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Izgled_ u izborniku Omarchy i naredbe u terminalu mijenjaju iste postavke:

| Postavka | Što radi | U izborniku Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Bira rub zaslona na kojem se dock nalazi | _Izgled > Dock > Položaj_ | `omarchy dock position left` |
| _Raspored_ | Postavlja [zadani raspored](#the-default-layout) | _Izgled > Raspored radnog prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidljivost_ | Drži dock uvijek uključenim, prva aplikacija ga skriva ili ga drži uvijek skrivenim | _Izgled > Dock > Vidljivost_ | `omarchy dock visibility always` |
| _Pozadina_ | Drži ikone uvijek _Glassy_ ili _Clear_ | _Izgled > Dock > Pozadina_ | `omarchy dock background glassy` |

Osim ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru i na staklenoj polici koja zamućuje što god je iza njih kad radni prostor dobije prozor.

Da isključite dock, koristite _Izgled > Dock > Vidljivost > Onemogući_ ili `omarchy dock visibility off`.

### Ikone na radnoj površini

Radna površina dolazi gola. _Izgled > Ikone na radnoj površini_ postavlja ikone duž njezine lijeve ili desne strane, za vaše računalo, osobnu mapu, dokumente, disk, mrežu, preglednik, terminal, postavke i smeće. Dvokliknite jednu da je otvorite.

Da imate samo neke od njih, navedite one koje želite, redom:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate koristeći `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati koristeći `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da izravno odete na grupirane prozore redom.

Prozor možete izvući iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Na kraju, prozore izvan grupe možete u nju premjestiti sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

![Monitor aktivnosti izdvojen i pluta iznad dva popločana prozora](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji preklapa radni prostor na kojem ste trenutno. Onome što je na njemu pristupate koristeći `Super + S`, a prozore ondje postavljate koristeći `Super + Alt + S`.

Dobro funkcionira za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutnog radnog prostora.

### Quake konzola

Na kraju, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem ste trenutno. Uključujete je i isključujete sa `Super + the key above Tab` (gravis na američkim rasporedima), a prozor ondje postavljate koristeći `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće vašeg zadanog [agent](32-ai.md) ili traži da odaberete jednoga ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča umjesto da se proteže preko zaslona. Stavite drugu aplikaciju na nju i vratit će se na punu širinu, pa dvije imaju mjesta sjediti jedna pokraj druge.

Da prozor premjestite sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine upravljane mišem!
