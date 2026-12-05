# Terminal

[Foot](https://codeberg.org/dnkl/foot) este terminalul implicit pentru Omarchy. Este rapid, ușor și compatibil chiar și cu computere vechi. Totuși, nu suportă file sau împărțiri native.

Dacă folosești Tmux, s-ar putea să nu te deranjeze, dar dacă nu, suportăm pe deplin și _Alacritty_, _Ghostty_ și _Kitty_ ca opțiuni. Alege preferința ta sub _Install > Terminal_ în meniul Omarchy.

Pornești un terminal nou folosind `Super + Return`. (Această combinație va indica automat orice Terminal ai instalat prin _Install > Terminal_ și poți comuta între terminalele instalate sub _Setup > Defaults > Terminal_.)

## Tmux

Tmux oferă o interfață consistentă și programabilă pentru panouri, ferestre (adică file) și sesiuni reluabile, indiferent de terminalul tău. Funcționează chiar și pe gazde la distanță, așa că atunci când te conectezi prin SSH la un server, poți folosi aceeași abordare.

`Super + Alt + Return` deschide Tmux într-un terminal nou. Prima dată, pornește o sesiune numită Work; deoarece Tmux este un proces persistent, închiderea acelui terminal nu o încheie, iar aceeași tastă rapidă te readuce direct în ea. Apasă `Ctrl + Space` (numită tasta prefix) apoi `s` pentru a vedea toate sesiunile tale active.

Omarchy vine cu o configurație Tmux optimizată ergonomic, care are multe combinații de taste de învățat, așa că ține [foaia de referință la îndemână](07-hotkeys.md#tmux).

## Funcții de aspect Tmux

Deoarece Tmux este programabil, putem folosi funcții pentru a crea aspecte. Omarchy vine cu patru funcții diferite pentru aspecte obișnuite pentru dezvoltatori.

`tdl [agent]` pornește o interfață împărțită în trei, asemănătoare unui IDE, cu editorul tău în stânga, agentul AI ales de tine în dreapta (cum ar fi `c` pentru opencode sau `cx` pentru Claude sau `codex` pentru OpenAI) și apoi un terminal în partea de jos. Editorul este cel indicat de `$EDITOR`, așa că alege mai întâi Neovim (sau alt editor de terminal) sub _Setup > Defaults > Editor_; Plain, implicit pe instalările noi, se deschide în propria fereastră în loc de panou.

Așadar `tdl c` ar porni asta (sau doar `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Poți porni și un al doilea agent cu `tdl c cx` (opencode + claude) (sau doar `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Există și `tds`, care pornește un pătrat împărțit în patru, cu Neovim în stânga sus, un vizualizator de diferențe în timp real în dreapta sus, un terminal în stânga jos și opencode în dreapta jos. Are nevoie de Hunk din _Install > CLI_ și de OpenCode din _Install > AI > CLI_.

Poți porni această configurație de aspect și pentru fiecare subdirector din directorul curent folosind `tdlm [agent]`, apoi navighezi folosind `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

În sfârșit, poți porni un roi de agenți folosind `tsl [panes] [command]`. Așadar `tsl 4 c` îți va oferi o grilă împărțită în patru cu agenți opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
