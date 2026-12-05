# Funcții de shell

Omarchy vine cu un set de funcții de shell pentru a simplifica sarcinile comune și a încapsula apeluri complicate cu parametri.

## Compresie

- `compress [file/dir]`: Creează o arhivă tar.gz din fișierul/directorul respectiv.
- `decompress [file.tar.gz]`: Extrage un fișier tar.gz.

## Unități

- `iso2sd [image.iso]`: Creează o unitate bootabilă pe un card SD folosind fișierul iso indicat și alegând unitatea interactiv.
- `format-drive [device] [name]`: Formatează un disc întreg cu o singură partiție exFAT (care funcționează și pe Windows și macOS). Rulează-l fără argumente pentru a vedea unitățile disponibile. Atenție!

## Layout-uri de dezvoltare

Layout-uri de dezvoltare instantanee cu mai multe panouri pentru tmux:

- `tdl [ai]`: Creează un Tmux Dev Layout cu editorul tău, un agent AI și un terminal. Folosește aliasurile agenților, ca `tdl c` pentru opencode sau `tdl cx` pentru Claude Code, sau pasează un al doilea agent pentru a le rula pe amândouă, ca `tdl c cx`. Setează un editor de terminal ca Neovim în _Setup > Defaults > Editor_ pentru a-l avea în panoul din stânga; Plain se deschide în propria fereastră.
- `tds`: Creează un Tmux Dev Square cu Neovim, urmărirea diferențelor (prin `hunk diff --watch`), terminal și opencode. Instalează mai întâi Hunk din _Install > CLI_ și OpenCode din _Install > AI > CLI_.
- `tdlm [ai]`: Creează o fereastră `tdl` pentru fiecare subdirector din directorul curent.
- `tsl [count] [command]`: Creează un roi de panouri aranjate într-o grilă, toate rulând aceeași comandă (excelent pentru agenții AI).

Aceleași layout-uri sunt disponibile pentru Herdr ca `hdl`, `hds`, `hdlm` și `hsl`.

## Worktree-uri Git

- `ga [branch]`: Creează un worktree și o ramură noi lângă depozitul curent și sare în el.
- `gd`: Elimină worktree-ul curent și ramura acestuia (cere mai întâi confirmarea).

## Watchere Rsync

- `rsw [source] [destination]`: Pornește un watcher în fundal care sincronizează cu rsync sursa către destinație ori de câte ori se schimbă ceva. Destinația poate fi o gazdă la distanță, ca `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listează toate watcherele active.
- `dsw`: Oprește toate watcherele active.

## Redirecționare de porturi SSH

Ideal pentru a face dezvoltare web cu privilegii de context securizat pe localhost pe o mașină la distanță.

- `fip`: Redirecționează unul sau mai multe porturi de la o gazdă la distanță către localhost prin SSH.
- `dip`: Deconectează unul sau mai multe porturi redirecționate.
- `lip`: Listează toate redirecționările de porturi SSH active.

Să zicem că pornești un server de dezvoltare pe portul `3000` pe o mașină accesibilă ca `nyc-dev`, apoi poți rula `fip nyc-dev 3000` pentru a redirecționa acel port, astfel încât `localhost:3000` să ajungă de fapt la `nyc-dev:3000`, dar fără a avea nevoie de certificate SSL pentru a stabili contextul securizat necesar pentru testarea web sockets sau a altor lucruri similare.

## Reconectare SSH

`ssh` însuși este înfășurat într-o funcție care curăță terminalul dacă o conexiune moare în timp ce un tmux, Herdr sau editor la distanță l-a revendicat, apoi se reconectează automat când o sesiune interactivă cade (Ctrl-C oprește bucla de reîncercare).
