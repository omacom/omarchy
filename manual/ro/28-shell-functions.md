# Funcții shell

Omarchy vine cu un set de funcții shell: comenzi scurte pe care le tastezi în terminal, care simplifică sarcini obișnuite și înglobează apeluri complicate de parametri.

## Comprimare

- `compress [file/dir]`: Creează o arhivă tar.gz din fișierul/directorul respectiv.
- `decompress [file.tar.gz]`: Extrage un fișier tar.gz.

## Unități

- `iso2sd [image.iso]`: Creează o unitate bootabilă pe un card SD folosind fișierul iso menționat și alegând unitatea interactiv.
- `format-drive [device] [name]`: Formatează un întreg disc cu o singură partiție exFAT (care funcționează și pe Windows și pe macOS). Ruleaz-o fără argumente pentru a vedea unitățile disponibile. Ai grijă!

## Layout-uri de dezvoltare

Layout-uri de dezvoltare instantanee cu panouri multiple pentru Tmux. Vezi [Funcții de layout Tmux](25-terminal.md#tmux-layout-functions) pentru cum arată fiecare.

- `tdl [ai]`: Creează un Tmux Dev Layout cu editorul tău, un agent AI și un terminal. Folosește aliasurile agenților, cum ar fi `tdl c` pentru opencode sau `tdl cx` pentru Claude Code, sau pasează un al doilea agent pentru a-i rula pe amândoi, cum ar fi `tdl c cx`. Setează un editor de terminal precum Neovim în _Setup > Defaults > Editor_ pentru a-l avea în panoul din stânga; Plain se deschide în propria fereastră.
- `tds`: Creează un Tmux Dev Square cu Neovim, monitorizare de diff (prin `hunk diff --watch`), terminal și opencode. Instalează mai întâi Hunk din _Install > CLI_ și OpenCode din _Install > AI > CLI_.
- `tdlm [ai]`: Creează o fereastră `tdl` pentru fiecare subdirector din directorul curent.
- `tsl [count] [command]`: Creează un roi de panouri aranjate în grilă, toate rulând aceeași comandă (excelent pentru agenți AI).

Aceleași layout-uri sunt disponibile pentru [Herdr](29-tuis.md#herdr) ca `hdl`, `hds`, `hdlm` și `hsl`.

## Worktree-uri Git

Un worktree este o a doua copie de lucru a aceluiași depozit în propriul director, ca să poți lucra pe două ramuri în același timp.

- `ga [branch]`: Creează un worktree și o ramură noi lângă depozitul curent și sare în ele.
- `gd`: Elimină worktree-ul curent și ramura lui (cere mai întâi confirmare).

## Procese de monitorizare Rsync

- `rsw [source] [destination]`: Pornește un proces de monitorizare în fundal care sincronizează cu rsync sursa către destinație ori de câte ori se schimbă ceva. Destinația poate fi o gazdă la distanță, cum ar fi `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listează toate procesele de monitorizare active.
- `dsw`: Oprește toate procesele de monitorizare active.

## Redirecționare de porturi SSH

Ideal pentru a face dezvoltare web cu privilegiile de context securizat ale localhost pe o mașină la distanță.

- `fip`: Redirecționează unul sau mai multe porturi de pe o gazdă la distanță către localhost prin SSH.
- `dip`: Deconectează unul sau mai multe porturi redirecționate.
- `lip`: Listează toate redirecționările active de porturi SSH.

Să zicem că pornești un server de dezvoltare pe portul `3000` pe o mașină accesibilă ca `nyc-dev`, apoi poți rula `fip nyc-dev 3000` pentru a redirecționa acel port, astfel încât `localhost:3000` ajunge efectiv la `nyc-dev:3000`, dar fără nevoia de certificate SSL pentru a stabili contextul securizat necesar pentru testarea socket-urilor web sau a altor lucruri similare.

## Reconectare SSH

`ssh` în sine este înglobat într-o funcție care curăță terminalul dacă o conexiune moare în timp ce un Tmux, Herdr sau editor de la distanță l-a revendicat, apoi se reconectează automat când o sesiune interactivă cade (`Ctrl + C` oprește bucla de reîncercare).
