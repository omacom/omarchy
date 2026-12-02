# Navigacija

U Omarchyju se sve događa putem tipkovnice — _SVE!_ Kad se sustav prvi put pokrene, doslovno ne možete učiniti ništa samo mišem. Ali možete pritisnuti `Super + Space` da biste otvorili Omarchy Menu i odavde možete učiniti gotovo sve.

Ali Omarchy menu čak nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možemo i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte učiniti jedno pa drugo i vidjet ćete čaroliju Hyprlandova slaganja prozora na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da biste ih složili jedan na drugi umjesto jedan pokraj drugoga:

 ![navigation-stacked](images/navigation-stacked.webp)

Ponovno pritisnite `Super + J` da biste ih vratili u položaj jedan pokraj drugoga. Zatim, dok ste u pregledniku, pokušajte sa `Super + Shift + Arrow Right` da biste zamijenili prozore.

Sada pokušajte sa `Super + Shift + T` da biste pokrenuli Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za koju ga možete povlačiti i gumbima za minimiziranje, maksimiziranje, slaganje u pločice i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god se nalazio. Možete ga složiti u pločice pomoću njegova gumba za slaganje ili sa `Super + T` (i ponovno pritisnite to isto da bi opet postao plutajući, jer prozor složen u pločice nema naslovnu traku). Sada pritisnite `Super + Shift + F` da biste otvorili upravitelj datoteka. Dobit ćete uredan raspored na četiri strane:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite aktivirati krećete se sa `Super + Arrow`. Time se mijenja fokus i pokazivač se pomiče u središte nove aplikacije. Na rubu zaslona nastavlja se na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, trenutačno fokusiranu aplikaciju premjestit ćete na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutačno fokusiranu aplikaciju na drugi radni prostor, a da se na njega ne prebacite).

Kad imate više od jednog monitora, svaki monitor ima vlastite radne prostore od 1 do 10. `Super + 2` odlazi na drugi radni prostor monitora na kojem se nalazite, a gornja traka svakog monitora prikazuje njegove vlastite radne prostore i onaj koji trenutačno prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem se nalazite. `Super + Shift + Ctrl + Arrows` premješta prozor na kojem se nalazite na monitor u tom smjeru, na radni prostor koji taj monitor prikazuje, a `Super + Shift + Alt + Arrows` premješta radni prostor na kojem se nalazite na monitor u tom smjeru, gdje preuzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kad ga isključite: pridružuju se radnim prostorima drugog zaslona, numerirani nakon onih koje taj zaslon već ima, i vraćaju se pod svoje stare brojeve kad se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Možete i prijeći na cijeli zaslon sa `Super + F`, pa čak i samo na punu širinu (uz zadržavanje gornje trake) sa `Super + Alt + F` ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram scrolling rasporeda

Omarchyjev zadani raspored zove se dwindle. Svi prozori koje otvorite na jednom radnom prostoru stalno ostaju vidljivi, čak i ako ih za to mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali možete odabrati i radni prostor pretvoriti u scrolling raspored, u kojem su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, u kojem se prozori slobodno preklapaju i sami ih postavljate.

Pritisak na `Super + L` jedan radni prostor pretvara u plutajući, ponovni pritisak pretvara ga u scrolling, a treći pritisak vraća ga na dwindle. `Super + Alt + L` prolazi kroz njih obrnutim redoslijedom. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća — ostaje plutajući kad se radni prostor vrati na slaganje u pločice. Gornja traka radni prostor na kojem se nalazite označava njegovim rasporedom: kvadratom za dwindle, trokutom za plutajući i krugom za scrolling. Klik na tu oznaku također kruži kroz rasporede, a isto čini i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Odabir vrijedi po radnom prostoru i ostaje zapamćen. Tako radni prostor 1 možete držati na dwindleu za pregledavanje, a radni prostor 2 na scrollingu za kod, i vratit će se takvi i nakon ponovnog pokretanja.

