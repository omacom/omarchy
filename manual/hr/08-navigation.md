# Prozori i radni prostori

Omarchy je radna površina s popločavanjem (tiling): prozori se sami raspoređuju tako da ispune zaslon umjesto da se preklapaju, a između njih i između radnih prostora (virtualnih radnih površina) krećete se s tipkovnice. Sve se u Omarchyju događa putem tipkovnice. _SVE!_

Kad se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dokom, a možete kliknuti aplikaciju u doku ili Omarchy logotip u gornjoj traci. Ali brzi je način pritisnuti `Super + Space` da biste otkrili Omarchy izbornik, a odavde možete učiniti gotovo sve.

![Prazan radni prostor s gornjom trakom iznad i dokom prikvačenih aplikacija ispod](images/navigation-dock.webp)

Ali Omarchy izbornik nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možete i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

![Preglednik i terminal popločani jedan pokraj drugoga](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

![Preglednik složen na terminal](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da biste ih vratili u položaj jedan pokraj drugoga. Zatim, dok ste u pregledniku, pokušajte `Super + Shift + Arrow Right` da biste zamijenili prozore.

Sada pokušajte `Super + Shift + T` da biste pokrenuli Activity Monitor. On će se pojaviti kao plutajući prozor, s naslovnom trakom za koju ga možete povlačiti i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločiti pomoću njegova gumba za popločavanje ili `Super + T` (i ponovno pritisnite to da bi opet postao plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` da biste otvorili upravitelj datoteka. Imat ćete uredan raspored s četiri prozora:

![Četiri popločana prozora: preglednik, terminal, Activity Monitor i upravitelj datoteka](images/navigation-fourway-tiling.webp)

### Kretanje uokolo

Ovo su prečaci koje ćete koristiti cijeli dan. Potpuni popis nalazi se u [prečacima](10-hotkeys.md), a `Super + K` prikazuje ga na zaslonu.

| Prečac | Funkcija |
| --- | --- |
| `Super + Arrow` | Pomaknite fokus na prozor u tom smjeru. Pokazivač se pomiče u njegovo središte, a na rubu zaslona fokus se nastavlja na monitor s te strane |
| `Super + Shift + Arrow` | Zamijenite prozor s onim u tom smjeru |
| `Super + 2` | Idite na drugi radni prostor |
| `Super + Shift + 2` | Premjestite fokusirani prozor na drugi radni prostor (`Super + Shift + 1` premješta ga natrag) |
| `Super + Shift + Alt + 2` | Premjestite fokusirani prozor na drugi radni prostor bez prebacivanja na njega |
| `Super + W` or `Super + Q` | Zatvorite prozor |
| `Ctrl + Alt + Delete` | Zatvorite sve prozore |
| `Super + F` | Cijeli zaslon |
| `Super + Alt + F` | Puna širina, uz zadržavanje gornje trake |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora (dobro za YouTube!) |

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

### Više od jednog monitora

S više od jednog monitora, svaki monitor ima vlastitih radnih prostora 1 do 10, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutačno prikazuje.

- `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite.
- `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite.
- `Super + Shift + Ctrl + Arrows` premješta prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje.
- `Super + Shift + Alt + Arrows` premješta radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan.

Monitor zadržava svoje radne prostore kad ga isključite: oni se pridružuju radnim prostorima drugog zaslona, numerirani iza onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

### Dwindle u odnosu na scrolling raspored

Omarchyjev zadani raspored zove se dwindle. On sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

![Dwindle raspored s tri prozora koji dijele jedan radni prostor](images/navigation-dwindle-layout.webp)

Ali možete odabrati i radni prostor pretvoriti u scrolling raspored, u kojem su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

![Scrolling raspored s dva prozora pune visine i obavijesti da je raspored radnog prostora postavljen na scrolling](images/navigation-scrolling-layout.webp)

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje scrolling, a trećim pritiskom vraća se na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom.

Gornja traka označuje radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za scrolling. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

Izbor vrijedi po radnom prostoru i ostaje spremljen. Tako radni prostor 1 možete držati na dwindle za pregledavanje, a radni prostor 2 na scrolling za kod, i vratit će se tako nakon ponovnog pokretanja.

Prozor koji ionako pluta (onaj koji ste izbacili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća) ostaje plutajući kad se radni prostor vrati na popločavanje.

### Zadani raspored

Novi radni prostori i svi kojima niste dodijelili vlastiti raspored sa `Super + L` koriste zadani raspored. Odaberite ga pod _Izgled > Raspored radnog prostora_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

Promjena zadanog rasporeda vraća na njega svaki radni prostor bez prozora, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dok i dalje se računa kao prozor na radnom prostoru koji je napustio.

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a sami ih premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje.

![Plutajući radni prostor s prozorima koji se preklapaju, od kojih svaki ima naslovnu traku i gumbe za minimiziranje, maksimiziranje, popločavanje i zatvaranje](images/navigation-floating-workspace.webp)

- Kliknite prozor da biste ga doveli u prvi plan.
- Mijenjajte mu veličinu s bilo kojeg ruba ili kuta.
- Dvokliknite naslovnu traku da biste maksimizirali prozor uz zadržavanje gornje trake u vidnom polju, i ponovno da biste mu vratili staru veličinu.
- `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u doku; kliknite njegovu aplikaciju da biste ga vratili.

Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku, jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na njegov vlastiti okvir preskače naslovnu traku i umjesto nje koristi vlastito zaglavlje; `Super + Alt + F` maksimizira ga, a `Super + M` minimizira ga.

### Dok

Svaki radni prostor ima dok, s vašim prikvačenim aplikacijama, svime što je pokrenuto i gumbom za aplikacije koji otvara mrežu svih aplikacija. `Super + Alt + Space` i _Aplikacije_ u Omarchy izborniku također otvaraju tu mrežu. Dok ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti.

![Dok prikazan preko dva popločana prozora, upravitelja datoteka i Neovim](images/navigation-dock-windows.webp)

![Mreža aplikacija s poljem za pretraživanje i ikonom za svaku instaliranu aplikaciju](images/navigation-apps-grid.webp)

| Učinite ovo | Za |
| --- | --- |
| Kliknite aplikaciju | Otvorite je ili dovedite njezin prozor u prvi plan. Kliknite ponovno da biste kružili kroz njezine prozore |
| Srednje kliknite aplikaciju | Otvorite novi prozor |
| Desno kliknite aplikaciju | Zadržite je u doku, izvadite je iz njega ili je zatvorite |
| Povucite ikonu duž doka | Premjestite je. Povlačenje pokrenute aplikacije među ostale zadržava je ondje |
| Povucite gumb za aplikacije prema drugom rubu zaslona | Premjestite dok onamo |
| Desno kliknite gumb za aplikacije | Postavite _Položaj_, _Raspored_, _Vidljivost_ i _Pozadinu_ |
| Desno kliknite aplikaciju na mreži ili pritisnite `Delete` | Deinstalirajte je |

Neke aplikacije na klik odgovaraju drugačije. Files samo vraća prozor s radnog prostora na kojem se nalazite i inače otvara novi. Terminal i Agent uvijek pokreću još jedan prozor, iako se minimizirani prozor prvo vraća. Aplikacije koje držite u doku izblijedjele su dok nisu pokrenute.

Izbornik gumba za aplikacije, _Izgled_ u Omarchy izborniku i naredbe u terminalu mijenjaju iste postavke:

| Postavka | Što radi | U Omarchy izborniku | Iz terminala |
| --- | --- | --- | --- |
| _Položaj_ | Odabire rub zaslona na kojem se dok nalazi | _Izgled > Dok > Položaj_ | `omarchy dock position left` |
| _Raspored_ | Postavlja [zadani raspored](#the-default-layout) | _Izgled > Raspored radnog prostora_ | `omarchy hyprland workspace layout default scrolling` |
| _Vidljivost_ | Drži dok uvijek uključenim, daje prvoj aplikaciji da ga sakrije ili ga drži uvijek skrivenim | _Izgled > Dok > Vidljivost_ | `omarchy dock visibility always` |
| _Pozadina_ | Drži ikone uvijek _Glassy_ ili _Clear_ | _Izgled > Dok > Pozadina_ | `omarchy dock background glassy` |

Ako ne postavite pozadinu, ikone stoje gole na praznom radnom prostoru, a na staklenoj polici koja zamućuje sve što je iza njih kad radni prostor dobije prozor.

Da biste isključili dok, upotrijebite _Izgled > Dok > Vidljivost > Onemogući_ ili `omarchy dock visibility off`.

### Ikone na radnoj površini

Radna površina dolazi gola. _Izgled > Ikone na radnoj površini_ postavlja ikone duž njezine lijeve ili desne strane, za vaše računalo, početnu mapu, dokumente, disk, mrežu, preglednik, terminal, postavke i smeće. Dvokliknite jednu da biste je otvorili.

Da biste imali samo neke od njih, imenujte one koje želite, redom:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupiranje prozora

Grupa je nekoliko prozora koji dijele jednu pločicu, poput kartica. Prozore grupirate pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da biste izravno išli na grupirane prozore redom.

Prozor možete izvaditi iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Naposljetku, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izbacivanje prozora

Prozor možete izbaciti iz njegove dodjele radnom prostoru sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

![Activity Monitor izbačen i pluta iznad dva popločana prozora](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Naposljetku, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće terminal. Ako biste radije ondje imali svoj zadani [agent](32-ai.md), odaberite ga pod _Postavljanje > Tipkovnica > Qconsole_. Strojevi instalirani prije nego što je ta postavka postojala ostaju na agentu dok je ne promijenite.

Dok konzola drži jedan prozor, spušta se kao središnja ploča umjesto da se proteže preko zaslona. Postavite na nju drugu aplikaciju i vraća se na punu širinu, tako da obje imaju mjesta sjediti jedna pokraj druge.

Da biste prozor premjestili sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti na to!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, bit će vam se teško vratiti na tradicionalno iskustvo radne površine vođeno mišem!
