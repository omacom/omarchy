# Instrumente pentru shell

Pe lângă instrumentele Linux standard, Omarchy vine și cu o grămadă de instrumente îmbunătățite pentru shell, linia de comandă la care tastezi în terminal. Iată-le pe cele mai importante.

| Instrument | Ce face |
| --- | --- |
| `ff` (fzf) | Caută fișiere prin potrivire aproximativă |
| `cd` (Zoxide) | Sari la directoare în care ai mai fost |
| `rg` (ripgrep) | Caută în conținutul fișierelor |
| `ls` (eza) | Listează directoare |
| `fd` | Găsește fișiere după nume |
| `bat` | Afișează un fișier cu evidențiere de sintaxă |
| `tldr` | Exemple scurte pentru orice comandă |
| `yt-dlp` | Descarcă videoclipuri |
| `try` | Ține experimentele de programare în ordine |

## fzf

[fzf](https://junegunn.github.io/fzf/) îți oferă căutarea aproximativă a fișierelor prin aliasul `ff`. Mergi în orice director, tastează `ff`, și vei putea să-ți găsești prin căutare aproximativă drumul către orice fișier din acel arbore, în timp ce vezi în partea dreaptă o previzualizare a fișierelor pe care le restrângi.

Poți folosi `Ctrl + R` ca să folosești fzf pentru a căuta aproximativ prin istoricul comenzilor tale.

Neovim are același tip de căutător aproximativ de fișiere integrat, pe `Space Space`.

Manualul complet poate fi găsit prin `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) este un înlocuitor pentru cd. Reține directoarele în care ai fost, așa că data viitoare poți sări mai ușor la ele. Să zicem că faci `cd ~/.config/omarchy` o dată. Data viitoare, poți face pur și simplu `cd omarchy` (sau chiar doar `cd oma`), iar Zoxide te va duce direct acolo.

Manualul complet poate fi găsit prin `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) caută în conținutul fișierelor folosind `rg <pattern> <path>`, cum ar fi `rg Controller app/` ca să găsești toate mențiunile lui `Controller` în directorul app.

Acest instrument este folosit și de Neovim când tastezi `Space S G`.

Manualul complet poate fi găsit prin `man rg`.

## eza

[eza](https://eza.rocks/) este un înlocuitor pentru ls. Îți oferă listări de directoare cu mai multe informații, culoare și pictograme. În mod implicit, eza are aliasul ls. Poți folosi și `lt` ca să obții o listare pe două niveluri de imbricare. `lsa` îți oferă o listare care include fișierele ascunse. Iar `lta` o listare imbricată cu fișiere ascunse.

Manualul complet poate fi găsit prin `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) este un înlocuitor pentru `find`, mai ușor de folosit. Folosește `fd person.rb` ca să găsești un fișier numit `person.rb` în arborele curent. `fd person.rb /` va căuta în întregul sistem de fișiere. `fd person.rb / -H` caută în întregul sistem de fișiere, inclusiv în directoarele ascunse.

Manualul complet poate fi găsit prin `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) este `cat` cu evidențiere de sintaxă, numere de linie și paginare. Rulează `bat somefile.rb` și vei vedea de ce e greu să te întorci. De asemenea, lucrează discret pentru tine și în alte locuri: el îți colorează paginile man (manualele pe care le deschizi cu `man`) și el redă previzualizările în `ff`.

Manualul complet poate fi găsit prin `man bat`.

## tldr

[tldr](https://tldr.sh/) este antidotul pentru paginile man care se deschid cu trei ecrane de istorie înainte să-ți arate un singur exemplu. `tldr tar` îți oferă cele câteva invocări pe care le voiai de fapt.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) descarcă videoclipuri de pe YouTube și de pe sute de alte site-uri. `yt-dlp <url>` preia cea mai bună calitate disponibilă în directorul curent.

Manualul complet poate fi găsit prin `man yt-dlp`.

## try

[try](https://github.com/tobi/try) face ușor de gestionat experimentele de programare cu directoare marcate cu dată. Toate experimentele trăiesc în `~/Work/tries` și le poți accesa prin `try`.

## Directoarele bin ale proiectului

Omarchy nu adaugă automat directorul `bin/` al unui proiect în `PATH`. Rulează instrumentele locale ale proiectului în care ai încredere cu o cale relativă explicită, cum ar fi `bin/rails` sau `./bin/dev`.
