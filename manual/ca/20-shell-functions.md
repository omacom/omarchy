# Funcions de shell

Omarchy inclou un conjunt de funcions de shell per simplificar les tasques habituals i encapsular crides de paràmetres complicades.

## Compressió

- `compress [file/dir]`: Crea un arxiu tar.gz a partir del fitxer/directori.
- `decompress [file.tar.gz]`: Expandeix un fitxer tar.gz.

## Unitats

- `iso2sd [image.iso]`: Crea una unitat d'arrencada en una targeta SD amb el fitxer iso referenciat i triant la unitat de manera interactiva.
- `format-drive [device] [name]`: Formata un disc sencer amb una única partició exFAT (que també funciona a Windows i macOS). Executa'l sense arguments per veure les unitats disponibles. Vés amb compte!

## Disposicions de desenvolupament

Disposicions de desenvolupament multipanell instantànies per a tmux:

- `tdl [ai]`: Crea una Tmux Dev Layout amb el teu editor, un agent d'IA i un terminal. Fes servir els àlies d'agents, com ara `tdl c` per a opencode o `tdl cx` per a Claude Code, o passa un segon agent per executar-los tots dos, com ara `tdl c cx`. Defineix un editor de terminal com Neovim a _Setup > Defaults > Editor_ per tenir-lo al panell esquerre; Plain s'obre en la seva pròpia finestra.
- `tds`: Crea una Tmux Dev Square amb Neovim, vigilància de diffs (mitjançant `hunk diff --watch`), terminal i opencode. Instal·la primer Hunk des de _Install > CLI_ i OpenCode des de _Install > AI > CLI_.
- `tdlm [ai]`: Crea una finestra `tdl` per a cada subdirectori del directori actual.
- `tsl [count] [command]`: Crea un eixam de panells disposats en quadrícula, tots executant la mateixa ordre (ideal per a agents d'IA).

Les mateixes disposicions estan disponibles per a Herdr com a `hdl`, `hds`, `hdlm` i `hsl`.

## Worktrees de Git

- `ga [branch]`: Crea un nou worktree i una nova branca al costat del repositori actual i hi salta directament.
- `gd`: Elimina el worktree actual i la seva branca (primer demana confirmació).

## Supervisors de Rsync

- `rsw [source] [destination]`: Inicia un supervisor en segon pla que fa rsync de l'origen a la destinació sempre que alguna cosa canvia. La destinació pot ser un host remot, com ara `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Llista tots els supervisors actius.
- `dsw`: Atura tots els supervisors actius.

## Redirecció de ports SSH

Ideal per fer desenvolupament web amb privilegis de context segur de localhost contra una màquina remota.

- `fip`: Redirigeix un o més ports des d'un host remot a localhost via SSH.
- `dip`: Desconnecta un o més ports redirigits.
- `lip`: Llista totes les redireccions de ports SSH actives.

Posem que inicies un servidor de desenvolupament al port `3000` en una màquina accessible com a `nyc-dev`; aleshores pots executar `fip nyc-dev 3000` per redirigir aquest port, de manera que `localhost:3000` arribi realment a `nyc-dev:3000`, però sense necessitat de certificats SSL per establir el context segur necessari per provar web sockets o coses semblants.

## Reconnexió SSH

El mateix `ssh` està embolcallat en una funció que neteja el terminal si una connexió es perd mentre un tmux, Herdr o editor remot se l'ha apropiat, i després es reconnecta automàticament quan una sessió interactiva cau (Ctrl-C atura el bucle de reintents).