Ako scrolling raspored želite koristiti kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi poput tradicionalne radne površine: prozori se preklapaju, a vi ih sami premještate i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, slaganje u pločice i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da biste ga vratili. Kliknite prozor da biste ga iznijeli u prvi plan. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvokliknite naslovnu traku da biste maksimizirali prozor uz zadržavanje gornje trake u vidokrugu, i ponovno da biste vratili njegovu staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu, Disks i Document Viewer preskaču naslovnu traku i umjesto nje koriste vlastito zaglavlje; `Super + Alt + F` ih maksimizira, a `Super + M` ih minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što je pokrenuto i mrežom svih aplikacija iza gumba za aplikacije, koji otvaraju i `Super + Alt + Space` i _Apps_ u Omarchy menuu. Desnom tipkom kliknite aplikaciju na mreži, ili pritisnite `Delete`, da biste je deinstalirali. Kliknite aplikaciju da biste je otvorili ili da biste njezin prozor iznijeli u prvi plan; kliknite ponovno da biste kružili kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem se nalazite i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor vraća prvi. Srednji klik otvara novi prozor. Povucite ikonu duž docka da biste je premjestili; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Kliknite desnom tipkom da biste aplikaciju zadržali u docku, izvadili je iz njega ili je zatvorili. Dock ostaje vani dok je radni prostor prazan, a kad radni prostor dobije prozor, skriva se dok pokazivač ne dođe do njegova ruba. Prozor na cijelom zaslonu skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona da biste dock premjestili onamo. Kliknite ga desnom tipkom za _Position_, da biste odabrali rub, _Layout_, da biste postavili zadani raspored kao što to čini _Appearance > Workspace Layout_, i _Visibility_, da biste dock držali uvijek uključenim, da ga prva aplikacija skriva ili da ga držite uvijek skrivenim. `omarchy dock visibility always` postavlja to iz terminala. Ikone stoje gole na praznom radnom prostoru, a na staklenoj polici koja zamućuje sve iza njih kad radni prostor ima prozor; _Background_ u istom izborniku umjesto toga ih uvijek drži _Glassy_ ili _Clear_, kao što to čine _Appearance > Dock > Dock Background_ i `omarchy dock background glassy`. Položaj se također nalazi pod _Appearance > Dock > Dock Position_, a `omarchy dock position left` postavlja ga iz terminala. Aplikacije koje držite u docku izblijeđene su dok nisu pokrenute. Da biste isključili dock, koristite _Appearance > Dock > Dock Visibility > Disable Dock_ ili `omarchy dock visibility off`.

Novi radni prostori, i svi kojima niste dali vlastiti raspored sa `Super + L`, koriste zadani raspored. Promjena zadanog rasporeda vraća na njega svaki radni prostor bez prozora, dok onaj s prozorima zadržava raspored koji ima. Prozor minimiziran u dock i dalje se broji kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Appearance > Workspace Layout_: Tiling, Floating ili Scrolling. `omarchy hyprland workspace layout default scrolling` postavlja ga iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kad ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između tih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da biste izravno otišli na grupirane prozore po redu.

Prozor možete izbaciti iz grupe sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Konačno, prozore izvan grupe možete u nju premjestiti sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. Time ćete ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za videoreproduktore i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad radni prostor

Postoji poseban scratchpad radni prostor pune veličine koji prekriva radni prostor na kojem se trenutačno nalazite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore ondje postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo raditi, a da ne napustite trenutačni radni prostor.

### Quake console

Konačno, tu je Quake console polovične visine koja se spušta preko radnog prostora na kojem se trenutačno nalazite. Prebacujete je sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor ondje postavljate pomoću `Super + Shift + the key above Tab`.

Kad se prvi put otvori, pokreće vašeg zadanog agenta ili vas pita da ga odaberete ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča umjesto da se proteže preko zaslona. Stavite na nju drugu aplikaciju i vraća se na punu širinu, tako da dvije imaju mjesta sjediti jedna pokraj druge.

Da biste prozor maknuli sa scratchpada ili s konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako kretati radnom površinom, ali kad se naviknete, teško ćete se vratiti tradicionalnom iskustvu radne površine upravljane mišem!
