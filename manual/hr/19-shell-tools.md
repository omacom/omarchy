# Alati ljuske

Osim standardnih Linux alata, Omarchy dolazi i s hrpom poboljšanih alata za ljusku. Evo onih ključnih.

## fzf

[fzf](https://junegunn.github.io/fzf/) vam omogućuje neizrazito traženje datoteka putem aliasa `ff`. Uđite u bilo koji direktorij, upišite `ff` i moći ćete neizrazitim traženjem doći do bilo koje datoteke u tom stablu, uz pregled datoteka na koje sužavate izbor na desnoj strani.

Možete upotrijebiti `Ctrl + R` kako biste pomoću fzf-a neizrazito pretraživali povijest svojih naredbi.

Neovim ima ugrađenu istu vrstu neizrazitog traženja datoteka na `Space Space`.

Cijeli priručnik možete pronaći putem `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je zamjena za cd. Pamti direktorije u kojima ste bili, pa sljedeći put možete lakše skočiti do njih. Recimo da jednom napravite `cd ~/.config/omarchy`. Sljedeći put možete jednostavno napraviti `cd omarchy` (ili čak samo `cd oma`) i Zoxide će vas odvesti ravno tamo.

Cijeli priručnik možete pronaći putem `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) pretražuje sadržaj datoteka pomoću `rg <pattern> <path>`, kao što je `rg Controller app/` za pronalaženje svih spominjanja `Controller` u direktoriju app.

Ovaj alat koristi i Neovim kada upišete `Space S G`.

Cijeli priručnik možete pronaći putem `man rg`.

## eza

[eza](https://eza.rocks/) je zamjena za ls. Daje vam popise direktorija s više informacija, bojama i ikonama. Po zadanom je eza postavljen kao alias za ls. Možete upotrijebiti i `lt` za popis s dvije razine ugniježđenosti. `lsa` vam daje popis koji uključuje skrivene datoteke. A `lta` ugniježđeni popis sa skrivenim datotekama.

Cijeli priručnik možete pronaći putem `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je zamjena za `find` koja je jednostavnija za uporabu. Upotrijebite `fd person.rb` za pronalaženje datoteke pod nazivom `person.rb` unutar trenutnog stabla. `fd person.rb /` pretražit će cijeli datotečni sustav. `fd person.rb / -H` pretražuje cijeli datotečni sustav, uključujući skrivene direktorije.

Cijeli priručnik možete pronaći putem `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` s isticanjem sintakse, brojevima redaka i straničenjem. Pokrenite `bat somefile.rb` i vidjet ćete zašto se teško vratiti na staro. Također tiho radi za vas i drugdje: on boji vaše man stranice i prikazuje preglede u `ff`.

Cijeli priručnik možete pronaći putem `man bat`.

## tldr

[tldr](https://tldr.sh/) je protuotrov za man stranice koje se otvaraju s tri zaslona povijesti prije nego što vam pokažu ijedan primjer. `tldr tar` daje vam nekolicinu poziva koje ste zapravo htjeli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) preuzima video s YouTubea i stotina drugih stranica. `yt-dlp <url>` preuzima najbolju dostupnu kvalitetu u trenutni direktorij.

Cijeli priručnik možete pronaći putem `man yt-dlp`.

## try

[try](https://github.com/tobi/try) olakšava upravljanje programerskim eksperimentima u direktorijima označenima datumom. Svi eksperimenti žive u `~/Work/tries` i možete im pristupiti putem `try`.

Omarchy ne dodaje direktorij `bin/` projekta u `PATH` automatski. Pouzdane alate lokalne za projekt pokrećite s eksplicitnim relativnim putem, kao što je `bin/rails` ili `./bin/dev`.
