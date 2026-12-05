# Instrumente de shell

Pe lângă instrumentele Linux standard, Omarchy vine și cu o mulțime de instrumente de shell îmbunătățite. Iată-le pe cele mai importante.

## fzf

[fzf](https://junegunn.github.io/fzf/) îți oferă căutare fuzzy a fișierelor prin aliasul `ff`. Intră în orice director, tastează `ff` și vei putea ajunge prin căutare fuzzy la orice fișier din acel arbore, în timp ce vezi în partea dreaptă o previzualizare a fișierelor pe care le restrângi.

Poți folosi `Ctrl + R` ca să folosești fzf pentru căutare fuzzy prin istoricul comenzilor tale.

Neovim are același tip de căutător fuzzy de fișiere integrat pe `Space Space`.

Manualul complet poate fi găsit prin `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) este un înlocuitor pentru cd. Ține minte directoarele în care ai fost, ca să poți sări mai ușor la ele data viitoare. Să zicem că dai o dată `cd ~/.config/omarchy`. Data viitoare, poți da pur și simplu `cd omarchy` (sau chiar doar `cd oma`), iar Zoxide te va duce direct acolo.

Manualul complet poate fi găsit prin `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) caută în conținutul fișierelor folosind `rg <pattern> <path>`, cum ar fi `rg Controller app/` pentru a găsi toate mențiunile lui `Controller` în directorul app.

Acest instrument este folosit și de Neovim când tastezi `Space S G`.

Manualul complet poate fi găsit prin `man rg`.

## eza

[eza](https://eza.rocks/) este un înlocuitor pentru ls. Îți oferă listări de directoare cu mai multe informații, culoare și pictograme. Implicit, eza a fost aliasat ca ls. Poți folosi și `lt` pentru a obține o listare cu două niveluri de imbricare. `lsa` îți oferă o listare care include fișierele ascunse. Iar `lta` o listare imbricată cu fișiere ascunse.

Manualul complet poate fi găsit prin `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) este un înlocuitor mai ușor de folosit pentru `find`. Folosește `fd person.rb` pentru a găsi un fișier numit `person.rb` în arborele curent. `fd person.rb /` va căuta în întregul sistem de fișiere. `fd person.rb / -H` caută în întregul sistem de fișiere, inclusiv în directoarele ascunse.

Manualul complet poate fi găsit prin `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) este `cat` cu evidențiere de sintaxă, numere de linie și paginare. Rulează `bat somefile.rb` și vei vedea de ce e greu să te întorci. De asemenea, lucrează discret pentru tine și în alte părți: el colorează paginile tale man și redă previzualizările din `ff`.

Manualul complet poate fi găsit prin `man bat`.

## tldr

[tldr](https://tldr.sh/) este antidotul la paginile man care încep cu trei ecrane de istorie înainte să-ți arate un singur exemplu. `tldr tar` îți oferă cele câteva invocări pe care le voiai de fapt.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) descarcă video de pe YouTube și de pe sute de alte site-uri. `yt-dlp <url>` preia cea mai bună calitate disponibilă în directorul curent.

Manualul complet poate fi găsit prin `man yt-dlp`.

## try

[try](https://github.com/tobi/try) îți ușurează gestionarea experimentelor de programare cu directoare marcate cu dată. Toate experimentele se află în `~/Work/tries` și le poți accesa prin `try`.

Omarchy nu adaugă automat directorul `bin/` al unui proiect în `PATH`. Rulează instrumentele locale de încredere ale proiectului cu o cale relativă explicită, cum ar fi `bin/rails` sau `./bin/dev`.
