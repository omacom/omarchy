# Navigacija

Sve se u Omarchyju radi tipkovnicom — _SVE!_ Kada se sustav prvi put pokrene, dobivate prazan radni prostor s gornjom trakom i dockom, a možete kliknuti aplikaciju u docku ili Omarchy logotip u traci. Ali brzi je način pritisnuti `Super + Space` da otkrijete Omarchy izbornik, a odavde možete napraviti gotovo sve.

Ali Omarchy izbornik uopće nije ni zamišljen kao glavni način upravljanja sustavom većinu vremena. Možemo i brže od toga! Sve najvažnije aplikacije izravno su vezane uz pojedinačne tipkovničke prečace. Terminal pokrećete sa `Super + Return`, a preglednik sa `Super + Shift + Return`. Pokušajte napraviti jedno za drugim i vidjet ćete čaroliju Hyprlandova popločavanja na djelu:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Zatim možete pritisnuti `Super + J` da ih složite jednu na drugu umjesto jednu pokraj druge:

 ![navigation-stacked](images/navigation-stacked.webp)

Pritisnite `Super + J` ponovno da ih vratite u položaj jednu pokraj druge. Zatim u pregledniku pokušajte `Super + Shift + Arrow Right` da zamijenite prozore.

Sada pokušajte `Super + Shift + T` da pokrenete Activity monitor. Pojavit će se kao plutajući prozor, s naslovnom trakom za povlačenje i gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. Svaki plutajući prozor dobiva jednu, gdje god bio. Možete ga popločati njegovim gumbom za popločavanje ili sa `Super + T` (i pritisnite to ponovno da opet postane plutajući, jer popločani prozor nema naslovnu traku). Sada pritisnite `Super + Shift + F` da otvorite upravitelj datoteka. Imat ćete uredno četverostruko postavljanje:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Između prozora koji želite aktivirati navigirate sa `Super + Arrow`. To će prebaciti fokus i pomaknuti pokazivač u središte nove aplikacije. Na rubu zaslona nastavlja na monitor s te strane.

Ako pritisnete `Super + Shift + 2`, premjestit ćete trenutno fokusiranu aplikaciju na drugi radni prostor. `Super + Shift + 1` vraća je natrag. (A `Super + Shift + Alt + 2` premjestit će trenutno fokusiranu aplikaciju na drugi radni prostor bez prebacivanja na njega).

S više od jednog monitora, svaki monitor ima svoje radne prostore od 1 do 10. `Super + 2` ide na drugi radni prostor monitora na kojem ste, a gornja traka svakog monitora prikazuje njegove radne prostore i onaj koji prikazuje. `Super + Tab` kruži kroz radne prostore na monitoru na kojem ste. `Super + Shift + Ctrl + Arrows` premješta prozor na kojem ste na monitor u tom smjeru, na radni prostor koji prikazuje, a `Super + Shift + Alt + Arrows` premješta radni prostor na kojem ste na monitor u tom smjeru, gdje zauzima isti broj ako je slobodan. Monitor zadržava svoje radne prostore kada ga isključite: pridružuju se drugom zaslonu, numerirani nakon onih koje već ima, i vraćaju se pod svoje stare brojeve kada se monitor vrati.

Ako držite `Super` i mišem kliknete na prozor, moći ćete preurediti gdje se nalazi. Ako držite `Super` i koristite desnu tipku miša, možete slobodno mijenjati veličinu prozora.

Prozor zatvarate sa `Super + W` ili `Super + Q` (a sve prozore zatvarate sa `Ctrl + Alt + Delete`).

Možete i na cijeli zaslon sa `Super + F`, ili čak samo na punu širinu (uz zadržavanje gornje trake) sa `Super + Alt + F`, ili na cijeli zaslon unutar prozora sa `Super + Ctrl + F` (dobro za YouTube!).

### Dwindle naspram scrolling rasporeda

