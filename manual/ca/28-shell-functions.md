# Funcions de shell

Omarchy inclou un conjunt de funcions de shell: ordres curtes que escrius al terminal que simplifiquen les tasques habituals i encapsulen crides amb paràmetres enrevessades.

## Compressió

- `compress [file/dir]`: Crea un arxiu tar.gz a partir del fitxer/directori.
- `decompress [file.tar.gz]`: Expandeix un fitxer tar.gz.

## Unitats

- `iso2sd [image.iso]`: Crea una unitat d'arrencada en una targeta SD utilitzant el fitxer iso referenciat i triant la unitat de manera interactiva.
- `format-drive [device] [name]`: Formata un disc sencer amb una única partició exFAT (que també funciona a Windows i macOS). Executa-la sense arguments per veure les unitats disponibles. Ves amb compte!

## Disposicions de desenvolupament

Disposicions de desenvolupament instantànies amb diversos panells per a Tmux. Consulta [Funcions de disposició de Tmux](25-terminal.md#tmux-layout-functions) per veure com és cadascuna.

- `tdl [ai]`: Crea una Tmux Dev Layout amb el teu editor, un agent d'IA i un terminal. Utilitza els àlies d'agent, com `tdl c` per a opencode o `tdl cx` per a Claude Code, o passa un segon agent per executar-los tots dos, com `tdl c cx`. Defineix un editor de terminal com Neovim a _Setup > Defaults > Editor_ per tenir-lo al panell de l'esquerra; Plain s'obre en la seva pròpia finestra.
- `tds`: Crea una Tmux Dev Square amb Neovim, vigilància de diff (via `hunk diff --watch`), terminal i opencode. Instal·la primer Hunk des de _Install > CLI_ i OpenCode des de _Install > AI > CLI_.
- `tdlm [ai]`: Crea una finestra `tdl` per a cada subdirectori del directori actual.
- `tsl [count] [command]`: Crea un eixam de panells disposats en una quadrícula, tots executant la mateixa ordre (ideal per a agents d'IA).

Les mateixes disposicions estan disponibles per a [Herdr](29-tuis.md#herdr) com a `hdl`, `hds`, `hdlm` i `hsl`.

## Arbres de treball de Git

Un arbre de treball és una segona còpia de treball del mateix repositori en el seu propi directori, de manera que pots treballar en dues branques alhora.

- `ga [branch]`: Crea un nou arbre de treball i una nova branca al costat del repositori actual i hi salta directament.
- `gd`: Elimina l'arbre de treball actual i la seva branca (primer demana confirmació).

## Vigilància amb Rsync

- `rsw [source] [destination]`: Inicia un procés de vigilància en segon pla que sincronitza amb rsync l'origen amb la destinació sempre que alguna cosa canvia. La destinació pot ser un host remot, com `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Llista tots els processos de vigilància actius.
- `dsw`: Atura tots els processos de vigilància actius.

## Redirecció de ports SSH

Ideal per fer desenvolupament web amb privilegis de context segur de localhost contra una màquina remota.

- `fip`: Redirigeix un o més ports des d'un host remot cap a localhost via SSH.
- `dip`: Desconnecta un o més ports redirigits.
- `lip`: Llista totes les redireccions de ports SSH actives.

Posem que inicies un servidor de desenvolupament al port `3000` en una màquina accessible com a `nyc-dev`; aleshores pots executar `fip nyc-dev 3000` per redirigir aquest port, de manera que `localhost:3000` arriba realment a `nyc-dev:3000`, però sense necessitat de certificats SSL per establir el context segur necessari per provar web sockets o coses semblants.

## Reconnexió SSH

El mateix `ssh` està encapsulat en una funció que neteja el terminal si una connexió cau mentre un Tmux, Herdr o editor remot se n'ha apoderat, i després es reconnecta automàticament quan una sessió interactiva cau (`Ctrl + C` atura el bucle de reintents).
