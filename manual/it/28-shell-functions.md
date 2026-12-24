# Funzioni della shell

Omarchy include una serie di funzioni della shell: brevi comandi da digitare nel terminale che semplificano le attività più comuni e incapsulano chiamate con parametri contorti.

## Compressione

- `compress [file/dir]`: Crea un archivio tar.gz dal file/directory.
- `decompress [file.tar.gz]`: Espande un file tar.gz.

## Unità

- `iso2sd [image.iso]`: Crea un'unità avviabile su una scheda SD usando il file iso indicato e scegliendo l'unità in modo interattivo.
- `format-drive [device] [name]`: Formatta un intero disco con una singola partizione exFAT (che funziona anche su Windows e macOS). Eseguilo senza argomenti per vedere le unità disponibili. Fai attenzione!

## Layout di sviluppo

Layout di sviluppo istantanei a più riquadri per Tmux. Vedi [Funzioni di layout di Tmux](25-terminal.md#tmux-layout-functions) per scoprire che aspetto ha ciascuno di essi.

- `tdl [ai]`: Crea un Tmux Dev Layout con il tuo editor, un agente AI e un terminale. Usa gli alias degli agenti, come `tdl c` per opencode o `tdl cx` per Claude Code, oppure passa un secondo agente per eseguirli entrambi, come `tdl c cx`. Imposta un editor da terminale come Neovim in _Setup > Defaults > Editor_ per averlo nel riquadro di sinistra; Plain si apre nella sua finestra.
- `tds`: Crea un Tmux Dev Square con Neovim, monitoraggio delle diff (tramite `hunk diff --watch`), terminale e opencode. Prima installa Hunk da _Install > CLI_ e OpenCode da _Install > AI > CLI_.
- `tdlm [ai]`: Crea una finestra `tdl` per ogni sottodirectory nella directory corrente.
- `tsl [count] [command]`: Crea uno sciame di riquadri disposti a griglia, tutti con lo stesso comando in esecuzione (ideale per gli agenti AI).

Gli stessi layout sono disponibili per [Herdr](29-tuis.md#herdr) come `hdl`, `hds`, `hdlm` e `hsl`.

## Worktree Git

Un worktree è un secondo checkout dello stesso repository in una directory propria, così puoi lavorare su due branch contemporaneamente.

- `ga [branch]`: Crea un nuovo worktree e branch accanto al repository corrente e passa direttamente al suo interno.
- `gd`: Rimuove il worktree corrente e il suo branch (chiede prima conferma).

## Watcher di Rsync

- `rsw [source] [destination]`: Avvia un watcher in background che sincronizza con rsync la sorgente nella destinazione ogni volta che qualcosa cambia. La destinazione può essere un host remoto, come `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Elenca tutti i watcher attivi.
- `dsw`: Ferma tutti i watcher attivi.

## Inoltro delle porte SSH

Ideale per sviluppare per il web con i privilegi di secure-context di localhost su una macchina remota.

- `fip`: Inoltra una o più porte da un host remoto a localhost tramite SSH.
- `dip`: Disconnette una o più porte inoltrate.
- `lip`: Elenca tutti gli inoltri di porte SSH attivi.

Mettiamo che avvii un server di sviluppo sulla porta `3000` su una macchina accessibile come `nyc-dev`: allora puoi eseguire `fip nyc-dev 3000` per inoltrare quella porta, così `localhost:3000` raggiunge effettivamente `nyc-dev:3000`, ma senza bisogno di certificati SSL per stabilire il contesto sicuro necessario per testare web socket o cose simili.

## Riconnessione SSH

`ssh` stesso è incapsulato in una funzione che ripulisce il terminale se una connessione cade mentre un Tmux, Herdr o editor remoto lo ha occupato, e poi si riconnette automaticamente quando una sessione interattiva cade (`Ctrl + C` ferma il ciclo di tentativi).