Omarchyjev zadani raspored zove se dwindle. Sve prozore koje otvorite na jednom radnom prostoru drži vidljivima u svakom trenutku, čak i ako ih mora smanjiti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ali možete i odabrati pretvoriti radni prostor u scrolling raspored, gdje su prozori poredani jedan pokraj drugoga, izvan vidljivog ruba zaslona. Ili ga možete učiniti plutajućim, gdje se prozori slobodno preklapaju i sami ih postavljate.

Pritisak na `Super + L` pretvara jedan radni prostor u plutajući, ponovni pritisak pretvara ga u scrolling, a treći pritisak vraća ga u dwindle. `Super + Alt + L` prolazi kroz njih u suprotnom smjeru. Prozor koji ionako pluta — onaj koji ste izdvojili sa `Super + T` ili aplikacija koja se uvijek otvara plutajuća — ostaje plutajući kada se radni prostor vrati na popločavanje. Gornja traka označava radni prostor na kojem ste njegovim rasporedom: kvadrat za dwindle, trokut za plutajući i krug za scrolling. Klik na tu oznaku također kruži kroz raspored, kao i tipka za zaslon na prijenosnim računalima koja je imaju.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Odabir vrijedi po radnom prostoru i ostaje. Tako radni prostor 1 možete držati na dwindleu za pregledavanje, a radni prostor 2 na scrollingu za kod, i vratit će se tako nakon ponovnog pokretanja.

Ako scrolling raspored želite koristiti kao zadani, to možete postaviti u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plutajući radni prostori

Plutajući radni prostor radi kao tradicionalna radna površina: prozori se preklapaju, a sami ih pomičete i mijenjate im veličinu. Svaki prozor dobiva naslovnu traku u bojama vaše teme, s gumbima za minimiziranje, maksimiziranje, popločavanje i zatvaranje. `Super + M` također minimizira fokusirani prozor. Minimizirani prozor čeka u docku; kliknite njegovu aplikaciju da ga vratite. Kliknite prozor da ga iznesete naprijed. Mijenjajte mu veličinu s bilo kojeg ruba ili kuta. Dvokliknite naslovnu traku da maksimizirate prozor uz zadržavanje gornje trake u vidokrugu, i ponovno da mu vratite staru veličinu. Chrome i drugi preglednici temeljeni na Chromiumu dobivaju istu naslovnu traku, jer ih Omarchy postavlja da koriste naslovnu traku sustava. Preglednik koji ste vratili na vlastiti okvir preskače naslovnu traku i umjesto toga koristi vlastito zaglavlje; `Super + Alt + F` ga maksimizira, a `Super + M` ga minimizira.

Svaki radni prostor ima dock, s vašim prikvačenim aplikacijama, svime što se izvodi i mrežom svih aplikacija iza gumba za aplikacije, koji također otvaraju `Super + Alt + Space` i _Aplikacije_ u Omarchy izborniku. Desnom tipkom kliknite aplikaciju na mreži, ili pritisnite `Delete`, da je deinstalirate. Kliknite aplikaciju da je otvorite ili da njezin prozor iznesete naprijed; kliknite ponovno da kružite kroz njezine prozore. Files vraća samo prozor s radnog prostora na kojem ste i inače otvara novi, a Terminal i Agent uvijek pokreću još jedan, iako se minimizirani prozor vraća prvi. Srednji klik otvara novi prozor. Povucite ikonu duž docka da je premjestite; povlačenje pokrenute aplikacije među ostale zadržava je ondje. Desnom tipkom kliknite da aplikaciju zadržite u docku, izvadite je ili je zatvorite. Dock ostaje vani dok je radni prostor prazan, a kada radni prostor ima prozor, skriva se dok pokazivač ne dođe do njegova ruba. Prozor na cijelom zaslonu skriva ga u potpunosti. Povucite gumb za aplikacije prema drugom rubu zaslona da dock premjestite onamo. Desnom tipkom ga kliknite za _Položaj_, da odaberete rub, _Raspored_, da postavite zadani raspored kao što to čini _Izgled > Raspored radnog prostora_, i _Vidljivost_, da dock uvijek bude uključen, da ga prva aplikacija skriva ili da uvijek bude skriven. `omarchy dock visibility always` to postavlja iz terminala. Ikone stoje gole na praznom radnom prostoru, a na staklenoj polici koja zamućuje što god je iza njih kada radni prostor ima prozor; _Pozadina_ u istom izborniku umjesto toga ih uvijek drži _Staklenima_ ili _Prozirnima_, kao što to čine _Izgled > Dock > Pozadina docka_ i `omarchy dock background glassy`. Položaj je također pod _Izgled > Dock > Položaj docka_, a `omarchy dock position left` ga postavlja iz terminala. Aplikacije koje držite u docku izblijedjele su dok se ne izvode. Da isključite dock, koristite _Izgled > Dock > Vidljivost docka > Onemogući dock_ ili `omarchy dock visibility off`.

