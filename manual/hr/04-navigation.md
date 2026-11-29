# Navigacija

Sve u Omarchyju događa se putem tipkovnice — _SVE!_ Kada se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` kako biste otkrili Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy izbornik većinu vremena čak nije ni zamišljen kao glavni način upravljanja sustavom. Možemo i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete magiju Hyprlandovog popločavanja na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` kako biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

 ![navigation-stacked](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` kako biste ih vratili u položaj jedan pokraj drugoga. Zatim dok ste u pregledniku pokušajte pritisnuti `Super + Shift + Arrow Right` kako biste zamijenili prozore.

Sada pokušajte pritisnuti `Super + Shift + T` kako biste pokrenuli Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločati pomoću njegovog gumba za popločavanje ili sa `Super + T` (i pritisnite to ponovno kako bi opet postao plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` kako biste otvorili upravitelj datoteka. Imat ćete uredan četverostruki raspored:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite da bude aktivan krećete se sa `Super + Arrow`. Time se mijenja fokus i pokazivač se pomiče u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, premjestit ćete trenutačno fokusiranu aplikaciju na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutačno fokusiranu aplikaciju na drugi radni prostor bez prebacivanja na njega).

S više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10. `Super + 2` ide na drugi radni prostor monitora na kojem se nalazite, a gornja traka svakog monitora prikazuje njegove vlastite radne prostore i onaj koji trenutačno prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite. `Super + Shift + Ctrl + Arrows` pomiče prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje, a `Super + Shift + Alt + Arrows` pomiče radni prostor na kojem se nalazite na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kada ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Također možete ići na cijeli zaslon sa `Super + F` ili čak samo na punu širinu (zadržavajući gornju traku) sa `Super + Alt + F` ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram scrolling rasporeda

Zadani raspored u Omarchyju zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali također možete odabrati pretvoriti radni prostor u scrolling raspored, u kojem su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, u kojem se prozori slobodno preklapaju i sami ih postavljate.

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća — ostaje plutajući kada se radni prostor vrati na popločavanje. Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadratom za dwindle, trokutom za plutajući i krugom za scrolling. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Odabir vrijedi po radnom prostoru i ostaje. Tako možete radni prostor 1 držati na dwindleu za pregledavanje, a radni prostor 2 na scrollingu za kod, i vratit će se takvi nakon ponovnog pokretanja.

Ako želite koristiti scrolling raspored kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju kako biste ga vratili. Kliknite prozor kako biste ga doveli u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvaput kliknite naslovnu traku kako biste maksimizirali prozor uz zadržavanje gornje trake u vidokrugu, i ponovno kako biste mu vratili staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` ih maksimizira, a `Super + M` ih minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Apps_ u Omarchy izborniku. Desnom tipkom miša kliknite aplikaciju na mreži, ili pritisnite `Delete`, kako biste je deinstalirali. Kliknite aplikaciju kako biste je otvorili, ili kako biste njezin prozor doveli u prvi plan; kliknite ponovno kako biste kružili kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem se nalazite i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor najprije vraća. Srednji klik otvara novi prozor. Povucite ikonu duž docka kako biste je pomaknuli; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Desnom tipkom miša kliknite kako biste aplikaciju zadržali u docku, izvadili je ili je zatvorili. Dock ostaje vani dok je radni prostor prazan, a kada radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor na cijelom zaslonu skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona kako biste dock premjestili onamo. Desnom tipkom miša kliknite ga za _Position_, za odabir ruba, _Layout_, za postavljanje zadanog rasporeda kao što to čini _Appearance > Workspace Layout_, i _Visibility_, za to da dock uvijek bude uključen, da ga prva aplikacija sakrije ili da uvijek bude skriven. `omarchy dock visibility always` postavlja to iz terminala. Položaj je također pod _Appearance > Dock > Dock Position_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute. Za isključivanje docka koristite _Appearance > Dock > Dock Visibility > Disable Dock_ ili `omarchy dock visibility off`.

Novi radni prostori, i svi kojima niste dali vlastiti raspored sa `Super + L`, koriste zadani raspored. Promjena zadanog rasporeda vraća svaki radni prostor bez prozora na njega, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja to iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kada ste jednom u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` za izravan odlazak na grupirane prozore po redu.

Prozor možete izbaciti iz grupiranja sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. I na kraju, prozore izvan grupe možete u nju premjestiti sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnog prostora sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo komunicirati bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Konačno, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Kada se prvi put otvori, pokreće vašeg zadanog agenta, ili traži da odaberete jednoga ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča, umjesto da se proteže preko zaslona. Postavite drugu aplikaciju na nju i vraća se na punu širinu, tako da dvije imaju mjesta sjediti jedna pokraj druge.

Za premještanje prozora sa scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kada se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine upravljanom mišem!
