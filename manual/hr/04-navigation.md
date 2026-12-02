# Navigacija

Sve u Omarchyju događa se putem tipkovnice — _SVE!_ Kad se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` kako biste otkrili Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy Menu većinu vremena nije ni zamišljen kao glavni način upravljanja sustavom. Možemo još brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete čaroliju Hyprlandovog slaganja prozora na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` kako biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

 ![navigation-stacked](images/navigation-stacked.webp)

Pritisnite `Super + J` ponovno kako biste ih vratili u položaj jedan pokraj drugoga. Zatim pokušajte `Super + Shift + Arrow Right` dok ste u pregledniku kako biste zamijenili prozore.

Sada pokušajte `Super + Shift + T` kako biste pokrenuli Activity monitor. On će se pojaviti kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, slaganje i zatvaranje. Svaki plutajući prozor dobiva jedan, gdje god se nalazio. Možete ga posložiti pomoću njegovog gumba za slaganje ili `Super + T` (i pritisnite to ponovno kako bi opet postao plutajući, jer posloženi prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` kako biste otvorili upravitelj datoteka. Imat ćete uredan raspored u četiri dijela:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Pomičete se između prozora koji želite aktivirati sa `Super + Arrow`. Time ćete promijeniti fokus i pomaknuti pokazivač u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor na toj strani.

Ako pritisnete `Super + Shift + 2`, premjestit ćete trenutno fokusiranu aplikaciju na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutno fokusiranu aplikaciju na drugi radni prostor bez prebacivanja na njega).

S više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10. `Super + 2` ide na drugi radni prostor monitora na kojem ste, a gornja traka svakog monitora prikazuje njegove vlastite radne prostore i onaj koji prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem ste. `Super + Shift + Ctrl + Arrows` premješta prozor na kojem ste na monitor u tom smjeru, na radni prostor koji on prikazuje, a `Super + Shift + Alt + Arrows` premješta radni prostor na kojem ste na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan. Monitor čuva svoje radne prostore kad ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

Ako držite pritisnut `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Također možete ići na cijeli zaslon sa `Super + F` ili čak samo na punu širinu (zadržavajući gornju traku) sa `Super + Alt + F` ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram pomičnog rasporeda

Zadani raspored u Omarchyju zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali također možete odabrati pretvoriti radni prostor u pomični raspored u kojem su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

Pritiskom na `Super + L` jedan radni prostor postaje plutajući, ponovnim pritiskom postaje pomični, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara kao plutajuća — ostaje plutajući kad se radni prostor vrati na slaganje. Gornja traka označava radni prostor na kojem ste njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za pomični. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Izbor vrijedi po radnom prostoru i ostaje spremljen. Tako možete radni prostor 1 držati na dwindleu za pregledavanje, a radni prostor 2 na pomičnom za kôd, i vratit će se tako nakon ponovnog pokretanja.

Ako želite koristiti pomični raspored kao zadani, možete to postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a sami ih premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, slaganje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju kako biste ga vratili. Kliknite prozor kako biste ga doveli u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvaput kliknite naslovnu traku kako biste maksimizirali prozor i pritom zadržali gornju traku u vidokrugu, i ponovno kako biste vratili njegovu staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` ih maksimizira, a `Super + M` ih minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Apps_ u Omarchy Menuu. Desnom tipkom miša kliknite aplikaciju na mreži ili pritisnite `Delete` kako biste je deinstalirali. Kliknite aplikaciju kako biste je otvorili ili doveli njezin prozor u prvi plan; kliknite ponovno kako biste kružili kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem ste i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor vraća prvi. Klik srednjom tipkom otvara novi prozor. Povucite ikonu duž docka kako biste je premjestili; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Desnom tipkom miša kliknite kako biste zadržali aplikaciju u docku, izvadili je iz njega ili je zatvorili. Dock ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor na cijelom zaslonu skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona kako biste dock premjestili onamo. Desnom tipkom miša kliknite ga za _Position_, kako biste odabrali rub, _Layout_, kako biste postavili zadani raspored kao što to čini _Appearance > Workspace Layout_, i _Visibility_, kako bi dock uvijek bio uključen, kako bi ga prva aplikacija skrila ili kako bi uvijek bio skriven. `omarchy dock visibility always` postavlja to iz terminala. Ikone stoje gole na onome što se nalazi iza njih; _Backdrop_ u istom izborniku stavlja zamućenu policu ispod njih, kao što to čine _Appearance > Dock > Dock Backdrop_ i `omarchy dock backdrop on`. Položaj se također nalazi pod _Appearance > Dock > Dock Position_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku blijede su dok nisu pokrenute. Kako biste isključili dock, koristite _Appearance > Dock > Dock Visibility > Disable Dock_ ili `omarchy dock visibility off`.

Novi radni prostori i svi kojima niste dodijelili vlastiti raspored sa `Super + L` koriste zadani raspored. Promjena zadanog vraća na njega svaki radni prostor bez prozora, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` kako biste izravno otišli na grupirane prozore redoslijedom.

Prozor možete premjestiti iz grupiranja sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Konačno, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz dodijeljenog mu radnog prostora sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za reproduktore videozapisa i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban scratchpad radni prostor pune veličine koji prekriva koji god radni prostor trenutno koristite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore tamo postavljate pomoću `Super + Alt + S`.

Dobro funkcionira za kontrole ili terminal s kojima želite brzo raditi bez napuštanja trenutnog radnog prostora.

### Konzola Quake

Konačno, tu je Quake konzola upola visine koja se spušta preko kojeg god radnog prostora trenutno koristite. Uključujete je sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor tamo postavljate pomoću `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće vašeg zadanog agenta ili vas pita da ga odaberete ako ga još niste odabrali. Dok konzola sadrži jedan prozor, spušta se kao centrirana ploča, umjesto da se proteže preko zaslona. Stavite drugu aplikaciju na nju i vraća se na punu širinu, tako da dvije imaju mjesta stajati jedna pokraj druge.

Kako biste premjestili prozor sa scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete na ovakvo kretanje radnom površinom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom upravljanju radnom površinom mišem!
