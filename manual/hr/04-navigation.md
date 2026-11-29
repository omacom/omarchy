# Navigacija

Sve u Omarchyju događa se putem tipkovnice — _SVE!_ Kada se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` da biste otkrili Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy izbornik većinu vremena nije ni zamišljen kao glavni način upravljanja sustavom. Možemo biti i brži od toga! Sve najvažnije aplikacije izravno su povezane s pojedinačnim tipkovničkim prečacima. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da biste ih složili jedan na drugi umjesto jedan pored drugoga:

 ![navigation-stacked](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da biste ih vratili u položaj jedan pored drugoga. Zatim pokušajte `Super + Shift + Arrow Right` dok ste u pregledniku da biste zamijenili prozore.

Sada pokušajte `Super + Shift + T` da biste pokrenuli Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga popločiti pomoću `Super + T` (i ponovno pritisnuti isto da bi opet postao plutajući). Sada pritisnite `Super + Shift + F` da biste otvorili upravitelj datoteka. Imat ćete uredan raspored s četiri prozora:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite aktivirati krećete se pomoću `Super + Arrow`. Time se mijenja fokus i pokazivač se pomiče u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, premjestit ćete trenutačno fokusiranu aplikaciju na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutačno fokusiranu aplikaciju na drugi radni prostor bez prebacivanja na njega).

S više od jednog monitora, svaki monitor ima svoje radne prostore od 1 do 10. `Super + 2` vodi na drugi radni prostor monitora na kojem se nalazite, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji trenutačno prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite. `Super + Shift + Ctrl + Arrows` pomiče prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji on prikazuje, a `Super + Shift + Alt + Arrows` pomiče radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kada ga isključite: oni se pridružuju radnim prostorima drugog zaslona, numerirani iza onih koje on već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Možete ići i na cijeli zaslon sa `Super + F` ili čak samo na punu širinu (uz zadržavanje gornje trake) sa `Super + Alt + F` ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram scrolling rasporeda

Omarchyjev zadani raspored zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih za to mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali možete odabrati i pretvoriti radni prostor u scrolling raspored, gdje su prozori poredani jedan pored drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

Pritisak na `Super + L` jedan radni prostor čini plutajućim, ponovni pritisak čini ga scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća — ostaje plutajući kada se radni prostor vrati na popločavanje. Gornja traka označava radni prostor na kojem se nalazite njegovim rasporedom: kvadratom za dwindle, trokutom za plutajući i krugom za scrolling. Klik na tu oznaku također kruži kroz rasporede, a to čini i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbor je po radnom prostoru i ostaje zapamćen. Tako radni prostor 1 možete držati na dwindle za pregledavanje, a radni prostor 2 na scrolling za kod, i vratit će se takvi i nakon ponovnog pokretanja.

Ako želite koristiti scrolling raspored kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi poput tradicionalne radne površine: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da biste ga vratili. Kliknite prozor da biste ga iznijeli u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvokliknite naslovnu traku da biste maksimizirali prozor uz zadržavanje gornje trake u vidnom polju, i ponovno da biste vratili njegovu staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` ih maksimizira, a `Super + M` ih minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Apps_ u Omarchy izborniku. Desnom tipkom miša kliknite aplikaciju na mreži, ili pritisnite `Delete`, da biste je deinstalirali. Kliknite aplikaciju da biste je otvorili, ili da biste iznijeli njezin prozor u prvi plan; kliknite ponovno da biste kružili kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem se nalazite i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor vraća prvi. Srednji klik otvara novi prozor. Povucite ikonu duž docka da biste je premjestili; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Desnom tipkom miša kliknite da biste aplikaciju zadržali u docku, izvadili je iz njega ili je zatvorili. Dock ostaje vani dok je radni prostor prazan, a kada radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona da biste dock premjestili onamo. Desnom tipkom miša kliknite ga za _Position_, za odabir ruba, _Layout_, za postavljanje zadanog rasporeda kao što to čini _Appearance > Workspace Layout_, i _Visibility_, da biste dock držali uvijek uključenim, da ga prva aplikacija sakrije ili da ga držite uvijek skrivenim. `omarchy dock visibility always` to postavlja iz terminala. Položaj je također pod _Appearance > Dock > Dock Position_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute. Da biste dock zadržali samo za plutajuće radne prostore, koristite _Appearance > Dock > Dock Only on Floating_ ili `omarchy dock tiling off`.

Novi radni prostori, i svi kojima niste dali vlastiti raspored sa `Super + L`, koriste zadani raspored. Promjena zadanog rasporeda vraća svaki radni prostor bez prozora na njega, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kada ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da biste izravno otišli na grupirane prozore redom.

Prozor možete premjestiti iz grupiranja sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Konačno, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore onamo postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo stupiti u interakciju bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Konačno, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Uključujete je i isključujete sa `Super + the key above Tab` (grave na US rasporedima), a prozor onamo postavljate pomoću `Super + Shift + the key above Tab`.

Kada se prvi put otvori, pokreće vašeg zadanog agenta ili vas pita da odaberete jednoga ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča, umjesto da se proteže preko zaslona. Stavite drugu aplikaciju na nju i vraća se na punu širinu, tako da dvije imaju mjesta sjediti jedna pored druge.

Da biste prozor premjestili sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kada se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine kojom upravlja miš!
