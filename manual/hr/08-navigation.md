# Prozori i radni prostori

Omarchy je popločana radna površina: prozori se sami raspoređuju kako bi ispunili zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih radnih površina) krećete se pomoću tipkovnice. Sve se u Omarchyju događa putem tipkovnice. _SVE!_

Najbrže ćete to naučiti ako pustite da vam Omi pokaže: odaberite _Learn > Tour with Omi_ u izborniku Omarchy ili kliknite obavijest koju dobivate pri novoj instalaciji. Ona otvori nekoliko aplikacija, premješta ih uokolo, a zatim vas pusti da sami isprobate tipkovničke prečace. Traje nekoliko minuta, uključi vam zvuk ako je utišan i završava s `Super + D`.

Kada se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dokom, a možete kliknuti aplikaciju u doku ili logotip Omarchy u gornjoj traci. Ali brzi je način pritisnuti `Super + Space` kako biste otkrili izbornik Omarchy, a odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dokom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali izbornik Omarchy nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možete biti brži od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete s `Super + Return`, a preglednik s `Super + Shift + Return`. Pokušajte učiniti jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

![Preglednik i terminal popločani jedan pokraj drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` kako biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

![Preglednik složen na vrhu terminala](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` kako biste ih vratili u položaj jedan pokraj drugoga. Zatim pokušajte `Super + Shift + Arrow Right` dok ste u pregledniku kako biste zamijenili prozore.

Sada pokušajte `Super + Shift + T` kako biste pokrenuli Activity Monitor. On će se pojaviti kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločati pomoću njegova gumba za popločavanje ili `Super + T` (i pritisnite to ponovno kako bi opet postao plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` kako biste otvorili upravitelj datoteka. Imat ćete uredan raspored s četiri prozora:

![Četiri popločana prozora: preglednik, terminal, monitor aktivnosti i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje

Ovo su tipkovnički prečaci koje ćete koristiti cijeli dan. Potpuni popis nalazi se u [tipkovničkim prečacima](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Arrow` | Pomaknite fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamijenite prozor s onim u tom smjeru |
| `Super + 2` | Idite na drugi radni prostor |
| `Super + Shift + 2` | Premjestite fokusirani prozor na drugi radni prostor (`Super + Shift + 1` premješta ga natrag) |
| `Super + Shift + Alt + 2` | Premjestite fokusirani prozor na drugi radni prostor bez prebacivanja na njega |
| `Super + W` ili `Super + Q` | Zatvorite prozor |
| `Ctrl + Alt + Delete` | Zatvorite sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (dobro za YouTube!) |

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i upotrijebite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutačno prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite.
- `Super + Shift + Ctrl + Arrows` premješta prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` premješta radni prostor na kojem se nalazite na monitor u tom smjeru, gdje on uzima isti broj ako je slobodan.

Monitor zadržava svoje radne prostore kada ga isključite: oni se pridružuju drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

### Dwindle naspram rasporeda scrolling

Zadani raspored Omarchyja zove se dwindle. On sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

![Raspored dwindle s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali također možete odabrati pretvoriti radni prostor u raspored scrolling, gdje su prozori poredani jedan pokraj drugoga, iza vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

![Raspored scrolling s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na scrolling](images/navigation-scrolling-layout.webp)

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih u suprotnom smjeru.

Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za scrolling. Klik na tu oznaku također kruži kroz raspored, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

Izbor vrijedi po radnom prostoru i ostaje. Tako radni prostor 1 možete držati na dwindle za pregledavanje, a radni prostor 2 na scrolling za kod, i vratit će se tako nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izdvojili s `Super + T` ili aplikacija koja se uvijek otvara plutajuća) ostaje plutajući kada se radni prostor vrati na popločavanje.

### Zadani raspored

Novi radni prostori i svi kojima niste dali vlastiti raspored s `Super + L` koriste zadani raspored. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda vraća svaki radni prostor bez prozora na njega, dok onaj s prozorima na sebi zadržava raspored koji ima. Prozor minimiziran na dok i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi poput tradicionalne radne površine: prozori se preklapaju, a vi ih sami premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje.

![Plutajući radni prostor s prozorima koji se preklapaju, svaki s naslovnom trakom i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor kako biste ga doveli u prvi plan.
- Promijenite mu veličinu s bilo kojeg ruba ili kuta.
- Dvaput kliknite naslovnu traku kako biste maksimizirali prozor i pritom zadržali gornju traku u vidokrugu, i ponovno kako biste vratili njegovu staru veličinu.
- `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u doku; kliknite njegovu aplikaciju kako biste ga vratili.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku, jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na vlastiti okvir preskače naslovnu traku i umjesto toga koristi vlastito zaglavlje; `Super + Alt + F` ga maksimizira, a `Super + M` ga minimizira.

### Dok

Svaki radni prostor ima dok, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svih aplikacija. `Super + Alt + Space` i _Apps_ u izborniku Omarchy također otvaraju tu mrežu. Dok ostaje vani dok je radni prostor prazan, a kada radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti.

![Dok prikazan preko dva popločana prozora, upravitelja datoteka i Neovima](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Učinite ovo | Kako biste |
| --- | --- |
| Kliknite aplikaciju | Otvorite je ili dovedite njezin prozor u prvi plan. Kliknite ponovno kako biste kružili kroz njezine prozore |
| Kliknite aplikaciju srednjom tipkom | Otvorite novi prozor |
| Kliknite aplikaciju desnom tipkom | Zadržite je u doku, izvadite je ili je zatvorite |
| Povucite ikonu duž doka | Premjestite je. Povlačenje pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Premjestite dok onamo |
| Kliknite desnom tipkom gumb za aplikacije | Postavite _Position_, _Layout_, _Visibility_ i _Background_ |
| Kliknite desnom tipkom aplikaciju na mreži ili pritisnite `Delete` | Deinstalirajte je |

Nekoliko aplikacija na klik odgovara drukčije. Files samo vraća prozor s radnog prostora na kojem se nalazite i inače otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor prvo vraća. Aplikacije koje držite u doku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Appearance_ u izborniku Omarchy i naredbe u terminalu mijenjaju iste postavke:

| Postavka | Što radi | U izborniku Omarchy | Iz terminala |
| --- | --- | --- | --- |
| _Position_ | Odabire rub zaslona na kojem se dok nalazi | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Postavlja [zadani raspored](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Drži dok uvijek uključenim, prva aplikacija ga skriva ili ga drži uvijek skrivenim | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Ikone uvijek drži _Glassy_ ili _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru, a na staklastoj polici koja zamućuje sve što je iza njih kada radni prostor dobije prozor.

Kako biste isključili dok, upotrijebite _Appearance > Dock > Visibility > Disable_ ili `omarchy dock visibility off`. Tada izlazi samo dok je prozor minimiziran, kako biste taj prozor mogli vratiti, osim ako traka ima [popis prozora ili traku izbornika](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikone na radnoj površini

Radna površina dolazi gola. _Appearance > Desktop Icons_ postavlja ikone duž lijeve ili desne strane radne površine, za vaše računalo, početnu mapu, dokumente, disk, mrežu, preglednik, terminal, postavke i smeće. Dvaput kliknite jednu kako biste je otvorili.

Kako biste imali samo neke od njih, navedite one koje želite, redom:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate pomoću `Super + G`. Kada ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` kako biste izravno otišli na grupirane prozore redom.

Prozor možete premjestiti iz grupiranja s `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Konačno, prozore izvan grupe možete premjestiti u nju s `Super + Alt + Arrows`.

### Iskakanje prozora

Prozor možete iskočiti iz njegove dodjele radnom prostoru s `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

![Monitor aktivnosti iskočen i pluta iznad dva popločana prozora](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo komunicirati bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Konačno, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete s `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Prvi put kada se otvori, pokreće terminal. Ako biste radije ondje imali svog zadanog [agenta](32-ai.md), odaberite ga pod _Setup > Keyboard > Qconsole_. Računala instalirana prije nego što je ova postavka postojala ostaju na agentu dok je ne promijenite.

Dok konzola drži jedan prozor, spušta se kao središnja ploča umjesto da obuhvaća zaslon. Stavite drugu aplikaciju na nju i vraća se na punu širinu, tako da dvije imaju mjesta sjediti jedna pokraj druge.

Kako biste premjestili prozor s scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor s nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kada se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine vođenom mišem!
