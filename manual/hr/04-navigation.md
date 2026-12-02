# Navigacija

Sve u Omarchyju događa se putem tipkovnice — _SVE!_ Kad se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` da biste otkrili Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy izbornik većinu vremena nije ni zamišljen kao glavni način upravljanja sustavom. Možemo i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete čaroliju Hyprlandova slaganja prozora na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

 ![navigation-stacked](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da biste ih vratili u položaj jedan pokraj drugoga. Zatim u pregledniku pokušajte `Super + Shift + Arrow Right` da biste zamijenili prozore.

Sada pokušajte `Super + Shift + T` da biste pokrenuli Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, slaganje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god bio. Možete ga složiti pomoću njegova gumba za slaganje ili `Super + T` (i ponovno pritisnite to da bi opet postao plutajući, jer složeni prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` da biste otvorili upravitelj datoteka. Imat ćete uredan raspored na četiri dijela:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite aktivirati krećete se sa `Super + Arrow`. Time se prebacuje fokus i pokazivač pomiče u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, trenutačno fokusiranu aplikaciju premjestit ćete na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutačno fokusiranu aplikaciju na drugi radni prostor bez prebacivanja na njega).

S više monitora svaki monitor ima vlastite radne prostore od 1 do 10. `Super + 2` ide na drugi radni prostor monitora na kojem ste, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem ste. `Super + Shift + Ctrl + Arrows` premješta prozor na kojem ste na monitor u tom smjeru, na radni prostor koji on prikazuje, a `Super + Shift + Alt + Arrows` premješta radni prostor na kojem ste na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kad ga isključite: pridružuju se drugom zaslonu, numerirani iza onih koje on već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Također možete ići na cijeli zaslon sa `Super + F` ili čak samo na punu širinu (zadržavajući gornju traku) sa `Super + Alt + F` ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram scrolling raspored

Zadani raspored u Omarchyju zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali također možete odabrati radni prostor pretvoriti u scrolling raspored, gdje su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti floating, gdje se prozori slobodno preklapaju i sami ih postavljate.

Pritiskom na `Super + L` jedan radni prostor postaje floating, ponovnim pritiskom postaje scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara kao plutajuća — ostaje plutajući kad se radni prostor vrati na slaganje. Gornja traka označava radni prostor na kojem ste njegovim rasporedom: kvadratom za dwindle, trokutom za floating i krugom za scrolling. Klik na tu oznaku također kruži kroz rasporede, kao i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Odabir je po radnom prostoru i ostaje spremljen. Tako radni prostor 1 možete držati na dwindle za pregledavanje, a radni prostor 2 na scrolling za kod, i vratit će se takvi nakon ponovnog pokretanja.

Ako želite koristiti scrolling raspored kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a vi ih sami premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, slaganje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da biste ga vratili. Kliknite prozor da biste ga doveli u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvaput kliknite naslovnu traku da biste maksimizirali prozor uz zadržavanje gornje trake u vidokrugu, i ponovno da biste vratili njegovu staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` ih maksimizira, a `Super + M` ih minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Apps_ u Omarchy izborniku. Desnom tipkom miša kliknite aplikaciju na mreži ili pritisnite `Delete` da biste je deinstalirali. Kliknite aplikaciju da biste je otvorili ili da biste njezin prozor doveli u prvi plan; kliknite ponovno da biste kružili kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem ste i u suprotnom otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor vraća prvi. Srednji klik otvara novi prozor. Povucite ikonu duž docka da biste je premjestili; povlačenjem pokrenute aplikacije među ostale ona tamo ostaje. Desnom tipkom miša kliknite da biste aplikaciju zadržali u docku, izvadili je iz njega ili je zatvorili. Dock ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dosegne njegov rub. Prozor preko cijelog zaslona skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona da biste dock premjestili tamo. Desnom tipkom miša kliknite ga za _Position_, za odabir ruba, _Layout_, za postavljanje zadanog rasporeda kao što to čini _Appearance > Workspace Layout_, i _Visibility_, da biste dock držali uvijek uključenim, da ga prva aplikacija sakrije ili da uvijek bude skriven. `omarchy dock visibility always` postavlja to iz terminala. Ikone stoje na staklenoj polici koja zamućuje sve što je iza njih; _Background > Clear_ u istom izborniku ostavlja ih umjesto toga golima, kao što to čine _Appearance > Dock > Dock Background > Clear Dock_ i `omarchy dock background none`. Položaj je također pod _Appearance > Dock > Dock Position_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku izblijedjele su dok nisu pokrenute. Da biste isključili dock, upotrijebite _Appearance > Dock > Dock Visibility > Disable Dock_ ili `omarchy dock visibility off`.

Novi radni prostori i svi kojima niste dali vlastiti raspored sa `Super + L` koriste zadani raspored. Promjena zadanog rasporeda na njega vraća svaki radni prostor bez prozora, dok onaj s prozorima na njemu zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

### Grupiranje prozora

Prozore možete grupirati pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da biste izravno išli na grupirane prozore po redu.

Prozor možete izbaciti iz grupe sa `Super + Alt + G` ili raspustiti cijelu grupu ponovnim pritiskom na `Super + G`. Na kraju, prozore izvan grupe možete premjestiti u nju sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Sjajno za videoreproduktore i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji prekriva radni prostor na kojem ste trenutačno. Onome što je na njemu pristupate pomoću `Super + S`, a prozore tamo postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo raditi bez napuštanja trenutačnog radnog prostora.

### Quake konzola

Na kraju, postoji Quake konzola polovične visine koja se spušta preko radnog prostora na kojem ste trenutačno. Uključujte i isključujte je sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor tamo postavite pomoću `Super + Shift + the key above Tab`.

Prvi put kad se otvori, pokreće vašeg zadanog agenta ili vas pita da odaberete jednoga ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča umjesto da se proteže preko zaslona. Stavite drugu aplikaciju na nju i vraća se na punu širinu, tako da obje imaju mjesta stajati jedna pokraj druge.

Da biste prozor premjestili sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine vođene mišem!
