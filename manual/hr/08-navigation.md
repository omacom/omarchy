# Prozori i radni prostori

Omarchy je popločana radna površina: prozori se sami slažu tako da ispune zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih radnih površina) krećete se s tipkovnice. Sve u Omarchyju događa se putem tipkovnice. _SVE!_

Kada se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dokom te možete kliknuti aplikaciju u doku ili logotip Omarchyja u gornjoj traci. No brzi je način pritisnuti `Super + Space` kako biste otvorili izbornik Omarchyja, a odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dokom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali izbornik Omarchyja većinu vremena nije ni zamišljen kao glavni način upravljanja sustavom. Možete biti i brži od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte napraviti jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

![Preglednik i terminal popločani jedan pokraj drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` kako biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

![Preglednik složen na terminal](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` kako biste ih vratili u položaje jedan pokraj drugoga. Zatim, dok ste u pregledniku, isprobajte `Super + Shift + Arrow Right` kako biste zamijenili prozore.

Sada isprobajte `Super + Shift + T` kako biste pokrenuli Activity Monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za koju ga možete povlačiti i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločati pomoću njegova gumba za popločavanje ili sa `Super + T` (i ponovno pritisnite to kako bi opet postao plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` kako biste otvorili upravitelj datoteka. Imat ćete uredan raspored od četiri prozora:

![Četiri popločana prozora: preglednik, terminal, monitor aktivnosti i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje

Ovo su prečaci koje ćete koristiti cijeli dan. Potpuni popis nalazi se u [prečaci](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Pomiče fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamjenjuje prozor s onim u tom smjeru |
| `Super + 2` | Ide na drugi radni prostor |
| `Super + Shift + 2` | Pomiče fokusirani prozor na drugi radni prostor (`Super + Shift + 1` vraća ga natrag) |
| `Super + Shift + Alt + 2` | Pomiče fokusirani prozor na drugi radni prostor bez prebacivanja na njega |
| `Super + W` or `Super + Q` | Zatvara prozor |
| `Ctrl + Alt + Delete` | Zatvara sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (dobro za YouTube!) |

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora svaki monitor ima vlastite radne prostore od 1 do 10, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutačno prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite.
- `Super + Shift + Ctrl + Arrows` pomiče prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` pomiče radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan.

Monitor zadržava svoje radne prostore kada ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

### Dwindle u odnosu na scrolling raspored

Zadani raspored Omarchyja zove se dwindle. Svi prozori koje otvorite na jednom radnom prostoru cijelo su vrijeme vidljivi, čak i ako ih mora smanjiti.

![Dwindle raspored s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali radni prostor možete pretvoriti i u scrolling raspored, gdje su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

![Scrolling raspored s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na scrolling](images/navigation-scrolling-layout.webp)

Pritisak na `Super + L` pretvara jedan radni prostor u plutajući, ponovni pritisak pretvara ga u scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom.

Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za scrolling. Klik na tu oznaku također kruži kroz rasporede, a to čini i tipka za prikaz na prijenosnim računalima koja je imaju.

Izbor vrijedi po radnom prostoru i ostaje spremljen. Tako radni prostor 1 možete držati na dwindleu za pregledavanje, a radni prostor 2 na scrollingu za kod, i vratit će se tako nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izbacili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća) ostaje plutajući kada se radni prostor vrati na popločavanje.

### Zadani raspored

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda ponovno postavlja na njega svaki radni prostor bez prozora, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dok i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi poput tradicionalne radne površine: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje.

![Plutajući radni prostor s prozorima koji se preklapaju, svaki s naslovnom trakom i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor kako biste ga iznijeli u prvi plan.
- Mijenjajte mu veličinu s bilo kojeg ruba ili kuta.
- Dvokliknite naslovnu traku kako biste maksimizirali prozor uz zadržavanje gornje trake u vidnom polju, i ponovno kako biste mu vratili staru veličinu.
- `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u doku; kliknite njegovu aplikaciju kako biste ga vratili.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku, jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na vlastiti okvir preskače naslovnu traku i umjesto toga koristi vlastito zaglavlje; `Super + Alt + F` maksimizira ga, a `Super + M` minimizira ga.

### Dok

Svaki radni prostor ima dok, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svih aplikacija. `Super + Alt + Space` i _Apps_ u izborniku Omarchyja također otvaraju tu mrežu. Dok ostaje vani dok je radni prostor prazan, a kada radni prostor dobije prozor, skriva se dok pokazivač ne dođe do njegova ruba. Prozor na cijelom zaslonu skriva ga u potpunosti.

![Dok prikazan preko dva popločana prozora, upravitelja datoteka i Neovima](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Kliknite aplikaciju | Otvorite je ili iznesite njezin prozor u prvi plan. Kliknite ponovno za kruženje kroz njezine prozore |
| Srednji klik na aplikaciju | Otvorite novi prozor |
| Desni klik na aplikaciju | Zadržite je u doku, izvadite je iz njega ili je zatvorite |
| Povucite ikonu duž doka | Pomaknite je. Povlačenje pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Pomaknite dok onamo |
| Desni klik na gumb za aplikacije | Postavite _Position_, _Layout_, _Visibility_ i _Background_ |
| Desni klik na aplikaciju na mreži ili pritisnite `Delete` | Deinstalirajte je |

Nekoliko aplikacija na klik odgovara drukčije. Files vraća samo prozor s radnog prostora na kojem se nalazite, a u suprotnom otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor prvo vraća. Aplikacije koje držite u doku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Appearance_ u izborniku Omarchyja i naredbe u terminalu mijenjaju iste postavke:

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | Odabire rub zaslona na kojem se dok nalazi | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Postavlja [zadani raspored](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Drži dok uvijek uključenim, prva aplikacija ga skriva ili ga drži uvijek skrivenim | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Drži ikone _Glassy_ ili _Clear_ uvijek | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru, a na staklastoj polici koja zamućuje sve što je iza njih kada radni prostor dobije prozor.

Kako biste isključili dok, upotrijebite _Appearance > Dock > Dock Visibility > Disable Dock_ ili `omarchy dock visibility off`.

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate pomoću `Super + G`. Kada ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` kako biste izravno otišli na grupirane prozore redom.

Prozor možete izvući iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Konačno, prozore izvan grupe možete u nju ubaciti sa `Super + Alt + Arrows`.

### Izbacivanje prozora

Prozor možete izbaciti iz njegove dodjele radnom prostoru sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Izvrsno za reproduktore videozapisa i slično.

![Monitor aktivnosti izbačen i pluta iznad dva popločana prozora](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo komunicirati bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Konačno, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete i isključujete je sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Kada se prvi put otvori, pokreće vaš zadani [agent](32-ai.md) ili traži da odaberete jednoga ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča umjesto da se proteže preko zaslona. Stavite na nju drugu aplikaciju i vraća se na punu širinu, tako da obje imaju mjesta sjediti jedna pokraj druge.

Kako biste prozor maknuli sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečime poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete na ovakvo kretanje radnom površinom, ali kada se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine kojom upravlja miš!
