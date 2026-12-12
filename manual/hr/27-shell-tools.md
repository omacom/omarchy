# Alati ljuske

Uz standardne Linux alate, Omarchy dolazi i s hrpom poboljšanih alata za ljusku, naredbeni redak u koji upisujete u terminalu. Evo ključnih.

| Alat | Što radi |
| --- | --- |
| `ff` (fzf) | Djelomično pretraživanje datoteka |
| `cd` (Zoxide) | Skakanje u direktorije u kojima ste već bili |
| `rg` (ripgrep) | Pretraživanje sadržaja datoteka |
| `ls` (eza) | Ispisivanje direktorija |
| `fd` | Pronalaženje datoteka po imenu |
| `bat` | Prikazivanje datoteke s isticanjem sintakse |
| `tldr` | Kratki primjeri za bilo koju naredbu |
| `yt-dlp` | Preuzimanje videa |
| `try` | Držanje programskih eksperimenata u redu |

## fzf

[fzf](https://junegunn.github.io/fzf/) omogućuje vam djelomično pretraživanje datoteka putem aliasa `ff`. Otiđite u bilo koji direktorij, upišite `ff` i moći ćete djelomičnim pretraživanjem doći do bilo koje datoteke u tom stablu, dok s desne strane vidite pretpregled datoteka na koje sužavate izbor.

Možete koristiti `Ctrl + R` da biste pomoću fzf-a djelomično pretraživali svoju povijest naredbi.

Neovim ima istu vrstu djelomičnog pretraživača datoteka ugrađenu na `Space Space`.

Cijeli priručnik možete pronaći putem `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) je zamjena za cd. Pamti direktorije u kojima ste bili, pa sljedeći put možete lakše skočiti u njih. Recimo da jednom napravite `cd ~/.config/omarchy`. Sljedeći put možete samo napraviti `cd omarchy` (ili čak samo `cd oma`), a Zoxide će vas odvesti izravno tamo.

Cijeli priručnik možete pronaći putem `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) pretražuje sadržaj datoteka pomoću `rg <pattern> <path>`, kao što je `rg Controller app/` za pronalaženje svih spominjanja riječi `Controller` u direktoriju app.

Ovaj alat koristi i Neovim kada upišete `Space S G`.

Cijeli priručnik možete pronaći putem `man rg`.

## eza

[eza](https://eza.rocks/) je zamjena za ls. Daje vam ispise direktorija s više informacija, bojama i ikonama. Prema zadanim postavkama, eza je postavljen kao alias za ls. Možete koristiti i `lt` za ispis dviju razina ugniježđenosti. `lsa` vam daje ispis koji uključuje skrivene datoteke. A `lta` ugniježđeni ispis sa skrivenim datotekama.

Cijeli priručnik možete pronaći putem `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) je zamjena za `find` jednostavnija za korištenje. Koristite `fd person.rb` za pronalaženje datoteke pod nazivom `person.rb` unutar trenutnog stabla. `fd person.rb /` pretražit će cijeli datotečni sustav. `fd person.rb / -H` pretražuje cijeli datotečni sustav, uključujući skrivene direktorije.

Cijeli priručnik možete pronaći putem `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) je `cat` s isticanjem sintakse, brojevima redaka i straničenjem. Pokrenite `bat somefile.rb` i vidjet ćete zašto se teško vratiti natrag. Tiho radi i drugdje za vas: on boji vaše man stranice (priručnike koje otvarate s `man`) i prikazuje pretpreglede u `ff`.

Cijeli priručnik možete pronaći putem `man bat`.

## tldr

[tldr](https://tldr.sh/) je protuotrov za man stranice koje se otvaraju s tri zaslona povijesti prije nego što vam pokažu ijedan primjer. `tldr tar` daje vam onih nekoliko poziva koje ste zapravo htjeli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) preuzima video s YouTubea i stotina drugih stranica. `yt-dlp <url>` dohvaća najbolju dostupnu kvalitetu u trenutni direktorij.

Cijeli priručnik možete pronaći putem `man yt-dlp`.

## try

[try](https://github.com/tobi/try) olakšava upravljanje programskim eksperimentima s direktorijima označenima datumom. Svi eksperimenti žive u `~/Work/tries` i možete im pristupiti putem `try`.

## Direktoriji bin projekta

Omarchy ne dodaje automatski direktorij `bin/` projekta u `PATH`. Pokrećite pouzdane alate lokalne za projekt s izričitim relativnim putem, kao što su `bin/rails` ili `./bin/dev`.