Novi radni prostori, i svi kojima niste dali vlastiti raspored sa `Super + L`, koriste zadani raspored. Promjena zadanog vraća svaki radni prostor bez prozora na njega, dok onaj s prozorima na njemu zadržava raspored koji ima. Prozor minimiziran u dock i dalje se računa kao prozor na radnom prostoru koji je napustio. Odaberite ga pod _Izgled > Raspored radnog prostora_: Popločavanje, Plutajući ili Scrolling. `omarchy hyprland workspace layout default scrolling` to postavlja iz terminala.

### Grupiranje prozora

Prozori se mogu grupirati pomoću `Super + G`. Kada ste u grupi, svaki prozor koji pokrenete dok je ona aktivna pripadat će grupi. Između ovih grupiranih prozora možete se kretati pomoću `Super + Ctrl + Arrow Left/Right` ili `Super + Alt + 1/2/3/4` da izravno dođete do grupiranih prozora po redu.

Prozor možete premjestiti iz grupiranja sa `Super + Alt + G` ili rastaviti cijelu grupu ponovnim pritiskom na `Super + G`. Na kraju, prozore izvan grupe možete u nju premjestiti sa `Super + Alt + Arrows`.

### Izdvajanje prozora

Prozor možete izdvojiti iz njegove dodjele radnom prostoru sa `Super + O`. To će ga prikvačiti kao plutajući prozor koji vas prati na koji god radni prostor odete. Odlično za videoreproduktore i slično.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Radni prostor scratchpad

Postoji poseban radni prostor scratchpad pune veličine koji prekriva koji god radni prostor trenutno koristite. Onome što je na njemu pristupate pomoću `Super + S`, a prozore onamo postavljate pomoću `Super + Alt + S`.

Dobro radi za kontrole ili terminal s kojim želite brzo komunicirati bez napuštanja trenutnog radnog prostora.

### Quake konzola

Na kraju, postoji Quake konzola polovične visine koja se spušta preko kojeg god radnog prostora trenutno koristite. Prebacujete je sa `Super + the key above Tab` (grave na američkim rasporedima), a prozor onamo postavljate pomoću `Super + Shift + the key above Tab`.

Prvi put kada se otvori, pokreće vašeg zadanog agenta ili vas pita da ga odaberete ako ga još niste odabrali. Dok konzola drži jedan prozor, spušta se kao centrirana ploča, umjesto da se proteže preko zaslona. Postavite drugu aplikaciju na nju i vraća se na punu širinu, tako da dvije imaju mjesta sjediti jedna pokraj druge.

Da premjestite prozor sa scratchpada ili konzole, pošaljite ga izravno na drugi radni prostor nečim poput `Super + Shift + 1`.

### Treba se malo naviknuti!

Treba malo vremena da se naviknete ovako navigirati radnom površinom, ali kada se naviknete, bit će vam teško vratiti se tradicionalnom iskustvu radne površine vođene mišem!
