# Navigacija

Sve u Omarchyju događa se putem tipkovnice — _SVE!_ Kad se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` da otkrijete Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy menu nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možemo i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da ih složite jednu na drugu umjesto jednu pokraj druge:

 ![navigation-stacked](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da ih vratite u položaj jednu pokraj druge. Zatim, dok ste u pregledniku, isprobajte `Super + Shift + Arrow Right` da zamijenite prozore.

Sada isprobajte `Super + Shift + T` da pokrenete Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za koju ga možete povlačiti i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločiti pomoću njegova gumba za popločavanje ili sa `Super + T` (i ponovno pritisnite isto da opet postane plutajući, jer popločeni prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` da otvorite upravitelj datoteka. Imat ćete uredan raspored na četiri strane:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite aktivirati krećete se sa `Super + Arrow`. Time se mijenja fokus i pokazivač se pomiče u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, premjestit ćete trenutačno fokusiranu aplikaciju na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutačno fokusiranu aplikaciju na drugi radni prostor bez prelaska na njega).

Kad imate više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10. `Super + 2` odlazi na drugi radni prostor monitora na kojem se nalazite, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutačno prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite. `Super + Shift + Ctrl + Arrows` premješta prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje, a `Super + Shift + Alt + Arrows` premješta radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kad ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete promijeniti gdje se nalazi. Ako držite `Super` i upotrijebite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Možete ići i na cijeli zaslon sa `Super + F`, ili čak samo na punu širinu (zadržavajući gornju traku) sa `Super + Alt + F`, ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram rasporeda s pomicanjem

Omarchyjev zadani raspored zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali možete odabrati i pretvoriti radni prostor u raspored s pomicanjem, gdje su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

Pritisak na `Super + L` jedan radni prostor čini plutajućim, ponovni pritisak čini ga onim s pomicanjem, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih u suprotnom smjeru. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća — ostaje plutajući kad se radni prostor vrati na popločavanje. Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za onaj s pomicanjem. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Odabir je po radnom prostoru i ostaje zapamćen. Tako radni prostor 1 možete držati na dwindleu za pregledavanje, a radni prostor 2 na onom s pomicanjem za kod, i vratit će se tako nakon ponovnog pokretanja.

Ako želite koristiti raspored s pomicanjem kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a vi ih sami premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da ga vratite. Kliknite prozor da ga iznesete u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvaput kliknite naslovnu traku da maksimizirate prozor, a da gornja traka ostane vidljiva, i ponovno da mu vratite staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` maksimizira ih, a `Super + M` minimizira ih.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Aplikacije_ u Omarchy meniju. Desnom tipkom kliknite aplikaciju na mreži, ili pritisnite `Delete`, da je deinstalirate. Kliknite aplikaciju da je otvorite ili da njezin prozor iznesete u prvi plan; kliknite ponovno da kružite kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem se nalazite i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor prvo vraća. Srednji klik otvara novi prozor. Povucite ikonu duž docka da je premjestite; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Desnom tipkom kliknite da aplikaciju zadržite u docku, izvadite je iz njega ili je zatvorite. Dock ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona da dock premjestite onamo. Desnom tipkom kliknite ga za _Položaj_, da odaberete rub, _Raspored_, da postavite zadani raspored kao što to čini _Izgled > Raspored radnog prostora_, i _Vidljivost_, da dock uvijek bude uključen, da ga prva aplikacija sakrije ili da uvijek bude skriven. `omarchy dock visibility always` postavlja to iz terminala. Položaj je također pod _Izgled > Dock > Položaj docka_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute. Da dock zadržite samo za plutajuće radne prostore, upotrijebite _Izgled > Dock > Dock samo na plutajućim_ ili `omarchy dock tiling off`.

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Promjena zadanoga svaki radni prostor bez prozora vraća na njega, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Izgled > Raspored radnog prostora_: Popločani, Plutajući ili S pomicanjem. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da izravno odete na grupirane prozore po redu.

Prozor možete izbaciti iz grupiranja sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Naposljetku, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore onamo postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Naposljetku, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor onamo postavljate pomoću `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće vašeg zadanog agenta ili vas pita da ga odaberete ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao središnja ploča umjesto da se proteže preko zaslona. Stavite na nju drugu aplikaciju i vraća se na punu širinu, tako da obje imaju mjesta sjediti jedna pokraj druge.

Da prozor maknete sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine vođene mišem!
