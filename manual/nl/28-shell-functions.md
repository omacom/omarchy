# Shellfuncties

Omarchy wordt geleverd met een set shellfuncties: korte commando's die je in de terminal typt en die veelvoorkomende taken vereenvoudigen en ingewikkelde parameteraanroepen inkapselen.

## Compressie

- `compress [file/dir]`: Maak een tar.gz-archief van het bestand/de map.
- `decompress [file.tar.gz]`: Pak een tar.gz-bestand uit.

## Schijven

- `iso2sd [image.iso]`: Maak een opstartbare schijf op een SD-kaart met het opgegeven iso-bestand en kies de schijf interactief.
- `format-drive [device] [name]`: Formatteer een volledige schijf met één exFAT-partitie (die ook werkt op Windows en macOS). Voer het uit zonder argumenten om de beschikbare schijven te zien. Wees voorzichtig!

## Dev-layouts

Directe ontwikkellayouts met meerdere panelen voor Tmux. Zie [Tmux-layoutfuncties](25-terminal.md#tmux-layout-functions) voor hoe elk eruitziet.

- `tdl [ai]`: Maak een Tmux Dev Layout met je editor, een AI-agent en een terminal. Gebruik de agentaliassen, zoals `tdl c` voor opencode of `tdl cx` voor Claude Code, of geef een tweede agent op om beide te draaien, zoals `tdl c cx`. Stel een terminaleditor zoals Neovim in onder _Setup > Defaults > Editor_ om die in het linkerpaneel te krijgen; Plain opent in een eigen venster.
- `tds`: Maak een Tmux Dev Square met Neovim, diff-bewaking (via `hunk diff --watch`), terminal en opencode. Installeer eerst Hunk via _Install > CLI_ en OpenCode via _Install > AI > CLI_.
- `tdlm [ai]`: Maak een `tdl`-venster voor elke submap in de huidige map.
- `tsl [count] [command]`: Maak een zwerm panelen, getegeld in een raster, die allemaal hetzelfde commando uitvoeren (ideaal voor AI-agents).

Dezelfde layouts zijn beschikbaar voor [Herdr](29-tuis.md#herdr) als `hdl`, `hds`, `hdlm` en `hsl`.

## Git-worktrees

Een worktree is een tweede checkout van dezelfde repository in een eigen map, zodat je aan twee branches tegelijk kunt werken.

- `ga [branch]`: Maak een nieuwe worktree en branch naast de huidige repository en spring er direct in.
- `gd`: Verwijder de huidige worktree en de bijbehorende branch (vraagt eerst om bevestiging).

## Rsync-watchers

- `rsw [source] [destination]`: Start een watcher op de achtergrond die source naar destination rsynct zodra er iets verandert. De bestemming kan een remote host zijn, zoals `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Toon alle actieve watchers.
- `dsw`: Stop alle actieve watchers.

## SSH-portforwarding

Ideaal voor webontwikkeling met de secure-context-privileges van localhost tegen een externe machine.

- `fip`: Stuur één of meer poorten van een remote host door naar localhost via SSH.
- `dip`: Verbreek de verbinding van één of meer doorgestuurde poorten.
- `lip`: Toon alle actieve SSH-portforwards.

Stel dat je een devserver start op poort `3000` op een machine die bereikbaar is als `nyc-dev`, dan kun je `fip nyc-dev 3000` uitvoeren om die poort door te sturen, zodat `localhost:3000` daadwerkelijk `nyc-dev:3000` bereikt, maar zonder dat je SSL-certificaten nodig hebt om de secure context tot stand te brengen die nodig is voor het testen van websockets en dergelijke.

## SSH-herverbinding

`ssh` zelf is ingekapseld in een functie die de terminal opruimt als een verbinding wegvalt terwijl een externe Tmux, Herdr of editor die heeft opgeëist, en vervolgens automatisch opnieuw verbindt wanneer een interactieve sessie wegvalt (`Ctrl + C` stopt de herprobeerlus).
