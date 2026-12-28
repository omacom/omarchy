# Prozori i radni prostori

Omarchy je desktop koji slaže prozore kao pločice: prozori se raspoređuju tako da ispune zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih desktopa) krećete se pomoću tipkovnice. Sve se u Omarchyju radi putem tipkovnice. _SVE!_

Kada se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dockom i možete kliknuti aplikaciju u docku ili logotip Omarchyja u gornjoj traci. Ali brzi je način pritisnuti `Super + Space` da biste otvorili izbornik Omarchy, a odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dockom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali izbornik Omarchy čak ni nije zamišljen kao glavni način upravljanja sustavom većinu vremena. Možete i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete čaroliju Hyprlandova slaganja prozora na djelu:

![Preglednik i terminal složeni jedan uz drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da biste ih složili jedan na drugi umjesto jedan uz drugoga:

![Preglednik složen na terminal](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da biste ih vratili u položaj jedan uz drugoga. Zatim, dok ste u pregledniku, pokušajte sa `Super + Shift + Arrow Right` da biste zamijenili prozore.

Sada pokušajte sa `Super + Shift + T` da biste pokrenuli Activity Monitor. On će se pojaviti kao plutajući prozor, s naslovnom trakom za koju ga možete povlačiti i gumbima za minimiziranje, maksimiziranje, slaganje kao pločicu i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga složiti kao pločicu pomoću njegova gumba za slaganje ili sa `Super + T` (i pritisnite to ponovno da bi opet postao plutajući, jer prozor složen kao pločica nema naslovnu traku). Sada pritisnite `Super + Shift + F` da biste otvorili upravitelj datoteka. Imat ćete uredan raspored s četiri prozora:

![Četiri prozora složena kao pločice: preglednik, terminal, monitor aktivnosti i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje

Ovo su prečaci koje ćete koristiti cijeli dan. Potpuni popis nalazi se u [tipkovničkim prečacima](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Arrow` | Pomaknite fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamijenite prozor s onim u tom smjeru |
| `Super + 2` | Idite na drugi radni prostor |
| `Super + Shift + 2` | Premjestite prozor u fokusu na drugi radni prostor (`Super + Shift + 1` vraća ga natrag) |
| `Super + Shift + Alt + 2` | Premjestite prozor u fokusu na drugi radni prostor bez prebacivanja na njega |
| `Super + W` or `Super + Q` | Zatvorite prozor |
| `Ctrl + Alt + Delete` | Zatvorite sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (dobro za YouTube!) |

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora svaki monitor ima vlastite radne prostore od 1 do 10, a gornja traka svakog monitora prikazuje njegove vlastite radne prostore i onaj koji trenutačno prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite.
- `Super + Shift + Ctrl + Arrows` pomiče prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` pomiče radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan.

Monitor čuva svoje radne prostore kada ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

### Raspored dwindle u odnosu na raspored s pomicanjem

Zadani raspored u Omarchyju zove se dwindle. On sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

![Raspored dwindle s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali možete odabrati i da radni prostor pretvorite u raspored s pomicanjem, u kojem su prozori poredani jedan uz drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, u kojem se prozori slobodno preklapaju i sami ih postavljate.

![Raspored s pomicanjem s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na pomicanje](images/navigation-scrolling-layout.webp)

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje raspored s pomicanjem, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom.

Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za pomicanje. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

Izbor vrijedi po radnom prostoru i ostaje spremljen. Tako radni prostor 1 možete držati na rasporedu dwindle za pregledavanje, a radni prostor 2 na rasporedu s pomicanjem za kod, i vratit će se takvi nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara kao plutajuća) ostaje plutajući kada se radni prostor vrati na slaganje kao pločice.

### Zadani raspored

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda vraća svaki radni prostor bez prozora na njega, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalni desktop: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, slaganje kao pločicu i zatvaranje.

![Plutajući radni prostor s prozorima koji se preklapaju, od kojih svaki ima naslovnu traku i gumbe za minimiziranje, maksimiziranje, slaganje kao pločicu i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor da biste ga iznijeli u prvi plan.
- Mijenjajte mu veličinu s bilo kojeg ruba ili kuta.
- Dvaput kliknite naslovnu traku da biste maksimizirali prozor i pritom zadržali gornju traku u vidokrugu, i ponovno da biste vratili njegovu staru veličinu.
- `Super + M` također minimizira prozor u fokusu. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da biste ga vratili.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku, jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na njegov vlastiti okvir preskače naslovnu traku i umjesto toga koristi vlastito zaglavlje; `Super + Alt + F` ga maksimizira, a `Super + M` ga minimizira.

### Dock

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svih aplikacija. `Super + Alt + Space` i _Apps_ u izborniku Omarchy također otvaraju tu mrežu. Dock ostaje vani dok je radni prostor prazan, a kada radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti.

![Dock prikazan preko dva prozora složena kao pločice, upravitelja datoteka i Neovim](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Učinite ovo | Da biste |
| --- | --- |
| Kliknite aplikaciju | Otvorili je ili iznijeli njezin prozor u prvi plan. Kliknite ponovno da biste kružili kroz njezine prozore |
| Kliknite aplikaciju srednjom tipkom miša | Otvorili novi prozor |
| Kliknite aplikaciju desnom tipkom miša | Zadržali je u docku, izvadili je iz njega ili je zatvorili |
| Povucite ikonu duž docka | Pomaknuli je. Povlačenje pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Premjestili dock onamo |
| Kliknite gumb za aplikacije desnom tipkom miša | Postavili _Position_, _Layout_, _Visibility_ i _Background_ |
| Kliknite aplikaciju desnom tipkom miša na mreži ili pritisnite `Delete` | Deinstalirali je |

Nekoliko aplikacija na klik odgovara drukčije. Files vraća samo prozor s radnog prostora na kojem se nalazite, a u suprotnom otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor vraća prvi. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Appearance_ u izborniku Omarchy i naredbe u terminalu mijenjaju iste postavke:

| Postavka | Što radi | U izborniku Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Position_ | Odabire rub zaslona na kojem se dock nalazi | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Postavlja [zadani raspored](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Drži dock uvijek uključenim, prva aplikacija ga skriva ili ga drži uvijek skrivenim | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Drži ikone uvijek _Glassy_ ili _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru, a na staklastoj polici koja zamućuje sve što je iza njih kada radni prostor dobije prozor.

Da biste isključili dock, upotrijebite _Appearance > Dock > Visibility > Disable_ ili `omarchy dock visibility off`. Tada izlazi samo dok je prozor minimiziran, kako biste taj prozor mogli vratiti, osim ako traka ima [popis prozora ili traku izbornika](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikone na desktopu

Desktop je gol kakav dolazi. _Appearance > Desktop Icons_ postavlja ikone duž njegove lijeve ili desne strane, za vaše računalo, osobnu mapu, dokumente, disk, mrežu, preglednik, terminal, postavke i smeće. Dvaput kliknite jednu da biste je otvorili.

Da biste imali samo neke od njih, navedite one koje želite, redom:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate pomoću `Super + G`. Kada ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da biste izravno otišli na grupirane prozore redom.

Prozor možete izbaciti iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Na kraju, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

![Monitor aktivnosti izdvojen i pluta iznad dva prozora složena kao pločice](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro funkcionira za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutačnog radnog prostora.

### Konzola Quake

Na kraju, tu je konzola Quake polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće terminal. Ako biste radije ondje imali svoj zadani [agent](32-ai.md), odaberite ga pod _Setup > Keyboard > Qconsole_. Računala instalirana prije nego što je ta postavka postojala ostaju na agentu dok je ne promijenite.

Dok konzola drži jedan prozor, spušta se kao centrirana ploča umjesto da se proteže preko zaslona. Postavite drugu aplikaciju na nju i vraća se na punu širinu, pa dvije imaju mjesta stajati jedna uz drugu.

Da biste premjestili prozor sa scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati svojim desktopom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom desktopu kojim se upravlja mišem!
