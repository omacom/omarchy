# Terminal

Terminalul este locul în care tastezi comenzi, iar în Omarchy îl vei folosi foarte mult. Pornești unul nou folosind `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) este terminalul implicit pentru Omarchy. Este rapid, ușor și compatibil chiar și cu computere vechi. Totuși, nu suportă nativ taburi sau split-uri.

Dacă folosești [Tmux](#tmux), s-ar putea să nu te deranjeze, dar dacă nu, Omarchy suportă complet și _Alacritty_, _Ghostty_ și _Kitty_ ca opțiuni. Alege-ți preferința la _Install > Terminal_ în meniul Omarchy. `Super + Return` va indica automat orice terminal ai instalat astfel și poți comuta între terminalele instalate la _Setup > Defaults > Terminal_.

## Tmux

Tmux împarte un terminal în panouri și ferestre (adică taburi) și le ține pornite într-o sesiune după ce închizi terminalul. Funcționează la fel indiferent de terminalul tău și chiar pe gazde la distanță, așa că atunci când te conectezi prin SSH la un server, poți folosi aceeași abordare.

`Super + Alt + Return` deschide Tmux într-un terminal nou. Prima dată, pornește o sesiune numită Work. Închiderea acelui terminal nu încheie sesiunea, iar aceeași tastă rapidă te readuce direct în ea.

Majoritatea tastelor rapide Tmux încep cu tasta prefix: apasă `Ctrl + Space`, dă-i drumul, apoi apasă tasta următoare. Așa că `Ctrl + Space`, apoi `s`, îți arată toate sesiunile active.

Omarchy vine cu o configurație Tmux optimizată ergonomic, care are multe taste rapide de învățat, așa că ține [fișa de referință la îndemână](10-hotkeys.md#tmux) (`Super + Alt + K` o arată pe ecran).

## Funcții de layout Tmux

Pentru că Tmux este programabil, o singură comandă poate construi un întreg layout. Omarchy vine cu patru funcții pentru layout-uri obișnuite de dezvoltator. Rulează-le în interiorul unei sesiuni Tmux. Lista scurtă se află în [funcții shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` pornește o interfață de tip IDE, împărțită în trei, cu editorul tău în stânga, [agentul AI](32-ai.md) ales de tine în dreapta (precum `c` pentru opencode sau `cx` pentru Claude sau `codex` pentru OpenAI) și apoi un terminal în partea de jos.

Editorul este cel către care indică `$EDITOR`, așa că alege mai întâi Neovim (sau alt editor de terminal) la _Setup > Defaults > Editor_. Plain, implicitul pe instalările noi, se deschide în propria fereastră în loc de panou.

Așa că `tdl c` ar porni asta (sau pur și simplu `ic`):

![Layout-ul tdl: editor în stânga, un agent în dreapta și un terminal de-a lungul părții de jos](images/tmux-tdl.webp)

Poți porni și un al doilea agent cu `tdl c cx` (opencode + claude) (sau pur și simplu `icx`):

![Layout-ul tdl cu doi agenți suprapuși în dreapta](images/tmux-tdl2.webp)

Există și `tds`, care pornește un pătrat împărțit în patru, cu Neovim în stânga sus, un urmăritor live de diff-uri în dreapta sus, un terminal în stânga jos și opencode în dreapta jos. Are nevoie de Hunk de la _Install > CLI_ și de OpenCode de la _Install > AI > CLI_.

Poți porni, de asemenea, această configurație de layout pentru fiecare subdirector din directorul curent folosind `tdlm [agent]`, apoi poți naviga folosind `Alt + 1/2/3/4/5/...`:

![Layout-ul tdlm cu o fereastră tmux pentru fiecare folder de proiect](images/tmux-tdlm.webp)

În final, poți porni un roi de agenți folosind `tsl [panes] [command]`. Așa că `tsl 4 c` îți va oferi o grilă împărțită în patru cu agenți opencode:

![Layout-ul tsl cu patru agenți într-o grilă](images/tmux-tsl.webp)
